import QOU.Transcendental.BraidsAndKnots.FuchsianParam.ExistsBoundLe

/-!
# `FuchsianParam`, step 7 of 18: `exists_uniform_bound`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_uniform_bound
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Bounds
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- **Uniform weighted bound** `‖H_k(s)‖ r^k ≤ D` for all `s ∈ U`, all `k`, with `D ≥ 0`. -/
theorem exists_uniform_bound (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) :
    ∃ D, 0 ≤ D ∧ ∀ s ∈ U, ∀ k, ‖coeff E hE M k s‖ * r ^ k ≤ D := by
  obtain ⟨k1, hk1⟩ := exists_nat_gt (4 * ‖E‖ + 2 * C * (r * ρ) / (1 - r * ρ) + 1)
  obtain ⟨B, hB0, hB⟩ := exists_bound_le E hE M hC hρ hMb k1
  refine ⟨∑ j ∈ range k1, B * r ^ j, sum_nonneg fun j _ => by positivity, fun s hs k => ?_⟩
  refine weighted_le_of_initial (Mx E M s) (fun k => coeff E hE M k s) (coeff_zero E hE M s)
    (isFormalGauge_coeff E hE M s) C ρ r hC hρ hr hθ (fun m hm => ?_) k1 (by rwa [Mx_zero]) _
    (sum_nonneg fun j _ => by positivity) (fun j hj => ?_) k
  · rw [Mx_of_pos E M s hm]; exact hMb m hm s hs
  · refine le_trans ?_ (single_le_sum (f := fun j => B * r ^ j) (fun j _ => by positivity)
      (mem_range.2 hj))
    exact mul_le_mul_of_nonneg_right (hB j hj.le s hs) (by positivity)

end Bounds
end QOU.KZ.FuchsianParam
