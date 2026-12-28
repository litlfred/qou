import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The Euler coefficients are summable with a linear weight

One step of the chain in `FigureEightResurgence.lean`.

`|q^{m(m+1)/2}| ≤ |q|^m`, and `1/(q;q)_m` is bounded.

Archimedean step: T2 summable_eul
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `∑ (m + 1) |eul q m|` converges. -/
theorem summable_eul {q : ℂ} (hq : ‖q‖ < 1) : Summable fun m : ℕ => ((m : ℝ) + 1) * ‖eul q m‖ := by
  obtain ⟨K, h1, hK⟩ := QOU.QCalculus.GaroufalidisWheelerConnection.exists_inv_bound hq
  have hp : ∀ m, qPochFin q q m = QOU.Core.QGammaTower.qPoch q m := fun m =>
    Finset.prod_congr rfl fun i _ => by rw [pow_succ']
  have s : Summable fun m : ℕ => ((m : ℝ) + 1) * ‖q‖ ^ m := by
    have h := (summable_pow_mul_geometric_of_norm_lt_one 1
      (by rwa [Real.norm_of_nonneg (norm_nonneg q)] : ‖(‖q‖ : ℝ)‖ < 1)).add
      (summable_geometric_of_lt_one (norm_nonneg q) hq)
    exact h.congr fun m => by ring
  refine (s.mul_left K).of_nonneg_of_le (fun m => by positivity) fun m => ?_
  have hm : m ≤ m * (m + 1) / 2 := by
    rcases m with _ | m
    · simp
    · rw [Nat.le_div_iff_mul_le (by norm_num)]; nlinarith
  have h2 : ‖eul q m‖ ≤ ‖q‖ ^ m * K := by
    unfold eul
    rw [hp, div_eq_mul_inv, norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow]
    exact mul_le_mul (pow_le_pow_of_le_one (norm_nonneg _) hq.le hm) (hK m) (norm_nonneg _) (by positivity)
  calc _ ≤ ((m : ℝ) + 1) * (‖q‖ ^ m * K) := by gcongr
    _ = _ := by ring

end QOU.QCalculus.FigureEightResurgence
