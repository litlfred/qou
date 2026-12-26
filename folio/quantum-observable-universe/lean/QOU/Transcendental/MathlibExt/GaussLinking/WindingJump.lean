import QOU.Transcendental.MathlibExt.GaussLinking.ExpIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# The jump of the argument when a curve crosses the origin

A family of curves `t ↦ c s t` in `ℂ` with
`c s t = α (t - t₀) + β (s - s₀) + o(|t - t₀| + |s - s₀|)` and `Im (β / α) ≠ 0` passes over the
origin at `s = s₀`. On a short interval `[t₀ - δ, t₀ + δ]` the variation of the argument tends to a
limit from each side of `s₀`, and the two limits differ by `-2π · sign (Im (β / α))`
(`winding_jump`).

Archimedean step: T2 jump of the argument at a transversal zero
-/

open MeasureTheory Filter Topology Set Real

namespace MathlibExt.GaussLinking

/-- The integral of a logarithmic derivative, as a difference of logarithms, when a rotated copy of
the curve stays in the slit plane. -/
lemma integral_logDeriv_of_slit {u v : ℝ} {c c' : ℝ → ℂ} {C : Set ℝ} (hC : C.Countable) (huv : u ≤ v)
    (k : ℂ) (hc : ContinuousOn c (Icc u v)) (hs : ∀ t ∈ Icc u v, k * c t ∈ Complex.slitPlane)
    (hd : ∀ t ∈ Ioo u v \ C, HasDerivAt c (c' t) t)
    (hf : IntegrableOn (fun t => c' t / c t) (Ioc u v)) :
    ∫ t in Ioc u v, c' t / c t = Complex.log (k * c v) - Complex.log (k * c u) := by
  have hft := integral_eq_of_hasDerivAt_off_countable_of_le (fun t => Complex.log (k * c t))
    (fun t => c' t / c t) huv hC ((continuousOn_const.mul hc).clog hs) (fun t ht => ?_)
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le huv).2 hf)
  · rwa [intervalIntegral.integral_of_le huv] at hft
  · have h1 := hs t (Ioo_subset_Icc_self ht.1)
    refine (((hd t ht).const_mul k).clog_real h1).congr_deriv ?_
    have h2 := Complex.slitPlane_ne_zero h1
    have hk : k ≠ 0 := left_ne_zero_of_mul h2
    have hc0 : c t ≠ 0 := right_ne_zero_of_mul h2
    field_simp

lemma mem_slit_of {z : ℂ} (h : z.im = 0 → 0 < z.re) : z ∈ Complex.slitPlane := by
  by_cases h0 : z.im = 0
  · exact Or.inl (h h0)
  · exact Or.inr h0

/-- The sector estimate for a transversal zero. -/
lemma sector {κ : ℂ} (hκ : κ.im ≠ 0) : ∃ e > 0, ∀ (x y : ℝ) (w : ℂ),
    ‖w - (x + κ * y)‖ ≤ e * (|x| + |y|) →
      (0 < y * κ.im → -Complex.I * w ∈ Complex.slitPlane) ∧
      (y * κ.im < 0 → Complex.I * w ∈ Complex.slitPlane) ∧
      (y = 0 → (0 < x → 0 < w.re) ∧ (x < 0 → w.re < 0)) := by
  have hi : 0 < |κ.im| := abs_pos.2 hκ
  set R := ‖κ‖ with hR
  have hR0 : 0 ≤ R := norm_nonneg κ
  refine ⟨min (1 / 2) (|κ.im| / (4 * R + 5)), by positivity, fun x y w hw => ?_⟩
  set e := min (1 / 2) (|κ.im| / (4 * R + 5)) with he
  have he0 : 0 < e := by positivity
  have he1 : e ≤ 1 / 2 := min_le_left _ _
  have he2 : e * (4 * R + 5) ≤ |κ.im| := by
    have := min_le_right (1 / 2) (|κ.im| / (4 * R + 5))
    rw [← he, le_div_iff₀ (by positivity)] at this
    exact this
  have hre : |w.re - (x + κ.re * y)| ≤ e * (|x| + |y|) := by
    have := (Complex.abs_re_le_norm _).trans hw
    simpa using this
  have him : |w.im - κ.im * y| ≤ e * (|x| + |y|) := by
    have := (Complex.abs_im_le_norm _).trans hw
    simpa using this
  have hκre : |κ.re * y| ≤ R * |y| := by
    rw [abs_mul]; exact mul_le_mul_of_nonneg_right (Complex.abs_re_le_norm κ) (abs_nonneg y)
  -- if the real part vanishes, the imaginary part has the sign of `y Im κ`
  have key : y ≠ 0 → w.re = 0 → 0 < w.im * (y * κ.im) := fun hy h0 => by
    have hy' : 0 < |y| := abs_pos.2 hy
    rw [h0, zero_sub, abs_neg] at hre
    have hx : |x| ≤ (2 * R + 1) * |y| := by
      have h1 : |x| ≤ |x + κ.re * y| + |κ.re * y| := by
        have := abs_sub (x + κ.re * y) (κ.re * y)
        rwa [add_sub_cancel_right] at this
      nlinarith [abs_nonneg x]
    have h2 : e * (|x| + |y|) < |κ.im| * |y| := by
      have : e * (|x| + |y|) ≤ e * (2 * R + 2) * |y| := by nlinarith
      have h3 : e * (2 * R + 2) < |κ.im| := by nlinarith
      nlinarith
    have h4 := him.trans_lt h2
    rw [← abs_mul] at h4
    have h5 : 0 < |κ.im * y| := by rw [abs_mul]; positivity
    have h6 : w.im * (y * κ.im) = (κ.im * y) ^ 2 + (w.im - κ.im * y) * (κ.im * y) := by ring
    have h7 := neg_abs_le ((w.im - κ.im * y) * (κ.im * y))
    rw [abs_mul] at h7
    rw [h6, ← sq_abs (κ.im * y)]
    nlinarith
  refine ⟨fun hy => mem_slit_of fun h0 => ?_, fun hy => mem_slit_of fun h0 => ?_,
    fun hy => ⟨fun hx => ?_, fun hx => ?_⟩⟩
  · have h1 : w.re = 0 := by simpa using h0
    have h2 := key (left_ne_zero_of_mul hy.ne') h1
    have h3 := pos_of_mul_pos_left h2 hy.le
    simpa using h3
  · have h1 : w.re = 0 := by simpa using h0
    have h2 := key (left_ne_zero_of_mul hy.ne) h1
    have h3 : w.im < 0 := by nlinarith
    simpa using h3
  · rw [hy, abs_zero, add_zero, mul_zero, add_zero, abs_of_pos hx] at hre
    nlinarith [(abs_le.1 hre).1]
  · rw [hy, abs_zero, add_zero, mul_zero, add_zero, abs_of_neg hx] at hre
    nlinarith [(abs_le.1 hre).2]

/-- **The jump of the argument at a transversal zero.** -/
theorem winding_jump {c c' : ℝ → ℝ → ℂ} {s₀ t₀ : ℝ} {α β : ℂ} (hα : α ≠ 0) (hκ : (β / α).im ≠ 0)
    (hlin : ∀ e > 0, ∃ ρ > 0, ∀ s t, |s - s₀| < ρ → |t - t₀| < ρ →
      ‖c s t - (α * ((t - t₀ : ℝ) : ℂ) + β * ((s - s₀ : ℝ) : ℂ))‖ ≤ e * (|t - t₀| + |s - s₀|))
    {C : Set ℝ} (hC : C.Countable) :
    ∃ ρ > 0, (∀ s t, |s - s₀| < ρ → |t - t₀| < ρ → s ≠ s₀ → c s t ≠ 0) ∧
    ∀ δ, 0 < δ → δ < ρ →
      (∀ᶠ s in 𝓝 s₀, ContinuousOn (c s) (Icc (t₀ - δ) (t₀ + δ))) →
      (∀ᶠ s in 𝓝 s₀, ∀ t ∈ Ioo (t₀ - δ) (t₀ + δ) \ C, HasDerivAt (c s) (c' s t) t) →
      (∀ᶠ s in 𝓝[≠] s₀, IntegrableOn (fun t => c' s t / c s t) (Ioc (t₀ - δ) (t₀ + δ))) →
      ContinuousAt (fun s => c s (t₀ - δ)) s₀ → ContinuousAt (fun s => c s (t₀ + δ)) s₀ →
      ∃ R L : ℝ,
        Tendsto (fun s => (∫ t in Ioc (t₀ - δ) (t₀ + δ), c' s t / c s t).im) (𝓝[>] s₀) (𝓝 R) ∧
        Tendsto (fun s => (∫ t in Ioc (t₀ - δ) (t₀ + δ), c' s t / c s t).im) (𝓝[<] s₀) (𝓝 L) ∧
        R - L = -(2 * π * SignType.sign (β / α).im) := by
  set κ := β / α with hκd
  obtain ⟨e, he, hsec⟩ := sector hκ
  obtain ⟨ρ, hρ, hl⟩ := hlin (e * ‖α‖) (mul_pos he (norm_pos_iff.2 hα))
  have hw : ∀ s t, |s - s₀| < ρ → |t - t₀| < ρ →
      ‖c s t / α - (((t - t₀ : ℝ) : ℂ) + κ * ((s - s₀ : ℝ) : ℂ))‖ ≤ e * (|t - t₀| + |s - s₀|) :=
    fun s t hs ht => by
    have h1 := hl s t hs ht
    have h2 : c s t / α - (((t - t₀ : ℝ) : ℂ) + κ * ((s - s₀ : ℝ) : ℂ)) =
        (c s t - (α * ((t - t₀ : ℝ) : ℂ) + β * ((s - s₀ : ℝ) : ℂ))) / α := by
      rw [hκd]; field_simp
    rw [h2, norm_div, div_le_iff₀ (norm_pos_iff.2 hα)]
    linarith
  refine ⟨ρ, hρ, fun s t hs ht hne h0 => ?_, fun δ hδ hδρ h1 h2 h3 h4 h5 => ?_⟩
  · obtain ⟨a1, a2, _⟩ := hsec _ _ _ (hw s t hs ht)
    rw [h0, zero_div, mul_zero] at a1 a2
    rcases lt_trichotomy ((s - s₀) * κ.im) 0 with h | h | h
    · exact Complex.slitPlane_ne_zero (a2 h) rfl
    · exact (mul_ne_zero (sub_ne_zero.2 hne) hκ) h
    · exact Complex.slitPlane_ne_zero (a1 h) rfl
  -- the two one-sided limits, for the two rotations
  let D : ℂ → ℝ := fun k => Complex.arg (k * (c s₀ (t₀ + δ) / α)) -
    Complex.arg (k * (c s₀ (t₀ - δ) / α))
  have hδ' : ∀ t ∈ Icc (t₀ - δ) (t₀ + δ), |t - t₀| < ρ := fun t ht =>
    (abs_le.2 ⟨by linarith [ht.1], by linarith [ht.2]⟩).trans_lt hδρ
  have hw0 := fun t ht => (hsec _ _ _ (hw s₀ t (by rw [sub_self, abs_zero]; exact hρ) ht)).2.2
    (sub_self s₀)
  have hP : 0 < (c s₀ (t₀ + δ) / α).re :=
    (hw0 (t₀ + δ) (hδ' _ ⟨by linarith, le_rfl⟩)).1 (by linarith)
  have hQ : (c s₀ (t₀ - δ) / α).re < 0 :=
    (hw0 (t₀ - δ) (hδ' _ ⟨le_rfl, by linarith⟩)).2 (by linarith)
  have hlim : ∀ k : ℂ, k.re = 0 → k.im ≠ 0 → ∀ F : Filter ℝ, F ≤ 𝓝[≠] s₀ →
      (∀ᶠ s in F, ∀ t ∈ Icc (t₀ - δ) (t₀ + δ), k * (c s t / α) ∈ Complex.slitPlane) →
      Tendsto (fun s => (∫ t in Ioc (t₀ - δ) (t₀ + δ), c' s t / c s t).im) F (𝓝 (D k)) := by
    intro k hk0 hk1 F hF hs
    have hF' : F ≤ 𝓝 s₀ := hF.trans nhdsWithin_le_nhds
    have hsl : ∀ t, (c s₀ t / α).re ≠ 0 → k * (c s₀ t / α) ∈ Complex.slitPlane := fun t ht => by
      refine Or.inr ?_
      rw [Complex.mul_im, hk0, zero_mul, zero_add]
      exact mul_ne_zero hk1 ht
    have hT : Tendsto (fun s => Complex.arg (k * (c s (t₀ + δ) / α)) -
        Complex.arg (k * (c s (t₀ - δ) / α))) F (𝓝 (D k)) := by
      refine Tendsto.sub ?_ ?_
      · exact ((Complex.continuousAt_arg (hsl _ hP.ne')).tendsto.comp
          (show Tendsto _ _ _ from (h5.div_const α).const_mul k)).mono_left hF'
      · exact ((Complex.continuousAt_arg (hsl _ hQ.ne)).tendsto.comp
          (show Tendsto _ _ _ from (h4.div_const α).const_mul k)).mono_left hF'
    refine hT.congr' ?_
    filter_upwards [hs, hF' h1, hF' h2, hF h3] with s e1 e2 e3 e4
    have h6 := integral_logDeriv_of_slit hC (by linarith) (k / α) e2
      (fun t ht => by rw [div_mul_eq_mul_div, mul_div_assoc]; exact e1 t ht) e3 e4
    rw [h6, Complex.sub_im, Complex.log_im, Complex.log_im, div_mul_eq_mul_div, mul_div_assoc,
      div_mul_eq_mul_div, mul_div_assoc]
  have hball : ∀ᶠ s in 𝓝 s₀, |s - s₀| < ρ := Metric.ball_mem_nhds s₀ hρ
  have hD : D (-Complex.I) - D Complex.I = -(2 * π) := by
    have e1 : ∀ z : ℂ, 0 < z.re →
        Complex.arg (-Complex.I * z) - Complex.arg (Complex.I * z) = -π := fun z hz => by
      rw [neg_mul, Complex.arg_neg_eq_arg_sub_pi_of_im_pos (by simpa using hz)]; ring
    have e2 : ∀ z : ℂ, z.re < 0 →
        Complex.arg (-Complex.I * z) - Complex.arg (Complex.I * z) = π := fun z hz => by
      rw [neg_mul, Complex.arg_neg_eq_arg_add_pi_of_im_neg (by simpa using hz)]; ring
    change (_ - _) - (_ - _) = _
    linarith [e1 _ hP, e2 _ hQ]
  have side1 : ∀ F : Filter ℝ, F ≤ 𝓝[≠] s₀ → (∀ᶠ s in F, 0 < (s - s₀) * κ.im) →
      Tendsto (fun s => (∫ t in Ioc (t₀ - δ) (t₀ + δ), c' s t / c s t).im) F
        (𝓝 (D (-Complex.I))) := fun F hF hs => by
    refine hlim _ (by simp) (by simp) F hF ?_
    filter_upwards [hs, hF.trans nhdsWithin_le_nhds hball] with s e1 e2 t ht
    exact (hsec _ _ _ (hw s t e2 (hδ' t ht))).1 e1
  have side2 : ∀ F : Filter ℝ, F ≤ 𝓝[≠] s₀ → (∀ᶠ s in F, (s - s₀) * κ.im < 0) →
      Tendsto (fun s => (∫ t in Ioc (t₀ - δ) (t₀ + δ), c' s t / c s t).im) F
        (𝓝 (D Complex.I)) := fun F hF hs => by
    refine hlim _ (by simp) (by simp) F hF ?_
    filter_upwards [hs, hF.trans nhdsWithin_le_nhds hball] with s e1 e2 t ht
    exact (hsec _ _ _ (hw s t e2 (hδ' t ht))).2.1 e1
  have hgt : 𝓝[>] s₀ ≤ 𝓝[≠] s₀ := nhdsWithin_mono _ fun s (hs : s₀ < s) => hs.ne'
  have hlt : 𝓝[<] s₀ ≤ 𝓝[≠] s₀ := nhdsWithin_mono _ fun s (hs : s < s₀) => hs.ne
  rcases lt_or_gt_of_ne hκ with h | h
  · refine ⟨D Complex.I, D (-Complex.I), side2 _ hgt ?_, side1 _ hlt ?_, ?_⟩
    · filter_upwards [self_mem_nhdsWithin] with s hs
      exact mul_neg_of_pos_of_neg (sub_pos.2 hs) h
    · filter_upwards [self_mem_nhdsWithin] with s hs
      exact mul_pos_of_neg_of_neg (sub_neg.2 hs) h
    · rw [sign_neg h, SignType.coe_neg_one]; linarith
  · refine ⟨D (-Complex.I), D Complex.I, side1 _ hgt ?_, side2 _ hlt ?_, ?_⟩
    · filter_upwards [self_mem_nhdsWithin] with s hs
      exact mul_pos (sub_pos.2 hs) h
    · filter_upwards [self_mem_nhdsWithin] with s hs
      exact mul_neg_of_neg_of_pos (sub_neg.2 hs) h
    · rw [sign_pos h, SignType.coe_one]; linarith

/-- A function on `[0, a]` that is locally constant off a finite set, with prescribed jumps there,
changes by the sum of the jumps. -/
theorem sum_of_jumps {a : ℝ} (ha : 0 < a) {P : ℝ → ℝ} {S : Finset ℝ} {J : ℝ → ℝ}
    (hS : ∀ s ∈ S, s ∈ Ioo 0 a)
    (h0 : ∀ s ∈ Icc 0 a, s ∉ S → ∀ᶠ t in 𝓝[Icc 0 a] s, P t = P s)
    (hJ : ∀ s ∈ S, ∃ k : ℝ, (∀ᶠ t in 𝓝[<] s, P t = k) ∧ ∀ᶠ t in 𝓝[>] s, P t = k + J s) :
    P a = P 0 + ∑ s ∈ S, J s := by
  let T : ℝ → ℝ := fun t => ∑ u ∈ S, if u < t then J u else 0
  -- near `s` the step function `T` jumps only at `s`
  have hT : ∀ s, ∃ m : ℝ, ∀ᶠ t in 𝓝 s, t ≠ s → T t = m + if s ∈ S ∧ s < t then J s else 0 := by
    intro s
    refine ⟨∑ u ∈ S.erase s, if u < s then J u else 0, ?_⟩
    have h1 : ∀ᶠ t in 𝓝 s, ∀ u ∈ S.erase s, (u < t ↔ u < s) := by
      refine (Finset.eventually_all _).2 fun u hu => ?_
      rcases lt_or_gt_of_ne (Finset.ne_of_mem_erase hu) with h | h
      · filter_upwards [lt_mem_nhds h] with t ht using ⟨fun _ => h, fun _ => ht⟩
      · filter_upwards [gt_mem_nhds h] with t ht using
          ⟨fun h' => absurd h' ht.not_gt, fun h' => absurd h' h.not_gt⟩
    filter_upwards [h1] with t ht hts
    have h2 : ∑ u ∈ S.erase s, (if u < t then J u else 0) =
        ∑ u ∈ S.erase s, if u < s then J u else 0 :=
      Finset.sum_congr rfl fun u hu => by simp only [ht u hu]
    by_cases hs : s ∈ S
    · change ∑ u ∈ S, _ = _
      rw [← Finset.sum_erase_add _ _ hs, h2]
      simp only [hs, true_and]
    · rw [if_neg fun h => hs h.1, add_zero, ← h2, Finset.erase_eq_of_notMem hs]
  -- so `P - T` is locally constant off `S`, with the same constant on both sides of a point of `S`
  have hk : ∀ s : ℝ, ∃ k : ℝ, s ∈ Icc 0 a → ∀ᶠ t in 𝓝[Icc 0 a] s, t ∉ S → P t - T t = k := by
    intro s
    by_cases hsI : s ∈ Icc 0 a
    swap
    · exact ⟨0, fun h => absurd h hsI⟩
    obtain ⟨m, hm⟩ := hT s
    by_cases hs : s ∈ S
    · obtain ⟨k, hl, hr⟩ := hJ s hs
      refine ⟨k - m, fun _ => ?_⟩
      rw [eventually_nhdsWithin_iff] at hl hr
      refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
      filter_upwards [hm, hl, hr] with t e1 e2 e3 ht
      have hne : t ≠ s := fun e => ht (e ▸ hs)
      rw [e1 hne]
      rcases lt_or_gt_of_ne hne with h | h
      · rw [e2 h, if_neg fun h' => h'.2.not_gt h, add_zero]
      · rw [e3 h, if_pos ⟨hs, h⟩]; ring
    · refine ⟨P s - T s, fun _ => ?_⟩
      have h2 : ∀ᶠ t in 𝓝 s, T t = T s := by
        suffices h3 : ∀ᶠ t in 𝓝 s, ∀ u ∈ S, (u < t ↔ u < s) from
          h3.mono fun t ht => Finset.sum_congr rfl fun u hu => by simp only [ht u hu]
        refine (Finset.eventually_all _).2 fun u hu => ?_
        rcases lt_or_gt_of_ne (fun e => hs (e ▸ hu) : u ≠ s) with h | h
        · filter_upwards [lt_mem_nhds h] with t ht using ⟨fun _ => h, fun _ => ht⟩
        · filter_upwards [gt_mem_nhds h] with t ht using
            ⟨fun h' => absurd h' ht.not_gt, fun h' => absurd h' h.not_gt⟩
      filter_upwards [h0 s hsI hs, h2.filter_mono nhdsWithin_le_nhds] with t e1 e2 _
      rw [e1, e2]
  choose Q hQ using hk
  haveI : PreconnectedSpace (Icc (0 : ℝ) a) := Subtype.preconnectedSpace isPreconnected_Icc
  have hfin : ∀ t : ℝ, ∀ᶠ x in 𝓝[≠] t, x ∉ S := fun t => by
    have h1 : ∀ᶠ x in 𝓝 t, ∀ u ∈ S.erase t, x ≠ u :=
      (Finset.eventually_all _).2 fun u hu => isOpen_ne.mem_nhds (Finset.ne_of_mem_erase hu).symm
    filter_upwards [h1.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with x h2 h3 h4
    exact h2 x (Finset.mem_erase.2 ⟨h3, h4⟩) rfl
  have hfreq : ∀ t ∈ Icc 0 a, ∃ᶠ x in 𝓝[Icc 0 a] t, x ∉ S := fun t ht => by
    rcases ht.2.lt_or_eq with h | h
    · have h1 : ∀ᶠ x in 𝓝[>] t, x ∉ S :=
        (hfin t).filter_mono (nhdsWithin_mono _ fun x (hx : t < x) => hx.ne')
      refine h1.frequently.filter_mono ?_
      rw [← nhdsWithin_Ioo_eq_nhdsGT h]
      exact nhdsWithin_mono _ fun x hx => ⟨ht.1.trans hx.1.le, hx.2.le⟩
    · have h1 : ∀ᶠ x in 𝓝[<] t, x ∉ S :=
        (hfin t).filter_mono (nhdsWithin_mono _ fun x (hx : x < t) => hx.ne)
      refine h1.frequently.filter_mono ?_
      rw [← nhdsWithin_Ioo_eq_nhdsLT (h ▸ ha)]
      exact nhdsWithin_mono _ fun x hx => ⟨hx.1.le, hx.2.le.trans h.le⟩
  have hG : IsLocallyConstant (fun s : Icc (0 : ℝ) a => Q s) := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun s => ?_
    have h1 := (eventually_eventually_nhdsWithin.2 (hQ s s.2)).and self_mem_nhdsWithin
    rw [← map_nhds_subtype_val, eventually_map] at h1
    filter_upwards [h1] with t ht
    obtain ⟨x, hx, h2, h3⟩ := ((hfreq t t.2).and_eventually (ht.1.and (hQ t t.2))).exists
    exact (h3 hx).symm.trans (h2 hx)
  have h1 := hG.apply_eq_of_preconnectedSpace ⟨a, ha.le, le_rfl⟩ ⟨0, le_rfl, ha.le⟩
  have h2 := (hQ a ⟨ha.le, le_rfl⟩).self_of_nhdsWithin ⟨ha.le, le_rfl⟩ fun h => (hS a h).2.ne rfl
  have h3 := (hQ 0 ⟨le_rfl, ha.le⟩).self_of_nhdsWithin ⟨le_rfl, ha.le⟩ fun h => (hS 0 h).1.ne rfl
  have h4 : T a = ∑ s ∈ S, J s := Finset.sum_congr rfl fun u hu => if_pos (hS u hu).2
  have h5 : T 0 = 0 := Finset.sum_eq_zero fun u hu => if_neg (hS u hu).1.not_gt
  change Q a = Q 0 at h1
  linarith

end MathlibExt.GaussLinking
