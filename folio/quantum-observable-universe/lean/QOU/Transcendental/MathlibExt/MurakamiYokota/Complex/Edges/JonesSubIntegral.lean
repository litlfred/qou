import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Edges.KernelCLeft

/-!
# The other edges of the contour: `jones_sub_integral`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `jones_sub_integral`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

set_option maxHeartbeats 1600000 in
/-- **The colored Jones polynomial is an integral along the line through the saddle point**, up to
a term that is exponentially smaller. -/
theorem jones_sub_integral {u : ℂ} {δ : ℝ} (hδ : 0 < δ) (hd : SmallData u δ) :
    ∃ K d : ℝ, 0 < K ∧ 0 < d ∧ ∀ᶠ N : ℕ in atTop,
      (∀ y ∈ Icc 2 (xiC u).im, ContinuousAt (fun y : ℝ =>
        kernelC u N ((saddle u).re + y * I)) y) ∧
      ‖QOU.BraidKnot.HabiroNewtonLadder.coloredJones41 (exp (xiC u / N)) N -
        N / xiC u * (I * ∫ y in (3 : ℝ)..(xiC u).im, kernelC u N ((saddle u).re + y * I))‖ ≤
        K * N * Real.exp (N * (rateC u (saddle u) - d)) := by
  have hpi := Real.pi_gt_three
  have hpi1 := Real.pi_gt_d2
  have hpi2 := Real.pi_lt_d2
  have ha := hd.pos
  have ha1 : u.re ≤ 1 / 10 := (re_le_norm u).trans hd.small
  obtain ⟨t1, t2, t5, t6, t3, t4⟩ := xiC_facts hd.small
  norm_num at t1 t2
  have hξ := xiC_ne_zero (hd.small.trans (by norm_num))
  obtain ⟨A, hA, hP⟩ := interpC_norm_le ha
  obtain ⟨B, hB, hk⟩ := kernelC_bound ha (hd.small.trans (by norm_num))
  obtain ⟨x1, x2⟩ := abs_le.1 hd.re_le
  set x₀ := (saddle u).re
  set θ := (xiC u).im with hθ
  set H := rateC u (saddle u)
  set d := min δ (u.re / 20) with hdd
  have hd0 : 0 < d := lt_min hδ (by positivity)
  have hdδ : d ≤ δ := min_le_left _ _
  have hda : d ≤ u.re / 20 := min_le_right _ _
  have hξe : xiC u = u.re + θ * I := by
    conv_lhs => rw [← Complex.re_add_im (xiC u)]
    rw [xiC_re]
  have hrw : ∀ x y : ℝ, ((x : ℂ) + y * I).re = x ∧ ((x : ℂ) + y * I).im = y := fun x y => by simp
  refine ⟨A + A * B * 9 + A * 2, d, by positivity, hd0, ?_⟩
  have hhalf : ∀ᶠ N : ℕ in atTop, Real.exp (-(u.re / 41 * N)) < 1 / 2 := by
    have := Real.tendsto_exp_neg_atTop_nhds_zero.comp ((tendsto_natCast_atTop_atTop
      (R := ℝ)).const_mul_atTop (by positivity : 0 < u.re / 41))
    exact this.eventually (gt_mem_nhds (by norm_num))
  filter_upwards [hhalf, eventually_ge_atTop 20] with N hN2 hN20
  have hN : 0 < N := by omega
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hN20' : (20 : ℝ) ≤ N := by exact_mod_cast hN20
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have h0 : xiC u / N ≠ 0 := div_ne_zero hξ hNc
  -- the left edge
  have hL1 : ∀ y : ℝ, 2 ≤ y → 1 / 2 ≤ ‖1 + exp (2 * Real.pi * I * (x₀ + y * I) / (xiC u / N))‖ :=
    fun y hy => by
      have h1 := (kernelC_left hd hN hy).trans hN2.le
      have h2 := norm_sub_norm_le (1 : ℂ) (-exp (2 * Real.pi * I * (x₀ + y * I) / (xiC u / N)))
      rw [norm_one, norm_neg, sub_neg_eq_add] at h2
      linarith
  have hL2 : ∀ y : ℝ, 2 ≤ y →
      ‖(1 + exp (2 * Real.pi * I * (x₀ + y * I) / (xiC u / N)))⁻¹‖ ≤ 2 := fun y hy => by
    rw [norm_inv]; refine (inv_anti₀ (by norm_num) (hL1 y hy)).trans (by norm_num)
  have hcont : ∀ y : ℝ, 2 ≤ y → ContinuousAt (fun y : ℝ => kernelC u N (x₀ + y * I)) y :=
    fun y hy => by
      have h1 := (differentiableAt_interpC_half ha hN (w := (x₀ : ℂ) + y * I)
        (by rw [(hrw x₀ y).1]; linarith)).continuousAt
      refine ContinuousAt.mul (h1.comp (f := fun y : ℝ => (x₀ : ℂ) + y * I) (by fun_prop))
        (ContinuousAt.inv₀ (by fun_prop) fun h => ?_)
      have := hL1 y hy
      rw [h, norm_zero] at this
      linarith
  refine ⟨fun y hy => hcont y hy.1, ?_⟩
  -- the splitting index
  set K := ⌈(N : ℝ) / 3⌉₊ with hK
  have hK1 : (N : ℝ) / 3 ≤ K := Nat.le_ceil _
  have hK2 : (K : ℝ) < N / 3 + 1 := Nat.ceil_lt_add_one (by positivity)
  have hKN' : (K : ℝ) < N := by linarith
  have hKN : K < N := by exact_mod_cast hKN'
  set c := (K : ℝ) * (θ / N) with hc
  have hc1 : 2 ≤ c := by
    have : θ / 3 = N / 3 * (θ / N) := by field_simp
    have : θ / 3 ≤ c := by rw [this, hc]; gcongr
    linarith
  have hc2 : c ≤ 3 := by
    have h1 : c ≤ (N / 3 + 1) * (θ / N) := by rw [hc]; gcongr
    have h2 : (N / 3 + 1) * (θ / N) = θ / 3 + θ / N := by field_simp
    have h3 : θ / N ≤ 6.4 / 20 := by gcongr; linarith
    norm_num at h3; linarith
  set X := Real.exp (N * (H - d)) with hX
  have hX0 : 0 < X := Real.exp_pos _
  have hmono : ∀ w : ℂ, rateC u w ≤ H - d → Real.exp (N * rateC u w) ≤ X := fun w hw =>
    Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left hw hN'.le)
  have hker : ∀ (w : ℂ) (b : ℝ), |w.re| ≤ u.re → rateC u w ≤ H - d →
      ‖(1 + exp (2 * Real.pi * I * w / (xiC u / N)))⁻¹‖ ≤ b → ‖kernelC u N w‖ ≤ A * X * b :=
    fun w b w1 w2 w3 => by
      unfold kernelC
      rw [norm_mul]
      refine mul_le_mul ((hP N hN w w1).trans ?_) w3 (norm_nonneg _) (by positivity)
      exact mul_le_mul_of_nonneg_left (hmono w w2) hA.le
  -- the first terms of the sum
  have hlow : ‖∑ k ∈ Finset.range K, interpC u (xiC u / N) (k * (xiC u / N))‖ ≤ N * (A * X) := by
    refine (norm_sum_le _ _).trans ((Finset.sum_le_card_nsmul _ _ (A * X) fun k hk => ?_).trans ?_)
    · have hk1 : (k : ℝ) + 1 ≤ K := by exact_mod_cast Finset.mem_range.1 hk
      have ew : (k : ℂ) * (xiC u / N) = (((k + 1 / 2) * (u.re / N) : ℝ) +
          ((k + 1 / 2) * (θ / N) : ℝ) * I) - xiC u / N / 2 := by
        conv_lhs => rw [hξe]
        conv_rhs => rw [hξe]
        push_cast; field_simp; ring
      rw [ew]
      have q1 : ((k : ℝ) + 1 / 2) * (u.re / N) ≤ u.re := by
        have : (N : ℝ) * (u.re / N) = u.re := by field_simp
        calc _ ≤ (N : ℝ) * (u.re / N) := by gcongr; linarith
          _ = _ := this
      have q2 : ((k : ℝ) + 1 / 2) * (θ / N) ≤ c := by rw [hc]; gcongr; linarith
      have q0 : |((k : ℝ) + 1 / 2) * (u.re / N)| ≤ u.re := by
        rw [abs_of_nonneg (by positivity)]; exact q1
      refine (hP N hN _ (by rw [(hrw _ _).1]; exact q0)).trans
        (mul_le_mul_of_nonneg_left (hmono _ ?_) hA.le)
      refine (hd.far _ _ q0 (by positivity) (by linarith) ?_).trans (by linarith)
      rw [abs_sub_comm]; exact le_trans (by linarith) (le_abs_self _)
    · rw [Finset.card_range, nsmul_eq_mul]
      gcongr
  -- the edges
  have hbot : ‖∫ x : ℝ in x₀..u.re, kernelC u N (x + c * I)‖ ≤ A * X * B * |u.re - x₀| := by
    refine intervalIntegral.norm_integral_le_of_norm_le_const fun x hx => ?_
    rw [uIoc_of_le (by linarith)] at hx
    have hxa : |x| ≤ u.re := abs_le.2 ⟨by linarith [hx.1], hx.2⟩
    refine hker _ B (by rw [(hrw x c).1]; exact hxa) ?_ ?_
    · refine (hd.far x c hxa (by linarith) (by linarith) ?_).trans (by linarith)
      rw [abs_sub_comm]; exact le_trans (by linarith) (le_abs_self _)
    · have e : (x : ℂ) + c * I = K * (xiC u / N) + ((x - K * (u.re / N) : ℝ) : ℂ) := by
        rw [hξe, hc]; push_cast; ring
      rw [e]; exact (hk N hN K _).1
  have htop : ‖∫ x : ℝ in x₀..u.re, kernelC u N (x + θ * I)‖ ≤ A * X * B * |u.re - x₀| := by
    refine intervalIntegral.norm_integral_le_of_norm_le_const fun x hx => ?_
    rw [uIoc_of_le (by linarith)] at hx
    have hxa : |x| ≤ u.re := abs_le.2 ⟨by linarith [hx.1], hx.2⟩
    refine hker _ B (by rw [(hrw x θ).1]; exact hxa) ?_ ?_
    · refine (hd.far x θ hxa (by linarith) t6 ?_).trans (by linarith)
      exact le_trans (by linarith) (le_abs_self _)
    · have e : (x : ℂ) + θ * I = N * (xiC u / N) + ((x - u.re : ℝ) : ℂ) := by
        rw [mul_div_cancel₀ _ hNc, hξe]; push_cast; ring
      rw [e]; exact (hk N hN N _).1
  have hright : ‖∫ y : ℝ in c..θ, kernelC u N (u.re + y * I)‖ ≤ A * X * B * |θ - c| := by
    refine intervalIntegral.norm_integral_le_of_norm_le_const fun y hy => ?_
    rw [uIoc_of_le (by linarith)] at hy
    have hxa : |u.re| ≤ u.re := (abs_of_pos ha).le
    have e : (u.re : ℂ) + y * I = N * (xiC u / N) + I * ((y - θ : ℝ) : ℂ) := by
      rw [mul_div_cancel₀ _ hNc, hξe]; push_cast; ring
    have k := hk N hN N (y - θ)
    rw [← e] at k
    rcases le_total (1 / 10) (|y - 5 * Real.pi / 3|) with g | g
    · exact hker _ B (by rw [(hrw _ y).1]; exact hxa) ((hd.far u.re y hxa (by linarith [hy.1])
        (by linarith [hy.2]) g).trans (by linarith)) k.2.1
    · have k1 := hP N hN (u.re + y * I) (by rw [(hrw _ y).1]; exact hxa)
      have k2 := hd.right y g
      have g2 := (abs_le.1 g).2
      unfold kernelC
      rw [norm_mul]
      refine (mul_le_mul k1 k.2.2 (norm_nonneg _) (by positivity)).trans ?_
      have k3 : 2 * Real.pi * u.re * (y - θ) / ‖xiC u‖ ^ 2 ≤ -(u.re / 10) := by
        rw [div_le_iff₀ (by positivity)]
        have z1 : u.re / 10 * ‖xiC u‖ ^ 2 ≤ u.re / 10 * 41 := by gcongr
        have z2 : (y - θ) ≤ -(84 / 100) := by linarith
        have z3 : 2 * Real.pi * u.re * (y - θ) ≤ 2 * Real.pi * u.re * -(84 / 100) :=
          mul_le_mul_of_nonneg_left z2 (by positivity)
        nlinarith
      rw [show A * Real.exp (N * rateC u (u.re + y * I)) * (B * Real.exp (N *
        (2 * Real.pi * u.re * (y - θ) / ‖xiC u‖ ^ 2))) = A * (Real.exp (N * rateC u (u.re + y * I))
        * Real.exp (N * (2 * Real.pi * u.re * (y - θ) / ‖xiC u‖ ^ 2))) * B by ring,
        ← Real.exp_add, ← mul_add]
      have : Real.exp (N * (rateC u (u.re + y * I) +
          2 * Real.pi * u.re * (y - θ) / ‖xiC u‖ ^ 2)) ≤ X := by
        refine Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left ?_ hN'.le)
        linarith
      gcongr
  have hleft : ‖∫ y : ℝ in c..3, kernelC u N (x₀ + y * I)‖ ≤ A * X * 2 * |3 - c| := by
    refine intervalIntegral.norm_integral_le_of_norm_le_const fun y hy => ?_
    rw [uIoc_of_le hc2] at hy
    have hxa : |x₀| ≤ u.re := abs_le.2 ⟨by linarith, by linarith⟩
    refine hker _ 2 (by rw [(hrw _ y).1]; exact hxa) ((hd.far x₀ y hxa (by linarith [hy.1])
      (by linarith [hy.2]) ?_).trans (by linarith)) (hL2 y (by linarith [hy.1]))
    rw [abs_sub_comm]; exact le_trans (by linarith [hy.2]) (le_abs_self _)
  have hint : ∀ p q : ℝ, 2 ≤ p → p ≤ q → IntervalIntegrable
      (fun y : ℝ => kernelC u N (x₀ + y * I)) MeasureTheory.volume p q := fun p q h1 h2 =>
    ContinuousOn.intervalIntegrable fun y hy => by
      rw [uIcc_of_le h2] at hy
      exact (hcont y (h1.trans hy.1)).continuousWithinAt
  have hsplit := intervalIntegral.integral_add_adjacent_intervals (hint c 3 hc1 hc2)
    (hint 3 θ (by norm_num) (by linarith))
  -- collecting
  rw [coloredJones41_eq_sum hN ha, ← Finset.sum_range_add_sum_Ico _ hKN.le,
    sum_interpC_eq ha (by linarith) hKN (x₀ := x₀) (by linarith) (by
      have h1 : u.re / 3 = N / 3 * (u.re / N) := by field_simp
      have h2 : N / 3 * (u.re / N) ≤ (K + 1 / 2) * (u.re / N) := by gcongr; linarith
      linarith), ← hθ, ← hc, rectInt, ← hsplit]
  set S := ∑ k ∈ Finset.range K, interpC u (xiC u / N) (k * (xiC u / N))
  set I1 := ∫ x : ℝ in x₀..u.re, kernelC u N (x + c * I)
  set I2 := ∫ x : ℝ in x₀..u.re, kernelC u N (x + θ * I)
  set I3 := ∫ y : ℝ in c..θ, kernelC u N (u.re + y * I)
  set I4 := ∫ y : ℝ in c..3, kernelC u N (x₀ + y * I)
  set I5 := ∫ y : ℝ in (3 : ℝ)..θ, kernelC u N (x₀ + y * I)
  have e : S + -(N / xiC u) * (I1 - I2 + I * I3 - I * (I4 + I5)) - N / xiC u * (I * I5) =
      S - N / xiC u * (I1 - I2 + I * I3 - I * I4) := by ring
  rw [e]
  have nN : ‖(N : ℂ) / xiC u‖ ≤ N := by
    rw [norm_div, Complex.norm_natCast]; exact div_le_self hN'.le t3
  have l1 : |u.re - x₀| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  have l2 : |θ - c| ≤ 7 := abs_le.2 ⟨by linarith, by linarith⟩
  have l3 : |3 - c| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
  have w1 : ‖I1 - I2 + I * I3 - I * I4‖ ≤ A * X * B * 9 + A * X * 2 := by
    refine (norm_sub_le _ _).trans ?_
    have := norm_add_le (I1 - I2) (I * I3)
    have := norm_sub_le I1 I2
    rw [norm_mul, Complex.norm_I, one_mul] at *
    have z1 := mul_le_mul_of_nonneg_left l1 (by positivity : 0 ≤ A * X * B)
    have z2 := mul_le_mul_of_nonneg_left l2 (by positivity : 0 ≤ A * X * B)
    have z3 := mul_le_mul_of_nonneg_left l3 (by positivity : 0 ≤ A * X * 2)
    linarith
  refine (norm_sub_le _ _).trans ?_
  rw [norm_mul]
  have w2 := mul_le_mul nN w1 (norm_nonneg _) hN'.le
  calc _ ≤ N * (A * X) + N * (A * X * B * 9 + A * X * 2) := add_le_add hlow w2
    _ = _ := by ring

end MathlibExt.MurakamiYokota
