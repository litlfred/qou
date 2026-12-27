---
# qou-nm1o
$schema: bean/1.0.0
title: 'Lean: integrated two-loop Phi identity and Lambert W inversion'
status: in-progress
type: task
priority: normal
created_at: 2026-12-18T18:51:10Z
updated_at: 2026-12-22T11:20:28Z
parent: qou-rtxm
targets:
    - 'prop:exact-two-loop-qcd-upward-compression'
---


Owner rule 2026-12-11: an external citation counts as a proof but needs a bean to formalise it in Lean. Item 3 of prop:exact-two-loop-qcd-upward-compression asserts Φ(u₂)−Φ(u₁) = 2β₀ ln(μ₂/μ₁) (fundamental theorem of calculus on the proved `qcdTwoLoopExactPotential_hasDerivAt`) and u = −r(1+W₋₁(−e^{−1−C/r})), both cited to gardi-grunberg-karliner1998. Neither is stated in Lean.

Steps: (1) integrated identity in QOU/Transcendental/StandardModel via FTC; (2) inversion: y = 1+u/r gives y − ln y = 1 + C/r, and y > 1 selects W₋₁ (if Mathlib lacks Lambert W, state the implicit equation and branch condition).

Found by an independent proof-narrative-lean-equiv review on PR #15487 (2026-12-18).

Also in scope (item 2, cited to chetyrkin-kniehl-steinhauser1997): the MS-bar decoupling relation at μ = m̄_Q(m̄_Q) — the one-loop threshold jump vanishes and the two-loop coefficient is 11/72 (α_s^(N_f) = α_s^(N_f−1)(1 + (11/72)(α_s^(N_f−1)/π)²)). Lean currently takes this as hypothesis `hmatch` in `cks_two_loop_upward_matching_diff` and only rearranges it.

- 2026-12-19 05:25Z: claimed by Write proof sketches thread (bean qou-skf0 session).
- 2026-12-19 05:40Z: PR 15836 (head 6d26f46650). FTC integrated identity, Lambert implicit inversion with W-1 branch and uniqueness, sorry-free. Item 2 (11/72 decoupling) stays cited. lean.ref repoint waits on owner.
