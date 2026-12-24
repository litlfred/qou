import QOU.Transcendental.MathlibExt.Tauberian.FourierMinorant
import Mathlib.Analysis.Fourier.RiemannLebesgueLemma
import Mathlib.NumberTheory.LSeries.Convergence
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# A Tauberian lower bound in short windows

Let `a n ≥ 0`, let the Dirichlet series `Σ a n n^{-s}` converge for `Re s > 1`, and let `Σ a n n^{-s} - A / (s - 1)`
extend to a continuous function on `Re s ≥ 1`, with `A > 0`. Then for every `δ > 0` the sums of `a n / n` over
`|log n - y| < δ` are bounded below by a positive constant for all large `y` (`exists_window_lower_bound`).

The proof compares the window with a function whose Fourier transform has compact support (`exists_minorant`). So the
values of the Dirichlet series on a bounded part of the line `Re s = 1` are enough, and the lemma of Riemann and Lebesgue
gives the limit. No upper bound for the sums is needed.

## References
- N. Wiener, Tauberian theorems, Ann. of Math. 33 (1932) 1–100
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

/-- The wave `exp (-2 π i t x)`. -/
noncomputable def wave (t x : ℝ) : ℂ := cexp (↑(-2 * Real.pi * t * x) * I)

theorem norm_wave (t x : ℝ) : ‖wave t x‖ = 1 := norm_exp_ofReal_mul_I _

theorem continuous_wave : Continuous fun p : ℝ × ℝ => wave p.1 p.2 := by unfold wave; fun_prop

theorem wave_add (t x y : ℝ) : wave t (x + y) = wave t x * wave t y := by
  rw [wave, wave, wave, ← Complex.exp_add]; congr 1; push_cast; ring

theorem fourier_eq (h : ℝ → ℂ) (x : ℝ) : 𝓕 h x = ∫ t, wave t x * h t := by
  rw [Real.fourierIntegral_real_eq_integral_exp_smul]; rfl

variable {a : ℕ → ℝ} {h : ℝ → ℂ} {R : ℝ}

/-- The terms of the series on a vertical line. -/
theorem term_line (a : ℕ → ℝ) (R σ t : ℝ) (n : ℕ) :
    LSeries.term (fun n => (a n : ℂ)) (1 + σ + 2 * Real.pi * R * t * I) n =
      wave t (R * Real.log n) * LSeries.term (fun n => (a n : ℂ)) (1 + σ) n := by
  rcases eq_or_ne n 0 with rfl | hn
  · simp
  have hn' : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hn
  rw [LSeries.term_of_ne_zero hn, LSeries.term_of_ne_zero hn, cpow_add _ _ hn', cpow_def_of_ne_zero hn' (_ * I),
    ← natCast_log, div_mul_eq_div_div, div_eq_mul_inv _ (cexp _), ← Complex.exp_neg, mul_comm, wave]
  congr 2; push_cast; ring

