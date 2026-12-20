import QOU.Transcendental.BraidsAndKnots.FuchsianParam.WeightedLeOfInitial

/-!
# `FuchsianParam`, step 6 of 18: `exists_bound_le`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_bound_le
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Bounds
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- Finitely many coefficients are bounded uniformly in the parameter. -/
theorem exists_bound_le (hC : 0 ≤ C) (hρ : 0 ≤ ρ)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) (n : ℕ) :
    ∃ B, 0 ≤ B ∧ ∀ k ≤ n, ∀ s ∈ U, ‖coeff E hE M k s‖ ≤ B := by
  induction n with
  | zero =>
    exact ⟨‖(1 : R)‖, norm_nonneg _, fun k hk s _ => by rw [Nat.le_zero.1 hk, coeff_zero]⟩
  | succ n ih =>
    obtain ⟨B, hB0, hB⟩ := ih
    refine ⟨max B (‖indInv E hE (n + 1) n.succ_pos‖ *
      ∑ j ∈ range (n + 1), C * ρ ^ (n + 1 - j) * B), le_max_of_le_left hB0,
      fun k hk s hs => ?_⟩
    rcases Nat.lt_or_eq_of_le hk with hk | rfl
    · exact (hB k (by omega) s hs).trans (le_max_left _ _)
    · refine le_trans ?_ (le_max_right _ _)
      rw [coeff_rec E hE M (n + 1) n.succ_pos s]
      refine ((indInv E hE (n + 1) n.succ_pos).le_opNorm _).trans
        (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _))
      refine (norm_sum_le _ _).trans (sum_le_sum fun j hj => ?_)
      have hj := mem_range.1 hj
      exact (norm_mul_le _ _).trans (mul_le_mul (hMb _ (by omega) s hs)
        (hB j (by omega) s hs) (norm_nonneg _) (by positivity))

end Bounds
end QOU.KZ.FuchsianParam
