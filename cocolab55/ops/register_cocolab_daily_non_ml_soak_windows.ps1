param(
    [switch]$Apply,
    [string]$TaskName = "Cocolab55_Daily_NonML_Soak_Staging",
    [string]$ProjectRoot = "C:\IT_PROJECTS\DEV_cocolab55\cocolab55",
    [string]$PythonPath = "C:\IT_PROJECTS\DEV_cocopulse55\cocopulse55\.venv\Scripts\python.exe",
    [string]$SourceDb = "C:\IT_PROJECTS\DEV_cocopulse55\cocopulse55\data\db_cocopulse.db",
    [string]$TargetDb = "C:\IT_PROJECTS\DEV_cocolab55\cocolab55\data\db_cocolab.db",
    [string]$At = "08:30"
)

$ErrorActionPreference = "Stop"

$SchedulerScript = Join-Path $ProjectRoot "app\py_cocolab_daily_soak_scheduler.py"
$TaskArguments = @(
    "-B",
    "`"$SchedulerScript`"",
    "--source-db",
    "`"$SourceDb`"",
    "--db-path",
    "`"$TargetDb`""
) -join " "

Write-Host "[CONFIG] task_name=$TaskName"
Write-Host "[CONFIG] project_root=$ProjectRoot"
Write-Host "[CONFIG] python_path=$PythonPath"
Write-Host "[CONFIG] scheduler_script=$SchedulerScript"
Write-Host "[CONFIG] source_db=$SourceDb"
Write-Host "[CONFIG] target_db=$TargetDb"
Write-Host "[CONFIG] daily_time=$At"
Write-Host "[CONFIG] apply=$Apply"

if (-not (Test-Path -LiteralPath $PythonPath)) {
    throw "Python path not found: $PythonPath"
}
if (-not (Test-Path -LiteralPath $SchedulerScript)) {
    throw "Scheduler script not found: $SchedulerScript"
}
if (-not (Test-Path -LiteralPath $ProjectRoot)) {
    throw "Project root not found: $ProjectRoot"
}

if (-not $Apply) {
    Write-Host "[PREVIEW] No task registered. Re-run with -Apply to create or update the Windows scheduled task."
    Write-Host "[PREVIEW] Execute:"
    Write-Host "  $PythonPath $TaskArguments"
    exit 0
}

$Action = New-ScheduledTaskAction `
    -Execute $PythonPath `
    -Argument $TaskArguments `
    -WorkingDirectory $ProjectRoot

$Trigger = New-ScheduledTaskTrigger -Daily -At $At
$Settings = New-ScheduledTaskSettingsSet `
    -MultipleInstances IgnoreNew `
    -ExecutionTimeLimit (New-TimeSpan -Hours 2) `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries

Register-ScheduledTask `
    -TaskName $TaskName `
    -Action $Action `
    -Trigger $Trigger `
    -Settings $Settings `
    -Description "Daily Cocolab staging non-ML controlled soak. Runs sync, combined research table rebuild, feature rebuild, and validation." `
    -Force | Out-Null

Write-Host "[DONE] Registered or updated Windows scheduled task: $TaskName"