/-- **The smoothed sum**, written with the Dirichlet series on a line `Re s = 1 + σ`. -/
theorem smoothed_eq (hs : ∀ s : ℂ, 1 < s.re → LSeriesSummable (fun n => (a n : ℂ)) s) (hc : Continuous h)
    (hi : Integrable h) (R : ℝ) {σ : ℝ} (hσ : 0 < σ) (y : ℝ) :
    HasSum (fun n : ℕ => LSeries.term (fun n => (a n : ℂ)) (1 + σ) n * 𝓕 h (R * (Real.log n - y)))
      (∫ t, h t * wave t (-(R * y)) * LSeries (fun n => (a n : ℂ)) (1 + σ + 2 * Real.pi * R * t * I)) := by
  set b := LSeries.term (fun n => (a n : ℂ)) (1 + σ) with hb
  have hre : ∀ t : ℝ, 1 < (1 + σ + 2 * Real.pi * R * t * I : ℂ).re := fun t => by
    have : (1 + σ + 2 * Real.pi * R * t * I : ℂ) = ((1 + σ : ℝ) : ℂ) + ((2 * Real.pi * R * t : ℝ) : ℂ) * I := by
      push_cast; ring
    rw [this, add_re, ofReal_re, re_ofReal_mul, I_re]; linarith
  have hb1 : Summable b := by
    have := hs (1 + σ) (by rw [← ofReal_one, ← ofReal_add, ofReal_re]; linarith)
    exact this
  let F : ℕ → ℝ → ℂ := fun n t => b n * (wave t (R * (Real.log n - y)) * h t)
  have hFi : ∀ n, Integrable (F n) := fun n =>
    ((hi.norm.mono' (((continuous_wave.comp (continuous_id.prodMk continuous_const)).mul hc).aestronglyMeasurable)
      (Eventually.of_forall fun t => by rw [norm_mul]; simp [norm_wave])).const_mul (b n))
  have hFn : ∀ n, ∫ t, ‖F n t‖ = ‖b n‖ * ∫ t, ‖h t‖ := fun n => by
    rw [← integral_const_mul]
    exact integral_congr_ae (Eventually.of_forall fun t => by simp [F, norm_wave])
  have h1 := hasSum_integral_of_summable_integral_norm (F := F) hFi (by
    simp only [hFn]; exact hb1.norm.mul_right _)
  have h2 : ∀ n, ∫ t, F n t = b n * 𝓕 h (R * (Real.log n - y)) := fun n => by
    rw [fourier_eq, ← integral_const_mul]
  simp only [h2] at h1
  convert h1 using 1
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  have h3 : HasSum (fun n : ℕ => wave t (R * Real.log n) * b n)
      (LSeries (fun n => (a n : ℂ)) (1 + σ + 2 * Real.pi * R * t * I)) := by
    have := (hs _ (hre t)).hasSum
    rw [show (fun n : ℕ => wave t (R * Real.log n) * b n) = LSeries.term (fun n => (a n : ℂ))
      (1 + σ + 2 * Real.pi * R * t * I) from funext fun n => (term_line a R σ t n).symm]
    exact this
  refine (((h3.mul_left (h t * wave t (-(R * y)))).congr_fun fun n => ?_).tsum_eq).symm
  show b n * (wave t (R * (Real.log n - y)) * h t) = _
  rw [show R * (Real.log n - y) = R * Real.log n + -(R * y) by ring, wave_add]; ring

