/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Products of `(1 − a x qˡ)/(1 − b x qˡ)` over an interval of integers

For `0 < |q| < 1` and `x` in a compact set on which no `b x qˡ` equals `1`, the product of `N`
consecutive factors is at most `C · max(1, Π|a_i/b_i|)^N`, uniformly in `x` and in the position of the
interval.

*Why.* For `l ≥ 0` a factor is `1 + O(|q|ˡ)`, and for `l < 0` it is `a/b · (1 + O(|q|^{|l|}))`.

Archimedean step: T1 `exists_prod_ratio_le`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.QRatio

/-- `1 − c x qᵐ` stays away from `0`. -/
theorem exists_le_norm {q c : ℂ} (hq : ‖q‖ < 1) {K : Set ℂ} (hK : IsCompact K)
    (h : ∀ x ∈ K, ∀ m : ℕ, c * x * q ^ m ≠ 1) : ∃ δ > 0, ∀ x ∈ K, ∀ m : ℕ, δ ≤ ‖1 - c * x * q ^ m‖ := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨1, one_pos, by simp⟩
  have hc := hK.prod (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).isCompact_insert_range
  obtain ⟨p, hp, hmin⟩ := hc.exists_isMinOn (hne.prod (insert_nonempty _ _))
    (f := fun p : ℂ × ℂ => ‖1 - c * p.1 * p.2‖) (by fun_prop)
  refine ⟨‖1 - c * p.1 * p.2‖, norm_pos_iff.2 fun h0 => ?_, fun x hx m =>
    isMinOn_iff.1 hmin (x, q ^ m) ⟨hx, mem_insert_of_mem _ (mem_range_self m)⟩⟩
  rcases hp.2 with h1 | ⟨m, h1⟩
  · rw [h1] at h0; simp at h0
  · exact h p.1 hp.1 m (by simp only at h1; rw [h1]; exact (sub_eq_zero.1 h0).symm)

