import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LargestProduct.LogDivTendstoZero

/-!
# The largest partial product: `log_topProd`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `log_topProd`
-/

set_option autoImplicit false

open Filter Topology Set

open MathlibExt.NearestInteger

namespace MathlibExt.MurakamiYokota

/-- **The size of the largest partial product**: its logarithm is `N` times the integral of
`log |2 cos b - 2 cos x|`, up to the one factor nearest to the zero, and up to `o(N)`. -/
theorem log_topProd {b y : ℝ} (h : TopAngle b y) (hirr : Irrational (2 * Real.pi /
    (2 * Real.pi + b))) :
    (∀ᶠ N : ℕ in atTop, topProd b y N ≠ 0) ∧
    Tendsto (fun N : ℕ => Real.log |topProd b y N| / N -
      Real.log (distZ (N * (2 * Real.pi / (2 * Real.pi + b)))) / N) atTop
        (𝓝 ((-ClausenFunctionMathlibFiller.Cl_2 (y + b) -
          ClausenFunctionMathlibFiller.Cl_2 (y - b)) / (2 * Real.pi + b))) := by
  obtain ⟨a1, a2, a5, a6, a7, a3, a4⟩ := h.bounds
  norm_num at a1 a2 a3 a4
  set θ := 2 * Real.pi + b with hθ
  have hθ0 : 0 < θ := by linarith
  set s : ℕ → ℝ := fun N => θ / N with hs
  have hs0 : ∀ᶠ N : ℕ in atTop, 0 < s N := by
    filter_upwards [eventually_gt_atTop 0] with N hN
    have : (0 : ℝ) < N := by exact_mod_cast hN
    simp only [hs]; positivity
  have hsl : Tendsto s atTop (𝓝 0) := tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  set p : ℕ → ℕ := fun N => (round (|b| / s N)).toNat with hp
  have hpc : ∀ᶠ N : ℕ in atTop, |(p N : ℝ) - (|b|) / s N| = distZ (N * (2 * Real.pi / θ)) := by
    filter_upwards [hs0] with N h1
    have h2 : 0 ≤ round (|b| / s N) := by
      rw [round_eq]; exact Int.floor_nonneg.2 (by positivity)
    have h3 : ((p N : ℕ) : ℝ) = ((round (|b| / s N) : ℤ) : ℝ) := by
      rw [hp]; dsimp only
      exact_mod_cast congrArg (Int.cast : ℤ → ℝ) (Int.toNat_of_nonneg h2)
    rw [h3, abs_sub_comm, ← distZ_eq hθ0]; rfl
  have hpd : ∀ᶠ N : ℕ in atTop, |(p N : ℝ) * s N - (|b|)| =
      s N * distZ (N * (2 * Real.pi / θ)) := by
    filter_upwards [hpc, hs0] with N h1 h2
    rw [← h1, ← abs_of_pos h2, ← abs_mul, abs_of_pos h2]
    congr 1; field_simp
  have hp2 : ∀ᶠ N : ℕ in atTop, |(p N : ℝ) * s N - (|b|)| ≤ s N / 2 := by
    filter_upwards [hpd, hs0] with N h1 h2
    rw [h1]; nlinarith [two_mul_distZ_le (N * (2 * Real.pi / θ))]
  have hpl : Tendsto (fun N => (p N : ℝ) * s N) atTop (𝓝 (|b|)) := by
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) hp2 ?_
    simpa using hsl.div_const 2
  set K : ℕ → ℕ := fun N => ⌊y / s N⌋₊ with hK
  have hKi : ∀ᶠ N : ℕ in atTop, ∀ j : ℕ, j ≤ K N ↔ (j : ℝ) * s N ≤ y := by
    filter_upwards [hs0] with N h1 j
    rw [hK]; dsimp only
    rw [Nat.le_floor_iff (by positivity), le_div_iff₀ h1]
  have key := riemann_log h.ne h.small (by linarith) (by linarith) hs0 hsl hp2 hKi
  obtain ⟨c, hc, hlow⟩ := cosF_lower h.ne h.small (y := y) (by linarith)
  -- the nearest index is among `1, …, K`
  have hpmem : ∀ᶠ N : ℕ in atTop, p N ∈ Finset.Icc 1 (K N) := by
    filter_upwards [hpl.eventually (lt_mem_nhds a7), hpl.eventually (gt_mem_nhds
      (by linarith [h.small] : |b| < y)), hKi] with N h1 h2 h3
    refine Finset.mem_Icc.2 ⟨Nat.pos_of_ne_zero fun h0 => ?_, (h3 _).2 h2.le⟩
    rw [h0] at h1; simp at h1
  have hirrN : ∀ N : ℕ, 0 < N → Irrational (N * (2 * Real.pi / θ)) := fun N hN =>
    hirr.natCast_mul hN.ne'
  have hd0 : ∀ N : ℕ, 0 < N → 0 < distZ (N * (2 * Real.pi / θ)) := fun N hN =>
    distZ_pos (hirrN N hN).ne_int
  have hne : ∀ᶠ N : ℕ in atTop, ∀ j ∈ Finset.Icc 1 (K N), cosF b (j * s N) ≠ 0 := by
    filter_upwards [hs0, hKi, eventually_gt_atTop 0] with N h1 h2 hN j hj
    have h3 := (h2 j).1 (Finset.mem_Icc.1 hj).2
    have h4 := hlow (j * s N) ⟨by positivity, h3⟩
    intro h0
    rw [h0, abs_zero] at h4
    have h5 : |(j : ℝ) * s N - (|b|)| = 0 := le_antisymm
      (nonpos_of_mul_nonpos_right h4 hc) (abs_nonneg _)
    have h6 : (|b|) / s N = ((j : ℤ) : ℝ) := by
      rw [div_eq_iff h1.ne']; push_cast
      linarith [sub_eq_zero.1 (abs_eq_zero.1 h5)]
    have h7 := hd0 N hN
    rw [← distZ_eq hθ0] at h7
    change 0 < distZ (|b| / s N) at h7
    rw [h6, distZ, round_intCast, sub_self, abs_zero] at h7
    exact lt_irrefl _ h7
  have hprod : ∀ N, topProd b y N = ∏ j ∈ Finset.Icc 1 (K N), cosF b (j * s N) := fun N => by
    rw [topProd, Finset.range_eq_Ico, ← Finset.Ico_add_one_right_eq_Icc,
      ← Finset.prod_Ico_add' (fun j : ℕ => cosF b (j * s N)) 0 (K N) 1]
    refine Finset.prod_congr rfl fun j _ => ?_
    push_cast; rfl
  refine ⟨?_, ?_⟩
  · filter_upwards [hne] with N h1
    rw [hprod]; exact Finset.prod_ne_zero_iff.2 h1
  -- the factor nearest to the zero
  have hq : Tendsto (fun N : ℕ => (Real.log |cosF b (p N * s N)| -
      Real.log (distZ (N * (2 * Real.pi / θ)))) / N) atTop (𝓝 0) := by
    have hb : Tendsto (fun N : ℕ => (|Real.log c| + Real.log 2 + |Real.log θ|) / (N : ℝ) +
        Real.log N / N) atTop (𝓝 0) := by
      simpa using (tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop (R := ℝ))).add
        log_div_tendsto_zero
    refine squeeze_zero_norm' ?_ hb
    filter_upwards [hpd, hs0, hpmem, hKi, eventually_gt_atTop 0] with N h1 h2 h3 h4 hN
    have hN' : (0 : ℝ) < N := by exact_mod_cast hN
    have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
    have hd := hd0 N hN
    have l1 := hlow (p N * s N) ⟨by positivity, (h4 _).1 (Finset.mem_Icc.1 h3).2⟩
    have l2 := abs_cosF_le_mul b (p N * s N)
    rw [h1] at l1 l2
    have hpos : 0 < c * (s N * distZ (N * (2 * Real.pi / θ))) := by positivity
    have m1 := Real.log_le_log hpos l1
    have m2 := Real.log_le_log (hpos.trans_le l1) l2
    rw [Real.log_mul hc.ne' (by positivity), Real.log_mul h2.ne' hd.ne'] at m1
    rw [Real.log_mul two_ne_zero (by positivity), Real.log_mul h2.ne' hd.ne'] at m2
    have e : Real.log (s N) = Real.log θ - Real.log N := Real.log_div hθ0.ne' hN'.ne'
    rw [e] at m1 m2
    have n1 := Real.log_nonneg hN1
    have n2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
    have n3 := neg_abs_le (Real.log c)
    have n4 := neg_abs_le (Real.log θ)
    have n5 := le_abs_self (Real.log θ)
    have n6 := abs_nonneg (Real.log c)
    rw [norm_div, Real.norm_natCast, ← add_div]
    refine div_le_div_of_nonneg_right ?_ hN'.le
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> linarith
  have hsum := (key.div_const θ).add hq
  rw [add_zero] at hsum
  refine hsum.congr' ?_
  filter_upwards [hne, hpmem, eventually_gt_atTop 0] with N h1 h2 hN
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  rw [hprod, Finset.abs_prod, Real.log_prod _ _ fun j hj => abs_ne_zero.2 (h1 j hj),
    ← Finset.add_sum_erase _ _ h2]
  set S := ∑ j ∈ (Finset.Icc 1 (K N)).erase (p N), Real.log |cosF b (j * s N)|
  have : s N * S / θ = S / N := by simp only [hs]; field_simp
  rw [this]; ring

end MathlibExt.MurakamiYokota
