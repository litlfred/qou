import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics.HasSumTele

/-!
# Uniform asymptotics of the infinite product: `sum_min_bound`

A step of `QPochAsymptotics`.

Archimedean step: T3 sum_min_bound
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

theorem sum_min_bound (N : ℕ) (hN : 0 < N) :
    Summable (fun m : ℕ => if m = 0 then 0 else min (1 / (N : ℝ)) (N / (m : ℝ) ^ 2)) ∧
    ∑' m : ℕ, (if m = 0 then 0 else min (1 / (N : ℝ)) (N / (m : ℝ) ^ 2)) ≤ 4 := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have ht := hasSum_tele N hN
  have hb : ∀ m : ℕ, (if m + 1 = 0 then 0 else min (1 / (N : ℝ)) (N / ((m + 1 : ℕ) : ℝ) ^ 2)) ≤
      4 * N * (1 / ((N : ℝ) + m) - 1 / ((N : ℝ) + (m + 1 : ℕ))) := fun m => by
    rw [if_neg (Nat.succ_ne_zero m)]
    push_cast
    have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    have e : 4 * (N : ℝ) * (1 / ((N : ℝ) + m) - 1 / ((N : ℝ) + (m + 1))) =
        4 * N / ((N + m) * (N + (m + 1))) := by field_simp; ring
    rw [e]
    rcases le_total ((m : ℝ) + 1) N with h | h
    · refine (min_le_left _ _).trans ?_
      rw [div_le_div_iff₀ hN' (by positivity)]
      nlinarith
    · refine (min_le_right _ _).trans ?_
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      have h1 : ((N : ℝ) + m) * (N + (m + 1)) ≤ (2 * (m + 1)) * (2 * (m + 1)) :=
        mul_le_mul (by linarith) (by linarith) (by positivity) (by positivity)
      have := mul_le_mul_of_nonneg_left h1 hN'.le
      linarith
  have h0 : ∀ m : ℕ, 0 ≤ (if m = 0 then 0 else min (1 / (N : ℝ)) (N / (m : ℝ) ^ 2)) := fun m => by
    split_ifs <;> positivity
  have hs1 := Summable.of_nonneg_of_le (fun m => h0 (m + 1)) hb ht.summable
  have hs := (summable_nat_add_iff
    (f := fun m : ℕ => if m = 0 then 0 else min (1 / (N : ℝ)) (N / (m : ℝ) ^ 2)) 1).1 hs1
  refine ⟨hs, ?_⟩
  rw [hs.tsum_eq_zero_add, if_pos rfl, zero_add, ← ht.tsum_eq]
  exact Summable.tsum_le_tsum hb hs1 ht.summable

end MathlibExt.FigureEightGrowth