/-- One factor, on the side where it tends to `1`. -/
theorem exists_ratio_le {q : ℂ} (hq : ‖q‖ < 1) (a b : ℂ) {K : Set ℂ} (hK : IsCompact K)
    (h : ∀ x ∈ K, ∀ m : ℕ, b * x * q ^ m ≠ 1) :
    ∃ M ≥ 0, ∀ x ∈ K, ∀ m : ℕ, ‖(1 - a * x * q ^ m) / (1 - b * x * q ^ m)‖ ≤ 1 + M * ‖q‖ ^ m := by
  obtain ⟨δ, hδ, hle⟩ := exists_le_norm hq hK h
  obtain ⟨R, hR⟩ := hK.isBounded.exists_norm_le
  have hR' : ∀ x ∈ K, ‖x‖ ≤ max R 0 := fun x hx => (hR x hx).trans (le_max_left _ _)
  have h0 : 0 ≤ max R 0 := le_max_right _ _
  refine ⟨‖b - a‖ * max R 0 / δ, by positivity, fun x hx m => ?_⟩
  have hd := hle x hx m
  have hne : 1 - b * x * q ^ m ≠ 0 := norm_pos_iff.1 (hδ.trans_le hd)
  rw [show (1 - a * x * q ^ m) / (1 - b * x * q ^ m) = 1 + (b - a) * x * q ^ m / (1 - b * x * q ^ m) by
    rw [div_eq_iff hne, add_mul, div_mul_cancel₀ _ hne]; ring]
  refine (norm_add_le _ _).trans ?_
  rw [norm_one, norm_div, norm_mul, norm_mul, norm_pow]
  gcongr
  rw [div_mul_eq_mul_div]
  exact div_le_div₀ (by positivity) (by gcongr; exact hR' x hx) hδ hd

variable {ι : Type*} [Fintype ι]

/-- All factors at one integer `l`. -/
theorem exists_prod_factor_le {q : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {a b : ι → ℂ} (ha : ∀ i, a i ≠ 0)
    (hb : ∀ i, b i ≠ 0) {K : Set ℂ} (hK : IsCompact K) (hK0 : ∀ x ∈ K, x ≠ 0)
    (h : ∀ i, ∀ x ∈ K, ∀ l : ℤ, b i * x * q ^ l ≠ 1) :
    ∃ M ≥ 0, ∀ x ∈ K, ∀ l : ℤ, ‖∏ i, (1 - a i * x * q ^ l) / (1 - b i * x * q ^ l)‖ ≤
      max 1 ‖∏ i, a i / b i‖ * Real.exp (M * ‖q‖ ^ l.natAbs) := by
  have hKi : IsCompact ((fun x : ℂ => x⁻¹) '' K) :=
    hK.image_of_continuousOn (continuousOn_id.inv₀ hK0)
  choose M hM0 hM using fun i => exists_ratio_le hq (a i) (b i) hK fun x hx m => by simpa using h i x hx m
  choose M' hM0' hM' using fun i => exists_ratio_le hq (a i)⁻¹ (b i)⁻¹ hKi (by
    rintro _ ⟨x, hx, rfl⟩ m he
    refine h i x hx (-(m : ℤ)) ?_
    have := hK0 x hx
    have h1 := hb i
    have h2 := pow_ne_zero m hq0
    rw [zpow_neg, zpow_natCast]
    field_simp at he ⊢
    exact he.symm)
  have prod_le : ∀ (f : ι → ℂ) (N : ι → ℝ) (m : ℕ), (∀ i, ‖f i‖ ≤ 1 + N i * ‖q‖ ^ m) →
      ‖∏ i, f i‖ ≤ Real.exp ((∑ i, N i) * ‖q‖ ^ m) := fun f N m hf => by
    rw [norm_prod, Finset.sum_mul, Real.exp_sum]
    exact Finset.prod_le_prod (fun _ _ => norm_nonneg _) fun i _ =>
      (hf i).trans (by rw [add_comm]; exact Real.add_one_le_exp _)
  refine ⟨∑ i, M i + ∑ i, M' i, add_nonneg (Finset.sum_nonneg fun i _ => hM0 i) (Finset.sum_nonneg fun i _ => hM0' i),
    fun x hx l => ?_⟩
  have hs1 : 0 ≤ ∑ i, M i := Finset.sum_nonneg fun i _ => hM0 i
  have hs2 : 0 ≤ ∑ i, M' i := Finset.sum_nonneg fun i _ => hM0' i
  obtain ⟨m, rfl | rfl⟩ := l.eq_nat_or_neg
  · rw [Int.natAbs_natCast]
    refine (prod_le _ M m fun i => by simpa using hM i x hx m).trans ?_
    refine (Real.exp_le_exp.2 (by gcongr; linarith)).trans (le_mul_of_one_le_left (Real.exp_pos _).le (le_max_left _ _))
  · rw [Int.natAbs_neg, Int.natAbs_natCast]
    have e1 : ∏ i, (1 - a i * x * q ^ (-(m : ℤ))) / (1 - b i * x * q ^ (-(m : ℤ))) =
        (∏ i, a i / b i) * ∏ i, (1 - (a i)⁻¹ * x⁻¹ * q ^ m) / (1 - (b i)⁻¹ * x⁻¹ * q ^ m) := by
      rw [← Finset.prod_mul_distrib]
      refine Finset.prod_congr rfl fun i _ => ?_
      have h0 := hK0 x hx
      have h1 := hb i
      have h1' := ha i
      have h2 := pow_ne_zero m hq0
      have e2 : ∀ c : ℂ, c ≠ 0 → 1 - c * x * q ^ (-(m : ℤ)) = -(c * x * (q ^ m)⁻¹) * (1 - c⁻¹ * x⁻¹ * q ^ m) :=
        fun c hc => by rw [zpow_neg, zpow_natCast]; field_simp; ring
      rw [e2 _ h1', e2 _ h1, mul_div_mul_comm]
      congr 1
      field_simp
    rw [e1, norm_mul]
    refine mul_le_mul (le_max_right _ _) ((prod_le _ M' m fun i => hM' i x⁻¹ ⟨x, hx, rfl⟩ m).trans
      (Real.exp_le_exp.2 (by gcongr; linarith))) (norm_nonneg _) (by positivity)

theorem summable_pow_natAbs {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) : Summable fun l : ℤ => r ^ l.natAbs := by
  refine Summable.of_nat_of_neg ?_ ?_ <;> simpa using summable_geometric_of_lt_one h0 h1

/-- **The product over `N` consecutive integers.** -/
theorem exists_prod_ratio_le {q : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {a b : ι → ℂ} (ha : ∀ i, a i ≠ 0)
    (hb : ∀ i, b i ≠ 0) {K : Set ℂ} (hK : IsCompact K) (hK0 : ∀ x ∈ K, x ≠ 0)
    (h : ∀ i, ∀ x ∈ K, ∀ l : ℤ, b i * x * q ^ l ≠ 1) :
    ∃ C > 0, ∀ x ∈ K, ∀ k : ℤ, ∀ N : ℕ,
      ‖∏ s ∈ Finset.range N, ∏ i, (1 - a i * x * q ^ (k - s)) / (1 - b i * x * q ^ (k - s))‖ ≤
        C * max 1 ‖∏ i, a i / b i‖ ^ N := by
  obtain ⟨M, hM, hle⟩ := exists_prod_factor_le hq0 hq ha hb hK hK0 h
  have hsum := summable_pow_natAbs (norm_nonneg q) hq
  refine ⟨Real.exp (M * ∑' l : ℤ, ‖q‖ ^ l.natAbs), Real.exp_pos _, fun x hx k N => ?_⟩
  have hinj : Function.Injective fun s : ℕ => k - (s : ℤ) := fun s s' h => by simpa using h
  calc _ ≤ ∏ s ∈ Finset.range N, (max 1 ‖∏ i, a i / b i‖ * Real.exp (M * ‖q‖ ^ (k - s).natAbs)) := by
        rw [norm_prod]
        exact Finset.prod_le_prod (fun _ _ => norm_nonneg _) fun s _ => hle x hx _
    _ = Real.exp (M * ∑ l ∈ (Finset.range N).map ⟨_, hinj⟩, ‖q‖ ^ l.natAbs) * max 1 ‖∏ i, a i / b i‖ ^ N := by
        rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range, ← Real.exp_sum, Finset.sum_map,
          Finset.mul_sum, mul_comm]
        rfl
    _ ≤ _ := by
        gcongr
        exact hsum.sum_le_tsum _ fun _ _ => by positivity

end Complex.QRatio
