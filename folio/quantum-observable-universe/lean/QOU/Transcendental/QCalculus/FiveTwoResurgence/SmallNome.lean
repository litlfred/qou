import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.Complex.Basic

/-!
# The nome is small near zero

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 small_nome
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

/-- `e^{−2π/t} ≤ ρ` for small `t`. -/
theorem small_nome {ρ : ℝ} (hρ : 0 < ρ) : ∃ r > 0, ∀ t : ℝ, 0 < t → t ≤ r → Real.exp (-(2 * Real.pi / t)) ≤ ρ := by
  have pi := Real.pi_gt_three
  refine ⟨ρ, hρ, fun t t0 h => le_trans ?_ h⟩
  rw [Real.exp_neg]
  have e := Real.add_one_le_exp (2 * Real.pi / t)
  have k : t⁻¹ ≤ Real.exp (2 * Real.pi / t) := by
    have : 1 * t⁻¹ ≤ 2 * Real.pi * t⁻¹ := by gcongr; linarith
    rw [div_eq_mul_inv] at e ⊢
    linarith
  exact inv_le_of_inv_le₀ t0 k

end QOU.QCalculus.FiveTwoResurgence
