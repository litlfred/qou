/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.MBetaV21Spectrum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Trigonometric `UnitCirclePair` Exclusions for `MBetaV21` (`ℝ` Companion)

States `UnitCirclePair M α` (`M.trace = 2 * Real.cos α ∧ M.det = 1`) and proves the four
determinant exclusions (`not_unitCirclePair_T_pp`, `not_unitCirclePair_T_nn`,
`not_unitCirclePair_T_mix`, `not_unitCirclePair_Delta_beta`) plus `zC_ne_seminormal_d1_at_four`
(`epic qou-dk7p`).
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.MBetaV21

open Matrix

/-- `M` carries the unit-circle pair `{e^{±iα}}`. -/
def UnitCirclePair (M : Matrix (Fin 2) (Fin 2) ℝ) (α : ℝ) : Prop :=
  M.trace = 2 * Real.cos α ∧ M.det = 1

/-- Characteristic discriminant `(2 cos α)² - 4 = -(2 sin α)²`. -/
theorem unitCirclePair_discriminant (α : ℝ) :
    (2 * Real.cos α) ^ 2 - 4 * 1 = -(2 * Real.sin α) ^ 2 := by
  have h := Real.sin_sq_add_cos_sq α
  nlinarith [h]

theorem unitCirclePair_discriminant_nonpos (α : ℝ) :
    (2 * Real.cos α) ^ 2 - 4 * 1 ≤ 0 := by
  rw [unitCirclePair_discriminant]; nlinarith [sq_nonneg (2 * Real.sin α)]

theorem not_unitCirclePair_of_det_ne_one
    {M : Matrix (Fin 2) (Fin 2) ℝ} (hM : M.det ≠ 1) :
    ¬ ∃ α, UnitCirclePair M α := by
  rintro ⟨α, -, hdet⟩; exact hM hdet

theorem not_unitCirclePair_T_pp (q : ℝ) : ¬ ∃ α, UnitCirclePair (T_pp q) α := by
  refine not_unitCirclePair_of_det_ne_one ?_
  rw [det_T_pp]; norm_num

theorem not_unitCirclePair_T_nn (q : ℝ) : ¬ ∃ α, UnitCirclePair (T_nn q) α := by
  refine not_unitCirclePair_of_det_ne_one ?_
  rw [det_T_nn]; norm_num

theorem not_unitCirclePair_T_mix (q : ℝ) : ¬ ∃ α, UnitCirclePair (T_mix q) α := by
  refine not_unitCirclePair_of_det_ne_one ?_
  rw [det_T_mix two_ne_zero]
  nlinarith [sq_nonneg (hq q)]

theorem not_unitCirclePair_Delta_beta (q : ℝ) (h4 : hq q ^ 2 ≠ 4) :
    ¬ ∃ α, UnitCirclePair (Delta_beta q) α := by
  refine not_unitCirclePair_of_det_ne_one ?_
  rw [det_Delta_beta two_ne_zero]
  intro hcon; exact h4 (by linarith)

/-- `Real.sqrt 4` spelling of `zC_at_four_ne_seminormal_d1`. -/
theorem zC_ne_seminormal_d1_at_four :
    Real.sqrt 4 / (4 + 1) ≠ Seminormal.d1 (4 : ℝ) := by
  have h4 : Real.sqrt 4 = 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [h4]
  exact zC_at_four_ne_seminormal_d1

end QOU.QBeta.MBetaV21
