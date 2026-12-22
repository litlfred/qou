import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.MetricSpace.Sequences
import Mathlib.Analysis.Complex.Basic

/-!
# Bounded power sums force `|βᵢ| ≤ 1`

If the power sums `Σ βᵢ ^ r` of finitely many complex numbers stay bounded for all large `r`,
then every `|βᵢ| ≤ 1`. Otherwise let `ρ > 1` be the largest modulus. The unit numbers `βᵢ / ρ`
of modulus one come back close to `1` together for arbitrarily large `r` (a compactness
argument on the torus), while the others shrink, so `|Σ βᵢ ^ r| ≥ ρ ^ r / 4` for those `r`.
-/

set_option autoImplicit false

namespace RiemannRoch

/-- Unit complex numbers return close to `1` together at arbitrarily large times. -/
theorem exists_pow_near_one {ι : Type*} [Fintype ι] (γ : ι → ℂ) (hγ : ∀ i, ‖γ i‖ = 1)
    {ε : ℝ} (hε : 0 < ε) (R : ℕ) :
    ∃ d, R ≤ d ∧ ∀ i, ‖γ i ^ d - 1‖ < ε := by
  let x : ℕ → (ι → ℂ) := fun s i => γ i ^ (R * s)
  have hx : ∀ s, x s ∈ Metric.closedBall (0 : ι → ℂ) 1 := by
    intro s
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i; simp [x, norm_pow, hγ]
  obtain ⟨a, -, φ, hφ, hlim⟩ := tendsto_subseq_of_bounded Metric.isBounded_closedBall hx
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hlim (ε / 2) (by positivity)
  have h1 := hN N le_rfl
  have h2 := hN (N + 1) (Nat.le_succ N)
  have hlt : φ N < φ (N + 1) := hφ (Nat.lt_succ_self N)
  have hd : dist (x (φ (N + 1))) (x (φ N)) < ε := by
    calc dist (x (φ (N + 1))) (x (φ N)) ≤ dist (x (φ (N + 1))) a + dist a (x (φ N)) :=
          dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := by
          rw [dist_comm a]; exact add_lt_add h2 h1
      _ = ε := by ring
  refine ⟨R * (φ (N + 1) - φ N), ?_, fun i => ?_⟩
  · calc R = R * 1 := (mul_one R).symm
      _ ≤ R * (φ (N + 1) - φ N) := Nat.mul_le_mul_left _ (by omega)
  · have hi : ‖x (φ (N + 1)) i - x (φ N) i‖ < ε :=
      by rw [← dist_eq_norm]; exact lt_of_le_of_lt (dist_le_pi_dist _ _ i) hd
    have e : x (φ (N + 1)) i - x (φ N) i = γ i ^ (R * φ N) * (γ i ^ (R * (φ (N + 1) - φ N)) - 1) := by
      simp only [x, mul_sub, mul_one, ← pow_add]
      congr 2
      rw [← Nat.mul_add, Nat.add_sub_cancel' hlt.le]
    rw [e, norm_mul, norm_pow, hγ, one_pow, one_mul] at hi
    exact hi

/-- **Bounded power sums.** -/
theorem norm_le_one_of_powerSum_bdd {ι : Type*} [Fintype ι] (β : ι → ℂ) (C : ℝ) (r₀ : ℕ)
    (h : ∀ r, r₀ ≤ r → ‖∑ i, β i ^ r‖ ≤ C) (i₀ : ι) : ‖β i₀‖ ≤ 1 := by
  by_contra hcon
  push_neg at hcon
  have hne : (Finset.univ : Finset ι).Nonempty := ⟨i₀, Finset.mem_univ _⟩
  set ρ := Finset.univ.sup' hne fun i => ‖β i‖ with hρ
  have hle : ∀ i, ‖β i‖ ≤ ρ := fun i => Finset.le_sup' (fun i => ‖β i‖) (Finset.mem_univ i)
  have hρ1 : 1 < ρ := lt_of_lt_of_le hcon (hle i₀)
  have hρ0 : 0 < ρ := by linarith
  obtain ⟨i₁, -, hi₁⟩ := Finset.exists_mem_eq_sup' hne fun i => ‖β i‖
  set T := Finset.univ.filter fun i => ‖β i‖ = ρ with hT
  have hTne : T.Nonempty := ⟨i₁, by simp [hT, ← hi₁, hρ]⟩
  have hsmall : ∀ i, ¬ ‖β i‖ = ρ → ‖β i‖ / ρ < 1 := by
    intro i hi
    rw [div_lt_one hρ0]; exact lt_of_le_of_ne (hle i) hi
  have hlim : Filter.Tendsto (fun d : ℕ => ∑ i ∈ Finset.univ.filter (fun i => ¬ ‖β i‖ = ρ),
      (‖β i‖ / ρ) ^ d) Filter.atTop (nhds 0) := by
    rw [show (0 : ℝ) = ∑ i ∈ Finset.univ.filter (fun i => ¬ ‖β i‖ = ρ), (0 : ℝ) by simp]
    refine tendsto_finset_sum _ fun i hi => ?_
    exact tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity)
      (hsmall i (Finset.mem_filter.1 hi).2)
  obtain ⟨R₁, hR₁⟩ := (Filter.tendsto_atTop'.1 hlim) (Set.Iio (1 / 4)) (Iio_mem_nhds (by norm_num))
  obtain ⟨R₂, hR₂⟩ := Filter.tendsto_atTop_atTop.1 (tendsto_pow_atTop_atTop_of_one_lt hρ1)
    (4 * (|C| + 1))
  let γ : T → ℂ := fun i => β i / ρ
  have hγ : ∀ i, ‖γ i‖ = 1 := by
    intro i
    have := (Finset.mem_filter.1 i.2).2
    simp [γ, norm_div, this, abs_of_pos hρ0, div_self hρ0.ne']
  obtain ⟨d, hdR, hd⟩ := exists_pow_near_one γ hγ (ε := 1 / 2) (by norm_num)
    (max (max R₁ R₂) (max r₀ 1))
  have hd1 : R₁ ≤ d := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hdR
  have hd2 : R₂ ≤ d := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hdR
  have hd3 : r₀ ≤ d := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hdR
  have hrest := hR₁ d hd1
  have hbig := hR₂ d hd2
  have hC := h d hd3
  -- split the sum
  have hsplit : ∑ i, β i ^ d = (ρ : ℂ) ^ d * (∑ i ∈ T, (β i / ρ) ^ d +
      ∑ i ∈ Finset.univ.filter (fun i => ¬ ‖β i‖ = ρ), (β i / ρ) ^ d) := by
    have : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ0.ne'
    have hterm : ∀ i, (ρ : ℂ) ^ d * (β i / ρ) ^ d = β i ^ d := fun i => by
      rw [div_pow, mul_div_cancel₀ _ (pow_ne_zero _ this)]
    rw [mul_add, Finset.mul_sum, Finset.mul_sum]
    simp_rw [hterm]
    rw [hT, Finset.sum_filter_add_sum_filter_not]
  have hre : (T.card : ℝ) / 2 ≤ (∑ i ∈ T, (β i / ρ) ^ d).re := by
    rw [Complex.re_sum]
    have : ∀ i ∈ T, (1 : ℝ) / 2 ≤ ((β i / ρ) ^ d).re := by
      intro i hi
      have h' := hd ⟨i, hi⟩
      have := Complex.abs_re_le_norm ((β i / ρ) ^ d - 1)
      simp only [γ, Complex.sub_re, Complex.one_re] at this
      have := abs_lt.1 (lt_of_le_of_lt this h')
      linarith [this.1]
    calc (T.card : ℝ) / 2 = ∑ i ∈ T, (1 : ℝ) / 2 := by simp [div_eq_mul_inv]
      _ ≤ _ := Finset.sum_le_sum this
  have hnorm_rest : ‖∑ i ∈ Finset.univ.filter (fun i => ¬ ‖β i‖ = ρ), (β i / ρ) ^ d‖ < 1 / 4 := by
    refine lt_of_le_of_lt (norm_sum_le _ _) ?_
    refine lt_of_le_of_lt (le_of_eq ?_) hrest
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [norm_pow, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0]
  have hTc : (1 : ℝ) ≤ T.card := by exact_mod_cast hTne.card_pos
  have hinner : (1 : ℝ) / 4 ≤ ‖∑ i ∈ T, (β i / ρ) ^ d +
      ∑ i ∈ Finset.univ.filter (fun i => ¬ ‖β i‖ = ρ), (β i / ρ) ^ d‖ := by
    have h1 := Complex.re_le_norm (∑ i ∈ T, (β i / ρ) ^ d +
      ∑ i ∈ Finset.univ.filter (fun i => ¬ ‖β i‖ = ρ), (β i / ρ) ^ d)
    have h2 := Complex.abs_re_le_norm (∑ i ∈ Finset.univ.filter (fun i => ¬ ‖β i‖ = ρ), (β i / ρ) ^ d)
    rw [Complex.add_re] at h1
    have := neg_abs_le (∑ i ∈ Finset.univ.filter (fun i => ¬ ‖β i‖ = ρ), (β i / ρ) ^ d).re
    linarith
  rw [hsplit, norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0] at hC
  have : ρ ^ d * (1 / 4) ≤ C := le_trans (mul_le_mul_of_nonneg_left hinner (by positivity)) hC
  have := le_abs_self C
  linarith

end RiemannRoch
