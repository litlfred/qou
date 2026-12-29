import QOU.Transcendental.MathlibExt.MurakamiYokota.Growth.ExpLe299

/-!
# Exponential growth of the sum: `exists_prod_ge`

A step of `Growth`.

Archimedean step: T3 exists_prod_ge
-/

set_option autoImplicit false

open Filter Topology MathlibExt.OddProducts

namespace MathlibExt.MurakamiYokota

/-- The largest partial product grows exponentially. -/
theorem exists_prod_ge {N i : ℕ} {L : ℝ} (hL : L = N + (i + 1 / 2)) (hL0 : 3000 ≤ L)
    (hi : (i : ℝ) + 1 / 2 ≤ L / 1000) :
    ∃ K, i ≤ K ∧ K < N ∧ Real.exp (0.022 * L - 3) / L ^ 2 ≤
      |∏ j ∈ Finset.range K, fac ((i + 1 / 2) / (N + (i + 1 / 2))) N j| := by
  have hi0 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
  have hN' : (0 : ℝ) < N := by linarith
  have hN : 0 < N := by exact_mod_cast hN'
  have ha : (0 : ℝ) < (i : ℝ) + 1 / 2 := by positivity
  obtain ⟨M, hM1, hM2⟩ : ∃ M : ℕ, (M : ℝ) ≤ L / 6 - (i + 1 / 2) ∧ L / 6 - (i + 1 / 2) < M + 1 :=
    ⟨_, Nat.floor_le (by linarith), Nat.lt_floor_add_one _⟩
  obtain ⟨K₁, hK1, hK2⟩ : ∃ K : ℕ, L / 3 ≤ K ∧ (K : ℝ) < L / 3 + 1 :=
    ⟨_, Nat.le_ceil _, Nat.ceil_lt_add_one (by linarith)⟩
  obtain ⟨K, hK3, hK4⟩ : ∃ K : ℕ, (K : ℝ) ≤ 2 * L / 3 ∧ 2 * L / 3 < K + 1 :=
    ⟨_, Nat.floor_le (by linarith), Nat.lt_floor_add_one _⟩
  have hiM : i < M := by
    have : (i : ℝ) < M := by linarith
    exact_mod_cast this
  have hMK : M ≤ K₁ := by
    have : (M : ℝ) ≤ K₁ := by linarith
    exact_mod_cast this
  have hKK : K₁ ≤ K := by
    have : (K₁ : ℝ) ≤ K := by linarith
    exact_mod_cast this
  have hKN : K < N := by
    have : (K : ℝ) < N := by linarith
    exact_mod_cast this
  refine ⟨K, by omega, hKN, ?_⟩
  have h1 := prod_near_exp_ge hN hL hiM hM1 (by linarith)
  have h2 : Real.exp ((K₁ - M : ℕ) * (-0.021)) ≤
      ∏ j ∈ Finset.Ico M K₁, |fac ((i + 1 / 2) / (N + (i + 1 / 2))) N j| := by
    rw [Real.exp_nat_mul, ← Nat.card_Ico, ← Finset.prod_const]
    refine Finset.prod_le_prod₀ (fun _ _ => (Real.exp_pos _).le) fun j hj => ?_
    rw [Finset.mem_Ico] at hj
    have h3 : (M : ℝ) ≤ j := by exact_mod_cast hj.1
    have h4 : (j : ℝ) + 1 ≤ K₁ := by exact_mod_cast hj.2
    rw [fac_eq_cos hN ha]
    refine exp_le_098.trans ((fac_mid hN ha (by rw [← hL]; exact hi) ?_ ?_).trans (le_abs_self _))
    · rw [← hL]; linarith
    · rw [← hL]; linarith
  have h3 : Real.exp ((K - K₁ : ℕ) * 1.09) ≤
      ∏ j ∈ Finset.Ico K₁ K, |fac ((i + 1 / 2) / (N + (i + 1 / 2))) N j| := by
    rw [Real.exp_nat_mul, ← Nat.card_Ico, ← Finset.prod_const]
    refine Finset.prod_le_prod₀ (fun _ _ => (Real.exp_pos _).le) fun j hj => ?_
    rw [Finset.mem_Ico] at hj
    have h3 : (K₁ : ℝ) ≤ j := by exact_mod_cast hj.1
    have h4 : (j : ℝ) + 1 ≤ K := by exact_mod_cast hj.2
    rw [fac_eq_cos hN ha]
    refine exp_le_299.trans ((fac_high hN ha (by rw [← hL]; exact hi) ?_ ?_).trans (le_abs_self _))
    · rw [← hL]; linarith
    · rw [← hL]; linarith
  rw [Finset.abs_prod, ← Finset.prod_range_mul_prod_Ico _ hKK,
    ← Finset.prod_range_mul_prod_Ico _ hMK]
  calc Real.exp (0.022 * L - 3) / L ^ 2
      ≤ Real.exp (-1.0102 * L / 3 + (K₁ - M : ℕ) * (-0.021) + (K - K₁ : ℕ) * 1.09) / L ^ 2 := by
        gcongr
        rw [Nat.cast_sub hMK, Nat.cast_sub hKK]
        norm_num
        linarith
    _ = Real.exp (-1.0102 * L / 3) / L ^ 2 * Real.exp ((K₁ - M : ℕ) * (-0.021)) *
          Real.exp ((K - K₁ : ℕ) * 1.09) := by rw [Real.exp_add, Real.exp_add]; ring
    _ ≤ _ := by gcongr

end MathlibExt.MurakamiYokota
