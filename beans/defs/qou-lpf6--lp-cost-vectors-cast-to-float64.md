---
# qou-lpf6
$schema: bean/1.0.0
title: LP cost vectors cast to float64 before the 50-digit solve
status: in-progress
type: task
priority: normal
tags:
    - precision
created_at: 2026-12-26T21:30:00Z
updated_at: 2026-12-26T21:30:00Z
parent: qou-5vkl
---

Found by qou-augu: aK_via_lp_dual_full.py:229 and habiro_correction_shadow_price_test.py:99
build `t = np.array([...], dtype=float)` while G stays mpf, so the clarabel-MPFR LP sees a
float64 cost and reports y* = 1 +- 1e-17 where the exact value is 1.

General class: 20 producers that call solve_operator_selection_lp contain `dtype=float`.
Audit each: does a float64 array reach the solver? Fix at the source (keep mpf / Fraction),
re-run, and add a gate so a float64 LP input fails. Precision increase only.

Branch: claude/lp-cost-mpf-2026-12-26 (thread "Prove the Wulff stiffness limit").

## Done when
- [ ] every producer audited; float64 inputs to the LP removed
- [ ] witnesses regenerated on clarabel-MPFR
- [ ] gate added (solver input check or precision-gates rule)
