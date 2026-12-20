/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal.BindingFormulaSubOfSameRe
import QOU.Nuclear.DeltaLambdaBindingAssembly
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.PhaseSensitivityTimesFrozenDisplacement

/-!
# Archimedean `4₁` Complex-Volume Binding Assembly (`DeltaLambdaBindingAssemblyReal`)

Transcendental / analytic companion to `QOU.Nuclear.DeltaLambdaBindingAssembly`
(owner ruling 2026-11-27, bean `qou-dk7p`, Strangulation Batch `W2b`), isolating the
`V₄₁`, `cuspModulus = √3 / 4`, `Real.log`, and `Complex.arg` specializations inside
`QOU/Transcendental/` while keeping the same namespace `QOU.QBeta.DeltaLambdaBindingAssembly`
and declaration names:

* `binding_formula_of_imV₄₁` — `A * (V₄₁ 𝔲).im = A * cuspModulus * (𝔲.re ^ 2 - 𝔲.im ^ 2)`;
* `binding_sign_pos_of_boost_dominated`, `binding_sign_neg_of_spin_dominated`;
* `sign_flip_forces_both_regimes` — diagonal-crossing consequence for `V₄₁`;
* `real_substrate_phase_frozen` — `Complex.arg ((2 * Real.log q₀ : ℝ) : ℂ) = 0` for `1 ≤ q₀`;
* `binding_formula_sub_of_same_re` — mirror-pair difference at equal real boost.

-- Ref: [leitner2026] docs/coordination/delta-lambda-magnitude-derivation.md
-- Ref: [garoufalidis-gu-marino2023peacock] S. Garoufalidis, J. Gu, M. Mariño, Res. Math. Sci. 10 (2023), Paper No. 29; arXiv:2012.00062, Theorem 9.

This file is split into a chain under `DeltaLambdaBindingAssemblyReal/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
