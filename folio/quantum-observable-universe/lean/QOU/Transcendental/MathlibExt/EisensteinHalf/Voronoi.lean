import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi.IntegralTsumKer

/-!
# Voronoi's formula at spectral parameter ½

The sum `dbl c + dbl (-c)` is the divisor series `Σ d(n) e^{-nt}`, `t = 2π / c`, up to its
singular part `(log t - γ) / t` and the constant `1 / 4`.

Archimedean step: T2 dbl_add_dbl_neg
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

section
variable {c : ℂ} (hc : 0 < c.re)
include hc

/-- **The Lambert series.** With `c = 2π/t` and `Re t > 0`,
`Σ_{m,j} (τ(cm + ij) + τ(-cm + ij)) = t Σ d(n) e^{-nt} - γ + log t - t/4`. -/
theorem dbl_add_dbl_neg {t : ℂ} (ht : t = 2 * Real.pi / c) (ht0 : 0 < t.re) :
    dbl c + dbl (-c) = t * lam t - Real.eulerMascheroniConstant + log t - t / 4 := by
  have hc0 : c ≠ 0 := fun h => by simp [h] at hc
  have hs1 := summable_term (.inl hc.ne')
  have hs2 := summable_term (c := -c) (.inl (by simpa using hc.ne'))
  have hs := (hs1.add hs2).prod_symm
  have hval : HasSum (fun j : ℕ => (∑' m : ℕ, ker (c * (m + 1)) j) / 2 +
      (∑' m : ℕ, ker (c * (m + 1)) (j + 1 : ℕ)) / 2 -
      ∫ x in (j : ℝ)..(j + 1 : ℕ), ∑' m : ℕ, ker (c * (m + 1)) x) (dbl c + dbl (-c)) := by
    have h1 : ∑' q : ℕ × ℕ, (tau (c * (q.swap.1 + 1) + I * q.swap.2) +
        tau (-c * (q.swap.1 + 1) + I * q.swap.2)) = dbl c + dbl (-c) := by
      rw [dbl, dbl, ← hs1.tsum_add hs2]
      exact (Equiv.prodComm ℕ ℕ).tsum_eq fun q : ℕ × ℕ =>
        tau (c * (q.1 + 1) + I * q.2) + tau (-c * (q.1 + 1) + I * q.2)
    rw [← h1]
    refine hs.hasSum.prod_fiberwise fun j => ?_
    have hk : ∀ x : ℝ, Summable fun m : ℕ => ker (c * (m + 1)) x := fun x =>
      .of_norm_bounded (summable_sq.mul_left _) fun m => norm_ker_le hc m x
    have hi : HasSum (fun m : ℕ => ∫ x in (j : ℝ)..(j + 1 : ℕ), ker (c * (m + 1)) x)
        (∫ x in (j : ℝ)..(j + 1 : ℕ), ∑' m : ℕ, ker (c * (m + 1)) x) := by
      refine intervalIntegral.hasSum_intervalIntegral_of_summable_norm
        (f := fun m : ℕ => (⟨ker (c * (m + 1)),
          continuous_ker (by simpa using mul_pos hc m.cast_add_one_pos)⟩ : C(ℝ, ℂ))) ?_
      refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun m => ?_)
        (summable_sq.mul_left (2 * (j + 1) / c.re ^ 2))
      refine (ContinuousMap.norm_le _ (by positivity)).2 fun x => ?_
      refine (norm_ker_le hc m x).trans ?_
      have hx : |(x : ℝ)| ≤ j + 1 := by
        obtain ⟨x, h2⟩ := x
        change x ∈ uIcc (j : ℝ) (j + 1 : ℕ) at h2
        rw [uIcc_of_le (by push_cast; linarith)] at h2
        rw [abs_of_nonneg ((Nat.cast_nonneg j).trans h2.1)]
        exact_mod_cast h2.2
      gcongr
    refine ((((hk j).hasSum.div_const 2).add ((hk (j + 1 : ℕ)).hasSum.div_const 2)).sub
      hi).congr_fun fun m => ?_
    have := tau_add_tau_neg (a := c * (m + 1)) (by simpa using mul_pos hc m.cast_add_one_pos) j
    rw [← this]
    simp only [Prod.swap_prod_mk]
    rw [neg_mul]
  set L : ℝ → ℂ := fun x => ∑' m : ℕ, ker (c * (m + 1)) x with hL
  have hLv : ∀ j : ℕ, L (j + 1 : ℕ) = t / 2 + t * (1 / (exp ((j + 1) * t) - 1)) -
      1 / ((j : ℂ) + 1) := fun j => by
    rw [hL]
    simp only
    rw [(hasSum_ker hc (by positivity : (0 : ℝ) < (j + 1 : ℕ))).tsum_eq, ← ht]
    have h6 : (Real.pi : ℂ) / c = t / 2 := by rw [ht]; ring
    rw [add_div, h6, show ∀ w : ℂ, 2 * Real.pi / w / c = 2 * (Real.pi / c) / w by intro w; ring, h6,
      mul_comm t]
    push_cast; ring
  have hL0 : L ((0 : ℕ) : ℝ) = 0 := by simp [hL, ker]
  have hE := hasSum_lam ht0
  have hE0 := hE.summable.tendsto_atTop_zero
  have hinv : Tendsto (fun j : ℕ => 1 / ((j : ℂ) + 1)) atTop (𝓝 0) := by
    have := (continuous_ofReal.tendsto 0).comp (tendsto_one_div_add_atTop_nhds_zero_nat)
    rw [ofReal_zero] at this
    exact this.congr fun j => by simp
  have hLlim : Tendsto (fun N : ℕ => L N) atTop (𝓝 (t / 2)) := by
    refine (tendsto_add_atTop_iff_nat 1).1 ?_
    have h1 := ((hE0.const_mul t).const_add (t / 2)).sub hinv
    rw [mul_zero, add_zero, sub_zero] at h1
    exact h1.congr fun j => (hLv j).symm
  have hexp : Tendsto (fun N : ℕ => log (1 - exp (-(N * t)))) atTop (𝓝 0) := by
    have h1 : Tendsto (fun N : ℕ => exp (-t) ^ N) atTop (𝓝 0) := by
      refine tendsto_pow_atTop_nhds_zero_of_norm_lt_one ?_
      rw [norm_exp, Real.exp_lt_one_iff, neg_re]; linarith
    have h2 := (h1.const_sub 1)
    rw [sub_zero] at h2
    have h3 := (continuousAt_clog one_mem_slitPlane).tendsto.comp h2
    rw [log_one] at h3
    refine h3.congr fun N => ?_
    show log (1 - exp (-t) ^ N) = _
    rw [← exp_nat_mul]; congr 3; ring
  have hgam : Tendsto (fun N : ℕ => ((harmonic N : ℝ) : ℂ) - (Real.log N : ℂ)) atTop
      (𝓝 (Real.eulerMascheroniConstant : ℂ)) := by
    have := (continuous_ofReal.tendsto _).comp Real.tendsto_harmonic_sub_log
    exact this.congr fun N => by simp
  have hlim := (((hE.tendsto_sum_nat.const_mul t).sub hgam).add_const (log t)).sub
    ((hLlim.div_const 2).add hexp)
  refine (tendsto_nhds_unique (hval.tendsto_sum_nat.congr' ?_) hlim).trans (by ring)
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hcL : Continuous L := continuous_tsum_ker hc
  have hint : ∑ j ∈ Finset.range N, ∫ x in (j : ℝ)..(j + 1 : ℕ), L x = ∫ x in (0 : ℝ)..N, L x := by
    have := intervalIntegral.sum_integral_adjacent_intervals (f := L) (μ := volume)
      (a := fun j : ℕ => (j : ℝ)) (n := N) fun j _ => hcL.intervalIntegrable _ _
    simpa using this
  have hh : ((harmonic N : ℝ) : ℂ) = ∑ j ∈ Finset.range N, 1 / ((j : ℂ) + 1) := by
    simp [harmonic]
  have hT : ∀ (h : ℕ → ℂ) (N : ℕ), ∑ j ∈ Finset.range N, (h j / 2 + h (j + 1) / 2) =
      ∑ j ∈ Finset.range N, h (j + 1) + h 0 / 2 - h N / 2 := fun h N => by
    induction N with
    | zero => simp
    | succ N ih => rw [Finset.sum_range_succ, ih, Finset.sum_range_succ]; ring
  rw [Finset.sum_sub_distrib, hT (fun j : ℕ => L j), hint,
    integral_tsum_ker hc ht ht0 hN, hL0, hh, Finset.sum_congr rfl fun j _ => hLv j,
    Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum]
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  ring

end

end MathlibExt.EisensteinHalf
