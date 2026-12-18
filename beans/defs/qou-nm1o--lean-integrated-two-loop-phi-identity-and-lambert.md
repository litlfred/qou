---
# qou-nm1o
title: 'Lean: integrated two-loop Phi identity and Lambert W inversion'
status: todo
type: task
created_at: 2026-12-18T18:51:10Z
updated_at: 2026-12-18T18:51:10Z
---


Owner rule 2026-12-11: an external citation counts as a proof but needs a bean to formalise it in Lean. Item 3 of prop:exact-two-loop-qcd-upward-compression asserts Φ(u₂)−Φ(u₁) = 2β₀ ln(μ₂/μ₁) (fundamental theorem of calculus on the proved `qcdTwoLoopExactPotential_hasDerivAt`) and u = −r(1+W₋₁(−e^{−1−C/r})), both cited to gardi-grunberg-karliner1998. Neither is stated in Lean.

Steps: (1) integrated identity in QOU/Transcendental/StandardModel via FTC; (2) inversion: y = 1+u/r gives y − ln y = 1 + C/r, and y > 1 selects W₋₁ (if Mathlib lacks Lambert W, state the implicit equation and branch condition).

Found by an independent proof-narrative-lean-equiv review on PR #15487 (2026-12-18).
