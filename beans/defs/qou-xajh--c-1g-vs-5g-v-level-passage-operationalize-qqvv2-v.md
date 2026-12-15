---
# qou-xajh
$schema: bean/1.0.0
title: 'C: 1/g vs 5g v-level passage — operationalize (q−q⁻¹)=(v−v⁻¹)·[2]_v; test Lean-proven 1/g=5g(1+x/5) as resummed form (likely different gap than −9%)'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-19T17:54:14Z
updated_at: 2026-12-15T05:30:00Z
parent: qou-10v9
---

### Progress Update (2026-11-16, PR #8179)
- Formalized the $v$-level passage (`q = v^2`) and criticality resummation identities in `QOU/BraidKnot/MagicShellCouplingKappa.lean`: `q_sub_qinv_eq_v_level` ($v^2 - v^{-2} = (v - v^{-1})(v + v^{-1})$), `q_sub_qinv_sq_eq_x_mul_four_plus_x`, `inv_g_eq_five_g_mul_one_plus_x_div_five` ($g^{-1} = (5g)(1 + x/5)$ for $g^2(5 + x) = 1$), and `inv_g_sub_five_g_eq_g_mul_x` (`0` `sorry`).
- Evaluated at 80 dps at $v_0 = \sqrt{q_0}$ in `computations/probes/tail_d6_lp_dual_altchar_vlevel_probe.py`.
- Opened PR `litlfred/qou#8179` (`bf3902040cf206123f8aa0b5dc2b79c176dd9ce1`). Keeping status `in-progress` pending owner review.



## Claim reset 2026-11-22
In-progress only through an untouched batch PR / no live branch (applicability review, thread "Coordinate the L2 1-ppQ derivation plan"; plan doc /mnt/project-files/l2-1ppq-coordination/). Reset to todo under the stalled-claim policy; nothing in the work was judged. Re-claim if you pick it up.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
The three identities (`q_sub_qinv_eq_v_level`, `inv_g_eq_five_g_mul_one_plus_x_div_five`, `inv_g_sub_five_g_eq_g_mul_x`) are on main in `QOU/BraidsAndKnots/MagicShellCouplingKappa.lean` and compile lean-direct with standard axioms. The resummation test is not done: the probe `tail_d6_lp_dual_altchar_vlevel_probe.py` is not on main. Stays open for that test.
