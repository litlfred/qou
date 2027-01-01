import MathlibExt.PartialProducts
import QOU.Transcendental.MathlibExt.MurakamiYokota.Growth.ExistsProdGe

/-!
# Exponential growth of the sum

At `t = (i + 1/2)/(N + i + 1/2)`, with `t` small, the sum is larger than `e^{N/100}` for large `N`.

-- Ref: [murakami-h2011] https://arxiv.org/abs/1102.3530 (Thm 1.2)

Archimedean step: T3 exists_growth
-/

set_option autoImplicit false

open Filter Topology MathlibExt.OddProducts MathlibExt.PartialProducts

namespace MathlibExt.MurakamiYokota

/-- **At `t = (i + 1/2)/(N + i + 1/2)` the sum grows exponentially in `N`.** -/
theorem exists_growth : ∃ N₀ : ℕ, ∀ N i : ℕ, N₀ ≤ N →
    (i : ℝ) + 1 / 2 ≤ (N + (i + 1 / 2)) / 1000 →
      Real.exp (N / 100) < |realJones ((i + 1 / 2) / (N + (i + 1 / 2))) N| := by
  have h1 : Tendsto (fun x : ℝ => x ^ 3 * Real.exp (-0.012 * x)) atTop (𝓝 0) := by
    have := Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 3
    have h2 := (this.comp (tendsto_id.const_mul_atTop (by norm_num : (0 : ℝ) < 0.012))).const_mul
      ((0.012 : ℝ) ^ 3)⁻¹
    rw [mul_zero] at h2
    refine h2.congr fun x => ?_
    simp only [Function.comp, id, mul_pow]
    rw [neg_mul]
    field_simp
  obtain ⟨A, hA⟩ := eventually_atTop.1 (h1.eventually (gt_mem_nhds
    (by positivity : (0 : ℝ) < Real.exp (-3) / 2)))
  refine ⟨⌈max A 3000⌉₊, fun N i hN hi => ?_⟩
  have hNA : max A 3000 ≤ N := (Nat.le_ceil _).trans (by exact_mod_cast hN)
  have hi0 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
  obtain ⟨L, hL⟩ : ∃ L : ℝ, L = N + (i + 1 / 2) := ⟨_, rfl⟩
  have hNL : (N : ℝ) ≤ L := by linarith
  have hLA : max A 3000 ≤ L := hNA.trans hNL
  have hL3 : 3000 ≤ L := (le_max_right _ _).trans hLA
  obtain ⟨K, hiK, hKN, hK⟩ := exists_prod_ge hL hL3 (by rw [hL]; exact hi)
  have hN0 : 0 < N := by omega
  have ha0 : (0 : ℝ) < i + 1 / 2 := by positivity
  have h2 : |∏ j ∈ Finset.range K, fac ((i + 1 / 2) / (N + (i + 1 / 2))) N j| - N ≤
      |realJones ((i + 1 / 2) / (N + (i + 1 / 2))) N| := by
    refine abs_prod_sub_le_abs_sum hKN hiK (fun j hj => ?_) fun j hj hjN => ?_
    · have hji : (j : ℝ) + 1 ≤ i := by exact_mod_cast hj
      have hpi := Real.pi_pos
      have hpi2 := Real.pi_lt_d2
      have hL' : (0 : ℝ) < N + (i + 1 / 2) := by positivity
      have hN' : (0 : ℝ) < N := by exact_mod_cast hN0
      have h3 : ((i : ℝ) + 1 / 2) / (N + (i + 1 / 2)) ≤ 1 / 1000 := by
        rw [div_le_iff₀ hL']; linarith
      have h4 : 2 * Real.pi * (1 - (i + 1 / 2) / (N + (i + 1 / 2))) * (j + 1) / N =
          2 * Real.pi * ((j + 1) / (N + (i + 1 / 2))) := by field_simp; ring
      have h5 : ((j : ℝ) + 1) / (N + (i + 1 / 2)) ≤ 1 / 1000 := by
        rw [div_le_iff₀ hL']; linarith
      refine abs_fac_le_one (by positivity) (by nlinarith) ?_ ?_
      · rw [h4]; positivity
      · rw [h4]; nlinarith
    · have : (i : ℝ) ≤ j := by exact_mod_cast hj
      rw [fac_eq_sin hN0 ha0]
      exact fac_pos hN0 ha0 (by linarith) hjN
  have h3 := hA L ((le_max_left _ _).trans hLA)
  have hL0 : 0 < L := by linarith
  have h4 : 2 * L * Real.exp (L / 100) < Real.exp (0.022 * L - 3) / L ^ 2 := by
    rw [lt_div_iff₀ (by positivity)]
    calc 2 * L * Real.exp (L / 100) * L ^ 2
        = 2 * (L ^ 3 * Real.exp (-0.012 * L)) * Real.exp (0.022 * L) := by
          rw [mul_assoc 2 _ (Real.exp (0.022 * L)), mul_assoc (L ^ 3), ← Real.exp_add,
            show -0.012 * L + 0.022 * L = L / 100 by ring]
          ring
      _ < 2 * (Real.exp (-3) / 2) * Real.exp (0.022 * L) := by gcongr
      _ = _ := by rw [show 0.022 * L - 3 = -3 + 0.022 * L by ring, Real.exp_add]; ring
  have h5 : 1 ≤ Real.exp (L / 100) := Real.one_le_exp (by positivity)
  have h6 : Real.exp (N / 100) ≤ Real.exp (L / 100) := by gcongr
  nlinarith

end MathlibExt.MurakamiYokota
