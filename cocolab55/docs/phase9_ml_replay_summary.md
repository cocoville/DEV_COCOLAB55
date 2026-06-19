# Phase 9 ML Replay Summary

Executed on 2026-05-25 SG time.

## Scope

Ran Cocolab ML replay and rank evaluation using Phase 8 `stock_ml_features_daily`.

## Backup

```text
C:\IT_PROJECTS\DEV_cocolab55\cocolab55\_cocolab_backups\phase9_preml_20260525_145302
```

## Results

```text
orchestrator_run_id: cocolab_orchestrator_20260525_145405
orchestrator_status: success
new ML runs: 4
new prediction rows: 53,659
new rank evaluation rows: 80
model registry rows added: 4
training snapshots added: 4
promotion candidates added: 2
sqlite integrity: ok
```

## New Runs

| Run | Target | Test Rows | Key Metric |
|---|---|---:|---|
| `stock_ml_baseline_target_5d_up_20260525_145407` | `target_5d_up` | 3,651 | acc=0.5141, f1=0.2565 |
| `stock_ml_sklearn_rf_target_5d_up_20260525_145420` | `target_5d_up` | 3,651 | acc=0.5166, auc=0.5629 |
| `stock_ml_walkforward_rf_target_5d_up_20260525_145439` | `target_5d_up` | 34,137 | acc=0.5135, auc=0.5532 |
| `stock_ml_walkforward_rf_target_5d_excess_up_20260525_145520` | `target_5d_excess_up` | 12,220 | acc=0.5312, auc=0.5396 |

## Rank Evaluations

| Eval Run | Model Run | Rows |
|---|---|---:|
| `stock_rank_strategy_20260525_145534` | `stock_ml_walkforward_rf_target_5d_up_20260525_145439` | 64 |
| `stock_rank_strategy_20260525_145551` | `stock_ml_walkforward_rf_target_5d_excess_up_20260525_145520` | 16 |

## Decision

Phase 9 passed. Cocolab now has fresh ML replay results, rank evaluations, model registry records, dataset snapshots, and promotion candidates.

Next phase is Phase 10: controlled Cocolab soak.
