import QOU.Transcendental.BraidsAndKnots.FuchsianParam.HparSubOneLe

/-!
# `FuchsianParam`, step 18 of 18: `exists_isUnit_hpar`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_isUnit_hpar
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Unit
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- **Uniform invertibility near `ε = 0`.** -/
theorem exists_isUnit_hpar (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) :
    ∃ δ > 0, ∀ s ∈ U, ∀ ε : ℂ, ‖ε‖ < δ → IsUnit (hpar E hE M s ε) := by
  obtain ⟨D, hD0, -, hD⟩ := hpar_sub_one_le E hE M hC hρ hr hθ hMb
  have h2 : 0 < 2 * D + 2 := by linarith
  refine ⟨r / (2 * D + 2), by positivity, fun s hs ε hε => ?_⟩
  have hεr : ‖ε‖ < r := hε.trans_le (div_le_self hr.le (by linarith))
  set q := ‖ε‖ / r with hq
  have hq0 : 0 ≤ q := by positivity
  have hqs : q * (2 * D + 2) < 1 := by
    have := (lt_div_iff₀ h2).1 hε
    rw [hq, div_mul_eq_mul_div, div_lt_one hr]; exact this
  have h1q : 0 < 1 - q := by nlinarith
  have hlt : ‖hpar E hE M s ε - 1‖ < 1 := by
    refine (hD s hs ε hεr).trans_lt ?_
    rw [div_lt_one h1q]; nlinarith [mul_nonneg hq0 hD0]
  have h1 : ‖1 - hpar E hE M s ε‖ < 1 := by rwa [norm_sub_rev]
  refine ⟨Units.oneSub _ h1, ?_⟩
  simp [Units.oneSub]

end Unit
end QOU.KZ.FuchsianParam
