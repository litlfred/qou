import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# Exponentials against powers

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 absorb
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

/-- `e^{−η/t} ≤ K t¹⁰`. -/
theorem absorb {η : ℝ} (hη : 0 < η) : ∃ K : ℝ, 0 < K ∧ ∀ t : ℝ, 0 < t → Real.exp (-η / t) ≤ K * t ^ 10 := by
  refine ⟨(Nat.factorial 10 : ℝ) / η ^ 10, by positivity, fun t ht => ?_⟩
  have h := Real.pow_div_factorial_le_exp (η / t) (by positivity) 10
  rw [neg_div, Real.exp_neg]
  refine inv_le_of_inv_le₀ (by positivity) (le_trans (le_of_eq ?_) h)
  field_simp

end QOU.QCalculus.FiveTwoResurgence
