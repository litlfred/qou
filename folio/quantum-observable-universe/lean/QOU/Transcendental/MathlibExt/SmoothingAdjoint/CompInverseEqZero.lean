import QOU.Transcendental.MathlibExt.SmoothingAdjoint.InverseSubset

/-!
# The adjoint of a smoothing operator, and vectors that the Lie algebra annihilates, step 3 of 8: `comp_inverse_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.SmoothingAdjoint`.

Archimedean step: T3 `SmoothVectors.comp_inverse_eq_zero`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable
open scoped ContDiff Topology InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {f : A → ℝ} {K : Set A}

omit [NormedAlgebra ℝ A] [CompleteSpace A] in
theorem comp_inverse_eq_zero (hfK : ∀ x, x ∉ K → f x = 0) (hK₀ : K ⊆ {x | IsUnit x}) {x : A}
    (hx : x ∉ Ring.inverse '' K) : f (Ring.inverse x) = 0 := by
  refine hfK _ fun h => hx ⟨_, h, ?_⟩
  obtain ⟨g, hg⟩ := hK₀ h
  by_cases hu : IsUnit x
  · obtain ⟨k, rfl⟩ := hu
    rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  · rw [Ring.inverse_non_unit x hu] at hg ⊢
    rw [← hg, Ring.inverse_unit]
    have h₀ : (1 : A) = 0 := by rw [← g.mul_inv, hg, zero_mul]
    rw [← one_mul x, ← one_mul (↑g⁻¹ : A), h₀, zero_mul, zero_mul]

end

end MathlibExt.SmoothVectors
