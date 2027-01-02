import QOU.Transcendental.BraidsAndKnots.FuchsianParam.BoundedOnDerivCoeff

/-!
# `FuchsianParam`, step 17 of 18: `hpar_sub_one_le`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 hpar_sub_one_le
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Unit
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- **Closeness to `1`**: `‖H(s, ε) − 1‖ ≤ D q/(1 − q)`, `q = ‖ε‖/r`, uniformly in `s ∈ U`. -/
theorem hpar_sub_one_le (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) :
    ∃ D, 0 ≤ D ∧ (∀ s ∈ U, ∀ k, ‖coeff E hE M k s‖ * r ^ k ≤ D) ∧
      ∀ s ∈ U, ∀ ε : ℂ, ‖ε‖ < r →
        ‖hpar E hE M s ε - 1‖ ≤ D * (‖ε‖ / r) / (1 - ‖ε‖ / r) := by
  obtain ⟨D, hD0, hD⟩ := exists_uniform_bound E hE M hC hρ hr hθ hMb
  refine ⟨D, hD0, hD, fun s hs ε hε => ?_⟩
  set q := ‖ε‖ / r with hq
  have hq0 : 0 ≤ q := by positivity
  have hq1 : q < 1 := (div_lt_one hr).2 hε
  have hsum := summable_norm_cseries (boundedOn_coeff E hE M hD hs) hε
  have e : hpar E hE M s ε - 1 = ∑' k : ℕ, ε ^ (k + 1) • coeff E hE M (k + 1) s := by
    unfold hpar cseries
    rw [hsum.of_norm.tsum_eq_zero_add, pow_zero, one_smul, coeff_zero, add_sub_cancel_left]
  rw [e]
  have hg : HasSum (fun k : ℕ => D * q ^ (k + 1)) (D * q / (1 - q)) := by
    have := (hasSum_geometric_of_lt_one hq0 hq1).mul_left (D * q)
    convert this using 1
    all_goals first | rfl | (funext k; ring) | ring
  refine tsum_of_norm_bounded hg fun k => ?_
  have hrk : 0 < r ^ (k + 1) := pow_pos hr _
  calc ‖ε ^ (k + 1) • coeff E hE M (k + 1) s‖
      = (‖coeff E hE M (k + 1) s‖ * r ^ (k + 1)) * q ^ (k + 1) := by
        rw [norm_smul, norm_pow, hq, div_pow]; field_simp
    _ ≤ D * q ^ (k + 1) := by gcongr; exact hD s hs (k + 1)

end Unit
end QOU.KZ.FuchsianParam
