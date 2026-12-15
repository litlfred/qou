---
# qou-5l36
$schema: bean/1.0.0
title: 'OWNER CALL: production arm_4 Coulomb uses c = 1, not the ruled c = q0^2 (2026-12-04); within-isobar slope wants ~0.88'
status: todo
type: task
priority: normal
created_at: 2026-12-14T21:08:59Z
updated_at: 2026-12-14T21:09:05Z
parent: qou-2tzh
---

arm_4 ec_single_yukawa uses r0_pi_fm = lambda_pi (c = 1), while the 2026-12-04 ruling (owner-rulings rows 137, 142) set c = q0^2 and coulomb_energy.py defaults to q0sq. T5: every c != 1 (c_fcc, q0^2, (3/2)^(1/3)) worsens binding 8-12x with other terms held. T4/T9: Coulomb-shaped Z-slope ~14 % too weak (c ~ 0.88); mirror benchmark picks r0_FCC 1.172 fm. Downstream impact table: PREREGISTRATION.md Addendum 7. Needs an owner card. PR #14257, computations/probes/heavy_overbinding_macroscopic/ (PREREGISTRATION.md, RESULTS.md). Thread 'Pinpoint outstanding decay, binding and mass errors', 2026-12-14. Owner card 21:05Z 'Both: file beans, then stiffness'.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). OWNER CALL still open; arm_4 still uses c=1 on main. Site-sum Coulomb makes c an output (0.877..1.35), which changes the question. Grouped under Theme C (Coulomb radius and shape).
