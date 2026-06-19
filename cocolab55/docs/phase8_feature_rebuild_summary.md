# Phase 8 Feature Rebuild Summary

Executed on 2026-05-25 SG time.

## Scope

Rebuilt Cocolab feature tables from combined research tables.

Source tables:

```text
research_stock_bars_daily
research_exchange_rates_daily
research_global_indices_daily
research_commodity_prices_daily
```

## Backup

Pre-rebuild backup:

```text
C:\IT_PROJECTS\DEV_cocolab55\cocolab55\_cocolab_backups\phase8_prerebuild_20260525_144238
```

## Scripts

```text
C:\IT_PROJECTS\DEV_cocolab55\cocolab55\app\py_cocopulse_backfill_features.py
C:\IT_PROJECTS\DEV_cocolab55\cocolab55\app\py_cocopulse_backfill_fx_features.py
C:\IT_PROJECTS\DEV_cocolab55\cocolab55\app\py_cocopulse_build_stock_ml_features.py
```

## Results

```text
global_indices_features_daily: 10,459 rows, max date 2026-05-22
commodity_prices_features_daily: 4,295 rows, max date 2026-05-22
fx_features_daily: 2,405 rows, max date 2026-05-23
currency_decision_daily: 2,405 rows, max date 2026-05-23
stock_ml_features_daily: 84,434 rows, max date 2026-05-22
PSE excess-label rows: 30,518
```

Validation:

```text
sqlite integrity: ok
duplicate key groups: 0
stock ML rows missing research_stock_bars_daily key: 0
orchestrator validate-only run_id: cocolab_orchestrator_20260525_144549
orchestrator validation status: pass
```

Detailed manifest:

```text
C:\IT_PROJECTS\DEV_cocolab55\cocolab55\docs\phase8_feature_rebuild_manifest.json
```

## Decision

Phase 8 passed. Cocolab features now rebuild against the combined research tables.

Next phase is Phase 9: ML replay/evaluation in Cocolab.
