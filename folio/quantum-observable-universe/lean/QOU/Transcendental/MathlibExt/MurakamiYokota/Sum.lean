import QOU.Transcendental.MathlibExt.MurakamiYokota.Sum.AbsFacLeOne

/-!
# The Habiro-Le sum of the figure-eight knot on the unit circle

For `u = -2πit` the sum `J_N(4₁; exp ((u + 2πi)/N))` is real. It is at most `3 N` when `t/(1-t)` is
extremely close to a fraction with denominator `N`, because one factor is then extremely small.

-- Ref: [murakami-h2011] https://arxiv.org/abs/1102.3530 (Thm 1.2)

Archimedean step: T3 abs_realJones_le
-/

set_option autoImplicit false

open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)

namespace MathlibExt.MurakamiYokota

/-- **When `t/(1-t)` is extremely close to `p/N`, the sum is at most `3 N`.** -/
theorem abs_realJones_le {t : ℝ} (ht : 0 < t) (ht1 : t < 1 / 20) {N p : ℕ} (hp : 0 < p)
    (hpN : p < N)
    (h : |2 * Real.pi * t - 2 * Real.pi * (1 - t) * p / N| ≤ (1 / 5) ^ N) :
    |realJones t N| ≤ 3 * N := by
  have hpi := Real.pi_pos
  have hpi2 := Real.pi_lt_d2
  have hN : (0 : ℝ) < N := by exact_mod_cast hp.trans hpN
  have h15 : ((1 : ℝ) / 5) ^ N ≤ 1 / 5 := by
    simpa using pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 5) (by norm_num)
      (Nat.succ_le_of_lt (hp.trans hpN))
  have ht2 : 2 * Real.pi * t ≤ 1 / 3 := by nlinarith
  have hterm : ∀ k ∈ Finset.range N, |∏ j ∈ Finset.range k, fac t N j| ≤ 3 := by
    intro k hk
    have hkN := Finset.mem_range.1 hk
    rw [Finset.abs_prod]
    rcases lt_or_ge k p with hkp | hkp
    · refine (Finset.prod_le_one₀ (fun _ _ => abs_nonneg _) fun j hj => ?_).trans (by norm_num)
      have hjk := Finset.mem_range.1 hj
      have hjp : (j : ℝ) + 1 ≤ p := by exact_mod_cast (by omega : j + 1 ≤ p)
      have ht3 : 0 ≤ 2 * Real.pi * (1 - t) := by nlinarith
      refine abs_fac_le_one (by positivity) (by linarith) (by positivity) ?_
      calc 2 * Real.pi * (1 - t) * (j + 1) / N ≤ 2 * Real.pi * (1 - t) * p / N := by gcongr
        _ ≤ 1 := by have := (abs_le.1 h).1; linarith
    · have hmem : p - 1 ∈ Finset.range k := Finset.mem_range.2 (by omega)
      rw [← Finset.mul_prod_erase _ _ hmem]
      have h1 : |fac t N (p - 1)| ≤ 2 * (1 / 5) ^ N := by
        have hcast : (((p - 1 : ℕ) : ℝ) + 1) = p := by
          rw [Nat.cast_sub (by omega)]; simp
        rw [fac, hcast, ← mul_sub, abs_mul, abs_two]
        exact mul_le_mul_of_nonneg_left ((abs_cos_sub_cos_le _ _).trans h) (by norm_num)
      have h2 : ∏ j ∈ (Finset.range k).erase (p - 1), |fac t N j| ≤ 4 ^ N := by
        refine (Finset.prod_le_prod₀ (fun _ _ => abs_nonneg _) fun j _ => abs_fac_le t N j).trans ?_
        rw [Finset.prod_const]
        refine pow_le_pow_right₀ (by norm_num) ?_
        rw [Finset.card_erase_of_mem hmem, Finset.card_range]; omega
      calc _ ≤ (2 * (1 / 5) ^ N) * 4 ^ N :=
            mul_le_mul h1 h2 (Finset.prod_nonneg fun _ _ => abs_nonneg _) (by positivity)
        _ = 2 * (4 / 5) ^ N := by rw [mul_assoc, ← mul_pow]; norm_num
        _ ≤ 2 * 1 := by gcongr; exact pow_le_one₀ (by norm_num) (by norm_num)
        _ ≤ 3 := by norm_num
  calc |realJones t N| ≤ ∑ k ∈ Finset.range N, |∏ j ∈ Finset.range k, fac t N j| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _k ∈ Finset.range N, (3 : ℝ) := Finset.sum_le_sum hterm
    _ = 3 * N := by simp [mul_comm]

end MathlibExt.MurakamiYokota