/-- The contribution of the pole. -/
theorem pole_eq (hc : Continuous h) (hi : Integrable h) (R : ℝ) {σ : ℝ} (hσ : 0 < σ) (y : ℝ) :
    ∫ t, h t * wave t (-(R * y)) * (1 / (σ + 2 * Real.pi * R * t * I)) =
      ∫ v in Ioi (0 : ℝ), Real.exp (-σ * v) * 𝓕 h (R * (v - y)) := by
  have hre : ∀ t : ℝ, (-(σ + 2 * Real.pi * R * t * I : ℂ)).re < 0 := fun t => by
    have : (σ + 2 * Real.pi * R * t * I : ℂ) = (σ : ℂ) + ((2 * Real.pi * R * t : ℝ) : ℂ) * I := by push_cast; ring
    rw [this, neg_re, add_re, ofReal_re, re_ofReal_mul, I_re]; linarith
  have h1 : ∀ t : ℝ, (1 / (σ + 2 * Real.pi * R * t * I) : ℂ) =
      ∫ v in Ioi (0 : ℝ), cexp (-(σ + 2 * Real.pi * R * t * I) * v) := fun t => by
    rw [integral_exp_mul_complex_Ioi (hre t), ofReal_zero, mul_zero, Complex.exp_zero, neg_div_neg_eq]
  let f : ℝ → ℝ → ℂ := fun t v => (h t * wave t (R * (v - y))) * (Real.exp (-σ * v) : ℂ)
  have hf : ∀ t v : ℝ, h t * wave t (-(R * y)) * cexp (-(σ + 2 * Real.pi * R * t * I) * v) = f t v := fun t v => by
    simp only [f]
    rw [show R * (v - y) = R * v + -(R * y) by ring, wave_add, ofReal_exp]
    have : cexp (-(σ + 2 * Real.pi * R * t * I) * v) = wave t (R * v) * cexp ((-σ * v : ℝ) : ℂ) := by
      rw [wave, ← Complex.exp_add]; congr 1; push_cast; ring
    rw [this]; ring
  have he : IntegrableOn (fun v => Real.exp (-σ * v)) (Ioi 0) := by
    simpa using integrableOn_exp_mul_Ioi (a := -σ) (by linarith) 0
  have hint : Integrable (Function.uncurry f) (volume.prod (volume.restrict (Ioi 0))) := by
    refine (hi.norm.mul_prod he).mono' ?_ (Eventually.of_forall fun p => ?_)
    · have c1 : Continuous fun p : ℝ × ℝ => h p.1 := hc.comp continuous_fst
      have c2 : Continuous fun p : ℝ × ℝ => (p.1, R * (p.2 - y)) := by fun_prop
      have c3 : Continuous fun p : ℝ × ℝ => (Real.exp (-σ * p.2) : ℂ) := by fun_prop
      exact ((c1.mul (continuous_wave.comp c2)).mul c3).aestronglyMeasurable
    · show ‖(h p.1 * wave p.1 (R * (p.2 - y))) * (Real.exp (-σ * p.2) : ℂ)‖ ≤ ‖h p.1‖ * Real.exp (-σ * p.2)
      rw [norm_mul, norm_mul, norm_wave, mul_one, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
  calc _ = ∫ t, ∫ v in Ioi (0 : ℝ), f t v := by
        refine integral_congr_ae (Eventually.of_forall fun t => ?_)
        show h t * wave t (-(R * y)) * _ = ∫ v in Ioi (0 : ℝ), f t v
        rw [h1, ← integral_const_mul]
        exact integral_congr_ae (Eventually.of_forall fun v => hf t v)
    _ = ∫ v in Ioi (0 : ℝ), ∫ t, f t v := integral_integral_swap hint
    _ = _ := by
        refine integral_congr_ae (Eventually.of_forall fun v => ?_)
        show ∫ t, f t v = (Real.exp (-σ * v) : ℂ) * 𝓕 h (R * (v - y))
        rw [fourier_eq, ← integral_const_mul]
        exact integral_congr_ae (Eventually.of_forall fun t => by simp only [f]; ring)

/-- The sum of `a n / n` over the window `|log n - y| < δ`. -/
noncomputable def windowSum (a : ℕ → ℝ) (δ y : ℝ) : ℝ :=
  ∑ n ∈ (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter (fun n : ℕ => |Real.log n - y| < δ), a n / n

theorem mem_window {δ y : ℝ} {n : ℕ} (hn : n ≠ 0) :
    n ∈ (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter (fun n : ℕ => |Real.log n - y| < δ) ↔
      |Real.log n - y| < δ := by
  rw [Finset.mem_filter, and_iff_right_iff_imp, Finset.mem_range, Nat.lt_succ_iff]
  intro h
  refine Nat.le_floor ?_
  rw [← Real.exp_log (Nat.cast_pos.2 (Nat.pos_of_ne_zero hn) : (0 : ℝ) < n)]
  exact Real.exp_le_exp.2 (by have := (abs_lt.1 h).2; linarith)

/-- The smoothed sum is at most a multiple of the sum over the window. -/
theorem smoothed_le (ha : ∀ n, 0 ≤ a n) {D K δ : ℝ} (hK : 0 < K) (hδ : 0 < δ) (hD : 0 < D)
    (h1 : ∀ u, (𝓕 h u).re ≤ K) (h2 : ∀ u, D ≤ |u| → (𝓕 h u).re ≤ 0) {σ y : ℝ} (hσ : 0 < σ) {S : ℂ}
    (hS : HasSum (fun n : ℕ => LSeries.term (fun n => (a n : ℂ)) (1 + σ) n * 𝓕 h (D / δ * (Real.log n - y))) S) :
    S.re ≤ K * windowSum a δ y := by
  have h3 := hasSum_re hS
  set W := (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter (fun n : ℕ => |Real.log n - y| < δ) with hW
  have h4 : HasSum (fun n : ℕ => if n ∈ W then K * (a n / n) else 0) (K * windowSum a δ y) := by
    rw [windowSum, Finset.mul_sum]
    have h5 : HasSum (fun n : ℕ => if n ∈ W then K * (a n / n) else 0)
        (∑ n ∈ W, if n ∈ W then K * (a n / n) else 0) := hasSum_sum_of_ne_finset_zero fun n hn => if_neg hn
    rwa [Finset.sum_congr rfl fun n hn => if_pos hn] at h5
  refine hasSum_le (fun n => ?_) h3 h4
  rcases eq_or_ne n 0 with rfl | hn
  · simp
  have hn0 : (0 : ℝ) < n := Nat.cast_pos.2 (Nat.pos_of_ne_zero hn)
  have h5 : LSeries.term (fun n => (a n : ℂ)) (1 + σ) n = ((a n / (n : ℝ) ^ (1 + σ) : ℝ) : ℂ) := by
    rw [LSeries.term_of_ne_zero hn, ofReal_div, ofReal_cpow hn0.le]; push_cast; rfl
  rw [h5, re_ofReal_mul]
  have h6 : 0 ≤ a n / (n : ℝ) ^ (1 + σ) := div_nonneg (ha n) (Real.rpow_nonneg hn0.le _)
  by_cases hw : |Real.log n - y| < δ
  · rw [if_pos ((mem_window hn).2 hw)]
    have h7 : a n / (n : ℝ) ^ (1 + σ) ≤ a n / n := by
      refine div_le_div_of_nonneg_left (ha n) hn0 ?_
      calc (n : ℝ) = (n : ℝ) ^ (1 : ℝ) := (Real.rpow_one _).symm
        _ ≤ _ := Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast Nat.pos_of_ne_zero hn) (by linarith)
    calc _ ≤ a n / (n : ℝ) ^ (1 + σ) * K := mul_le_mul_of_nonneg_left (h1 _) h6
      _ ≤ a n / n * K := mul_le_mul_of_nonneg_right h7 hK.le
      _ = _ := mul_comm _ _
  · rw [if_neg fun h => hw ((mem_window hn).1 h)]
    refine mul_nonpos_of_nonneg_of_nonpos h6 (h2 _ ?_)
    rw [abs_mul, abs_of_pos (div_pos hD hδ), div_mul_eq_mul_div, le_div_iff₀ hδ]
    exact mul_le_mul_of_nonneg_left (not_lt.1 hw) hD.le

/-- The vertical line `Re s = 1 + σ`. -/
noncomputable def vline (R σ t : ℝ) : ℂ := 1 + σ + 2 * Real.pi * R * t * I

theorem vline_re (R σ t : ℝ) : (vline R σ t).re = 1 + σ := by
  have : vline R σ t = ((1 + σ : ℝ) : ℂ) + ((2 * Real.pi * R * t : ℝ) : ℂ) * I := by
    rw [vline]; push_cast; ring
  rw [this, add_re, ofReal_re, re_ofReal_mul, I_re]; ring

theorem continuous_vline (R : ℝ) : Continuous fun p : ℝ × ℝ => vline R p.1 p.2 := by unfold vline; fun_prop

theorem continuous_wave_left (x : ℝ) : Continuous fun t => wave t x :=
  continuous_wave.comp (f := fun t => (t, x)) (by fun_prop)

variable {G : ℂ → ℂ} (hG : ContinuousOn G {s | 1 ≤ s.re})
include hG

theorem continuous_on_vline {σ : ℝ} (hσ : 0 ≤ σ) : Continuous fun t => G (vline R σ t) :=
  hG.comp_continuous ((continuous_vline R).comp (continuous_const.prodMk continuous_id)) fun t => by
    show 1 ≤ (vline R σ t).re
    rw [vline_re]; linarith

/-- The regular part in the limit `σ → 0`. -/
theorem tendsto_regular (hc : Continuous h) (hsupp : HasCompactSupport h) (x : ℝ) :
    Tendsto (fun σ : ℝ => ∫ t, h t * wave t x * G (vline R σ t)) (𝓝[>] 0)
      (𝓝 (∫ t, h t * wave t x * G (vline R 0 t))) := by
  have hi : Integrable h := hc.integrable_of_hasCompactSupport hsupp
  obtain ⟨M, hM⟩ : ∃ M, ∀ σ ∈ Icc (0 : ℝ) 1, ∀ t ∈ tsupport h, ‖G (vline R σ t)‖ ≤ M := by
    have hcomp : IsCompact (Icc (0 : ℝ) 1 ×ˢ tsupport h) := isCompact_Icc.prod hsupp
    obtain ⟨M, hM⟩ := hcomp.exists_bound_of_continuousOn (f := fun p : ℝ × ℝ => G (vline R p.1 p.2))
      (hG.comp (continuous_vline R).continuousOn fun p hp => by
        show 1 ≤ (vline R p.1 p.2).re
        rw [vline_re]; linarith [hp.1.1])
    exact ⟨M, fun σ hσ t ht => hM (σ, t) ⟨hσ, ht⟩⟩
  refine tendsto_integral_filter_of_dominated_convergence (fun t => ‖h t‖ * M) ?_ ?_ (hi.norm.mul_const M) ?_
  · filter_upwards [self_mem_nhdsWithin] with σ hσ
    exact ((hc.mul (continuous_wave_left x)).mul (continuous_on_vline hG (le_of_lt hσ))).aestronglyMeasurable
  · filter_upwards [Ioo_mem_nhdsGT (zero_lt_one (α := ℝ))] with σ hσ
    refine Eventually.of_forall fun t => ?_
    rw [norm_mul, norm_mul, norm_wave, mul_one]
    by_cases ht : t ∈ tsupport h
    · exact mul_le_mul_of_nonneg_left (hM σ ⟨hσ.1.le, hσ.2.le⟩ t ht) (norm_nonneg _)
    · rw [image_eq_zero_of_notMem_tsupport ht, norm_zero, zero_mul, zero_mul]
  · refine Eventually.of_forall fun t => Tendsto.const_mul _ ?_
    have h1 : ContinuousWithinAt (fun σ => G (vline R σ t)) (Ici 0) 0 :=
      (hG.comp ((continuous_vline R).comp (f := fun σ => (σ, t)) (by fun_prop)).continuousOn fun σ hσ => by
        show 1 ≤ (vline R σ t).re
        rw [vline_re]; linarith [mem_Ici.1 hσ]) 0 (mem_Ici.2 le_rfl)
    exact h1.mono_left (nhdsWithin_mono _ Ioi_subset_Ici_self)

omit hG in
/-- The regular part vanishes in the limit `y → ∞`, by the lemma of Riemann and Lebesgue. -/
theorem tendsto_regular_atTop (hR : 0 < R) :
    Tendsto (fun y => ∫ t, h t * wave t (-(R * y)) * G (vline R 0 t)) atTop (𝓝 0) := by
  have h1 := (Real.zero_at_infty_fourierIntegral fun t => h t * G (vline R 0 t)).comp
    ((tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop hR)).mono_right atBot_le_cocompact)
  refine h1.congr fun y => ?_
  show 𝓕 (fun t => h t * G (vline R 0 t)) (-(R * y)) = _
  rw [fourier_eq]
  exact integral_congr_ae (Eventually.of_forall fun t => by ring)

omit hG

/-- The part of the pole in the limit `σ → 0`. -/
theorem tendsto_pole {g : ℝ → ℂ} (hg : Integrable g) :
    Tendsto (fun σ : ℝ => ∫ v in Ioi (0 : ℝ), (Real.exp (-σ * v) : ℂ) * g v) (𝓝[>] 0)
      (𝓝 (∫ v in Ioi (0 : ℝ), g v)) := by
  refine tendsto_integral_filter_of_dominated_convergence (fun v => ‖g v‖) ?_ ?_ hg.norm.integrableOn ?_
  · exact Eventually.of_forall fun σ => (Continuous.aestronglyMeasurable (by fun_prop)).mul
      hg.aestronglyMeasurable.restrict
  · filter_upwards [self_mem_nhdsWithin] with σ hσ
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
    rw [norm_mul, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
    refine mul_le_of_le_one_left (norm_nonneg _) (Real.exp_le_one_iff.2 ?_)
    have := mul_pos (mem_Ioi.1 hσ) (mem_Ioi.1 hv)
    linarith
  · refine Eventually.of_forall fun v => ?_
    have : Continuous fun σ : ℝ => (Real.exp (-σ * v) : ℂ) * g v := by fun_prop
    have h1 := (this.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))
    simpa using h1

/-- The part of the pole in the limit `y → ∞`, by Fourier inversion. -/
theorem tendsto_pole_atTop (hc : Continuous h) (hi : Integrable h) (hFi : Integrable (𝓕 h)) (hR : 0 < R) :
    Tendsto (fun y => ∫ v in Ioi (0 : ℝ), 𝓕 h (R * (v - y))) atTop (𝓝 ((R⁻¹ : ℝ) * h 0)) := by
  have hFs : Integrable fun v => 𝓕 h (R * v) := hFi.comp_mul_left' hR.ne'
  have e : ∫ v, 𝓕 h (R * v) = (R⁻¹ : ℝ) * h 0 := by
    rw [Measure.integral_comp_mul_left (fun v => 𝓕 h v), abs_of_pos (inv_pos.2 hR), real_smul]
    congr 1
    have h2 := congrFun (hc.fourier_inversion hi hFi) 0
    rw [← h2, Real.fourierIntegralInv_eq]
    simp
  have h3 := (aecover_Ioi (μ := volume) tendsto_neg_atTop_atBot).integral_tendsto_of_countably_generated hFs
  rw [e] at h3
  refine h3.congr fun y => ?_
  have h4 := (measurePreserving_sub_right volume y).setIntegral_preimage_emb
    (MeasurableEquiv.subRight y).measurableEmbedding (fun v => 𝓕 h (R * v)) (Ioi (-y))
  rw [← h4]
  congr 2
  ext v; simp

/-- The smoothed sum as the sum of the regular part and the part of the pole. -/
theorem split_line (hc : Continuous h) (hsupp : HasCompactSupport h) (hG : ContinuousOn G {s | 1 ≤ s.re}) {A : ℝ}
    (hGe : ∀ s : ℂ, 1 < s.re → G s = LSeries (fun n => (a n : ℂ)) s - A / (s - 1)) {σ : ℝ} (hσ : 0 < σ) (x : ℝ) :
    ∫ t, h t * wave t x * LSeries (fun n => (a n : ℂ)) (vline R σ t) =
      (∫ t, h t * wave t x * G (vline R σ t)) +
        A * ∫ t, h t * wave t x * (1 / (σ + 2 * Real.pi * R * t * I)) := by
  have hv : ∀ t, vline R σ t = 1 + (σ + 2 * Real.pi * R * t * I) := fun t => by rw [vline]; ring
  have hne : ∀ t : ℝ, (σ + 2 * Real.pi * R * t * I : ℂ) ≠ 0 := fun t h1 => by
    have h2 := vline_re R σ t
    rw [hv, h1, add_zero, one_re] at h2
    linarith
  have hw := hc.mul (continuous_wave_left x)
  have i1 : Integrable fun t => h t * wave t x * G (vline R σ t) :=
    (hw.mul (continuous_on_vline hG hσ.le)).integrable_of_hasCompactSupport (hsupp.mul_right.mul_right)
  have c2 : Continuous fun t : ℝ => (1 / (σ + 2 * Real.pi * R * t * I) : ℂ) :=
    Continuous.div continuous_const (by fun_prop) hne
  have i2 : Integrable fun t => h t * wave t x * (1 / (σ + 2 * Real.pi * R * t * I)) :=
    (hw.mul c2).integrable_of_hasCompactSupport (hsupp.mul_right.mul_right)
  rw [← integral_const_mul, ← integral_add i1 (i2.const_mul _)]
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  show _ = h t * wave t x * G (vline R σ t) + A * (h t * wave t x * (1 / (σ + 2 * Real.pi * R * t * I)))
  rw [hGe _ (by rw [vline_re]; linarith), show vline R σ t - 1 = σ + 2 * Real.pi * R * t * I by rw [hv]; ring]
  ring

/-- **A Tauberian lower bound in short windows.** Let `a n ≥ 0`, and let `Σ a n n^{-s}` converge for `Re s > 1` and be
the sum of `A / (s - 1)`, `A > 0`, and a function that is continuous on `Re s ≥ 1`. Then the sums of `a n / n` over
`|log n - y| < δ` are at least a positive constant for all large `y`. -/
theorem exists_window_lower_bound (ha : ∀ n, 0 ≤ a n)
    (hs : ∀ s : ℂ, 1 < s.re → LSeriesSummable (fun n => (a n : ℂ)) s) {A : ℝ} (hA : 0 < A) {G : ℂ → ℂ}
    (hG : ContinuousOn G {s | 1 ≤ s.re})
    (hGe : ∀ s : ℂ, 1 < s.re → G s = LSeries (fun n => (a n : ℂ)) s - A / (s - 1)) {δ : ℝ} (hδ : 0 < δ) :
    ∃ c, 0 < c ∧ ∀ᶠ y in atTop, c ≤ windowSum a δ y := by
  obtain ⟨h, D, K, hD, hK, hc, hsupp, h0, hFi, hK1, hD1⟩ := exists_minorant
  have hi : Integrable h := hc.integrable_of_hasCompactSupport hsupp
  obtain ⟨R, hR⟩ : ∃ R, R = D / δ := ⟨_, rfl⟩
  have hR0 : 0 < R := hR ▸ div_pos hD hδ
  have key : ∀ y, ((∫ t, h t * wave t (-(R * y)) * G (vline R 0 t)) +
      A * ∫ v in Ioi (0 : ℝ), 𝓕 h (R * (v - y))).re ≤ K * windowSum a δ y := fun y => by
    have hFs : Integrable fun v => 𝓕 h (R * (v - y)) := (hFi.comp_mul_left' hR0.ne').comp_sub_right y
    have l3 := (continuous_re.tendsto _).comp
      ((tendsto_regular (R := R) hG hc hsupp (-(R * y))).add ((tendsto_pole hFs).const_mul (A : ℂ)))
    refine le_of_tendsto l3 ?_
    filter_upwards [self_mem_nhdsWithin] with σ hσ
    have hσ : 0 < σ := hσ
    have e1 := smoothed_eq hs hc hi R hσ y
    rw [hR] at e1
    have e2 := smoothed_le ha hK hδ hD hK1 hD1 hσ e1
    rw [← hR] at e2
    refine le_of_eq_of_le (congrArg re ?_) e2
    have e3 := split_line (R := R) hc hsupp hG hGe hσ (-(R * y))
    rw [pole_eq hc hi R hσ y] at e3
    exact e3.symm
  have lim := (continuous_re.tendsto _).comp ((tendsto_regular_atTop (h := h) (G := G) hR0).add
    ((tendsto_pole_atTop hc hi hFi hR0).const_mul (A : ℂ)))
  rw [zero_add, re_ofReal_mul, re_ofReal_mul] at lim
  have hpos : 0 < A * (R⁻¹ * (h 0).re) := by positivity
  refine ⟨A * (R⁻¹ * (h 0).re) / 2 / K, by positivity, ?_⟩
  filter_upwards [lim.eventually_const_le (half_lt_self hpos)] with y hy
  rw [div_le_iff₀ hK, mul_comm _ K]
  exact hy.trans (key y)

end Tauberian
