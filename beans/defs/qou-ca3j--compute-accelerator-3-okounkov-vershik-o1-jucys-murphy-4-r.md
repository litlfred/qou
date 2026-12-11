---
# qou-ca3j
$schema: bean/1.0.0
title: Compute Accelerator 3 — Okounkov–Vershik O(1) Jucys–Murphy 4-row closed-form 2,542-nuclide 85-dps evaluator benchmarked against mass_table_comprehensive.py (A=17-56 mid-shell residual & N=Z Wigner cusp; bundled with qou-5p3j)
status: completed
type: task
priority: high
created_at: 2026-12-08T21:32:59Z
updated_at: 2026-12-08T21:48:48Z
parent: qou-spz0
---

Owner-approved Compute Accelerator 3 under `qou-spz0` (bundled with `qou-5p3j`): implement Okounkov–Vershik `O(1)` Jucys–Murphy 4-row closed-form 2,542-nuclide 85-dps evaluator benchmarked against `computations/mass_table_comprehensive.py` (`A=17-56` mid-shell residual & `N=Z` Wigner cusp).

- 2026-12-08T21:48Z (merge-steward): Completed (16.18 ms 85-dps O(1) 2,542-nuclide Okounkov-Vershik Jucys-Murphy 4-row closed-form evaluator & witness in computations/probes/jucys_murphy_4row_wigner_mass_table_probe.py, probe-float64-guard --strict --diff clean, 11/11 strangler ratchets clean) and landed on origin/main via PR #13265 (4e7afd495a5156a8d95970d6755984c05bc264a3 -> b4dd7019aecf1a2653360d1488c4cd024dfee1b1).
