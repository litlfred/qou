/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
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
-/

set_option autoImplicit false

namespace QOU.QBeta.DeltaLambdaBindingAssembly

open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ArgUPhaseBranchSelection

/-- **The figure-eight binding formula:** `A * (V₄₁ 𝔲).im = A * cuspModulus * (𝔲.re² - 𝔲.im²)`. -/
theorem binding_formula_of_imV₄₁ (A : ℝ) (𝔲 : ℂ) :
    (A * (V₄₁ 𝔲).im : ℝ) = A * cuspModulus * (𝔲.re ^ 2 - 𝔲.im ^ 2) := by
  rw [imV₄₁]
  ring

/-- Bridge from `A * (V₄₁ 𝔲).im` to the algebraic `harmonicBindingQuad` polynomial. -/
theorem binding_formula_eq_harmonicBindingQuad (A : ℝ) (𝔲 : ℂ) :
    (A * (V₄₁ 𝔲).im : ℝ) = harmonicBindingQuad A cuspModulus 𝔲.re 𝔲.im :=
  binding_formula_of_imV₄₁ A 𝔲

/-- Boost-dominated positivity (`𝔲.im² < 𝔲.re²`) for `A > 0`. -/
theorem binding_sign_pos_of_boost_dominated (A : ℝ) (𝔲 : ℂ)
    (hA : 0 < A) (hboost : 𝔲.im ^ 2 < 𝔲.re ^ 2) :
    0 < A * (V₄₁ 𝔲).im := by
  rw [binding_formula_eq_harmonicBindingQuad]
  exact harmonicBindingQuad_pos_of_boost hA cuspModulus_pos hboost

/-- Spin-dominated negativity (`𝔲.re² < 𝔲.im²`) for `A > 0`. -/
theorem binding_sign_neg_of_spin_dominated (A : ℝ) (𝔲 : ℂ)
    (hA : 0 < A) (hspin : 𝔲.re ^ 2 < 𝔲.im ^ 2) :
    A * (V₄₁ 𝔲).im < 0 := by
  rw [binding_formula_eq_harmonicBindingQuad]
  exact harmonicBindingQuad_neg_of_spin hA cuspModulus_pos hspin

/-- A sign flip of `(V₄₁ 𝔲).im` between `𝔲₁` and `𝔲₂` forces `𝔲₁` boost-dominated and
`𝔲₂` spin-dominated. -/
theorem sign_flip_forces_both_regimes (𝔲₁ 𝔲₂ : ℂ)
    (hpos : 0 < (V₄₁ 𝔲₁).im) (hneg : (V₄₁ 𝔲₂).im < 0) :
    𝔲₁.im ^ 2 < 𝔲₁.re ^ 2 ∧ 𝔲₂.re ^ 2 < 𝔲₂.im ^ 2 :=
  signflip_forces_diagonal_cross hpos hneg

/-- For `1 ≤ q₀`, `Complex.arg (2 * ln q₀) = 0` (the real substrate freezes the meridian phase). -/
theorem real_substrate_phase_frozen {q₀ : ℝ} (hq : 1 ≤ q₀) :
    Complex.arg ((2 * Real.log q₀ : ℝ) : ℂ) = 0 :=
  substrate_meridian_arg_zero hq

/-- Mirror-pair binding difference for two deformations sharing `𝔲₁.re = 𝔲₂.re`. -/
theorem binding_formula_sub_of_same_re (A : ℝ) (𝔲₁ 𝔲₂ : ℂ) (hre : 𝔲₁.re = 𝔲₂.re) :
    A * (V₄₁ 𝔲₁).im - A * (V₄₁ 𝔲₂).im =
      A * cuspModulus * (𝔲₂.im ^ 2 - 𝔲₁.im ^ 2) := by
  rw [binding_formula_eq_harmonicBindingQuad, binding_formula_eq_harmonicBindingQuad]
  exact harmonicBindingQuad_sub_of_same_re A cuspModulus 𝔲₁.re 𝔲₁.im 𝔲₂.re 𝔲₂.im hre

end QOU.QBeta.DeltaLambdaBindingAssembly
