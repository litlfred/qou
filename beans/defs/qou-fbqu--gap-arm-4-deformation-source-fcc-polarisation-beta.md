---
# qou-fbqu
$schema: bean/1.0.0
title: 'GAP: arm_4 deformation source (FCC polarisation beta2) disagrees with the shell''s own beta* (rho 0.53)'
status: todo
type: task
priority: normal
created_at: 2026-12-14T21:09:00Z
updated_at: 2026-12-22T10:37:10Z
parent: qou-2tzh
blocked_by:
    - qou-hgo4
---

T16: rare earths median beta2 0.256 vs beta* 0.35, actinides 0.20 vs 0.25, Pb 0.02 vs 0.10. T7: Z=82 step excess follows exp(-theta^2) damping of Hg/Po (r = 0.991); T12: no single damping exponent serves binding and decays. Blocked on the stiffness bean. PR #14257, computations/probes/heavy_overbinding_macroscopic/ (PREREGISTRATION.md, RESULTS.md). Thread 'Pinpoint outstanding decay, binding and mass errors', 2026-12-14. Owner card 21:05Z 'Both: file beans, then stiffness'.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T3-binding-decay-residuals (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).

Claimed 2026-12-22 by thread "Prove Bragg spacing for crystals" (milestone drain round 4, FCC slice).

## 2026-12-22 re-measured on main (thread "Prove Bragg spacing for crystals", drain round 4)

No main commit since 2026-12-15 changes the arm_4 FCC polarisation β2 or the shell's β*. Related main work: dn2m stages 10, 11 and 17 (e5b8406538, 8751885385, 5b112495ac: arm_4 k_skew = 4 is not derived; the q-CG quadrupole split is inert in arm_4) and the chiral-OPE tensor stiffness on the readout (04cd46f1f0, b4b158c4fb), which partly closes a different gap (G-arm asymmetry). The bean is still blocked on the stiffness bean, as noted on 2026-12-14. Released to todo.
