---
# qou-hgo4
$schema: bean/1.0.0
title: 'GAP: derive a deformation stiffness (surface + Coulomb) so the deformed shell energy can be minimised'
status: todo
type: task
priority: normal
created_at: 2026-12-14T21:08:58Z
updated_at: 2026-12-14T21:09:40Z
parent: qou-2tzh
---

Diagnosis T13/T16: the D18 deformed folded-Yukawa shell energy at arm_4's beta2 fixes Pb Q_alpha (-3.4 -> +0.5 MeV) but worsens Q_alpha/Q_beta and deformed regions; at the well's zero-stiffness beta* everything is worse (binding 0.83 %). arm_4 beta2 vs beta*: Spearman 0.53. Brack et al. 1972 minimise E_macro(beta) + dE_shell(beta); the corpus has no derived E_s, E_C stiffness (DeformedShellQuadrupole.lean §1, bw-mass-decomposition-dictionary). Plan: docs/audits/2026-12-14-deformed-shell-energy-plan.md. PR #14257, computations/probes/heavy_overbinding_macroscopic/ (PREREGISTRATION.md, RESULTS.md). Thread 'Pinpoint outstanding decay, binding and mass errors', 2026-12-14. Owner card 21:05Z 'Both: file beans, then stiffness'.
