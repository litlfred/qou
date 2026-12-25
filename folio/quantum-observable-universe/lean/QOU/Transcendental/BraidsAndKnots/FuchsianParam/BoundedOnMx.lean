import QOU.Transcendental.BraidsAndKnots.FuchsianParam.BoundedOnCoeff

/-!
# `FuchsianParam`, step 10 of 18: `boundedOn_Mx`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 boundedOn_Mx
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Bounds
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

omit [NormedAlgebra ℂ R] [CompleteSpace R] in
theorem boundedOn_Mx (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) {s : ℂ} (hs : s ∈ U) :
    BoundedOn (Mx E M s) r := by
  intro t ht0 htr
  refine ⟨max ‖E‖ C, fun k => ?_⟩
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp
  · rw [Mx_of_pos E M s hk]
    have h1 : (t * ρ) ^ k ≤ 1 :=
      pow_le_one₀ (by positivity) (by nlinarith [mul_le_mul_of_nonneg_right htr.le hρ])
    calc ‖M k s‖ * t ^ k ≤ C * ρ ^ k * t ^ k := by gcongr; exact hMb k hk s hs
      _ = C * (t * ρ) ^ k := by rw [mul_pow]; ring
      _ ≤ C * 1 := by gcongr
      _ ≤ max ‖E‖ C := by rw [mul_one]; exact le_max_right _ _

end Bounds
end QOU.KZ.FuchsianParam
