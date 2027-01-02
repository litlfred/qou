import QOU.Transcendental.MathlibExt.CyclicPoch.UpperDeriv
import QOU.Transcendental.MathlibExt.LaplaceSequence
import QOU.Transcendental.MathlibExt.QuadraticMax
import QOU.Transcendental.MassTheory.FiveTwoVolume.AmpLimit
import QOU.Transcendental.MassTheory.FiveTwoVolume.LineMax
import QOU.Transcendental.MassTheory.FiveTwoVolume.PhaseQuad

/-!
# The upper side of the contour

Archimedean step: T3 top_limit
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Filter Topology Set QOU.MathlibExt _root_.MathlibExt _root_.MathlibExt.CyclicPoch

/-- **The saddle point estimate**: the integral over the upper side, taken through the critical point `τ₀ = t₀ + iη`, is
`(K + o(1)) √N e^{N Ψ τ₀}` with `K ≠ 0`. -/
theorem top_limit {t₀ η : ℝ} (h1 : 1 / 2 < t₀) (h2 : t₀ < 1) (hη : 0 < η) (hX : (cexp (2 * Real.pi * I * (t₀ + η * I))).im < 0)
    (hs : Real.pi * I * (1 - 2 * (t₀ + η * I)) + 3 * log (1 - cexp (2 * Real.pi * I * (t₀ + η * I))) = 0) :
    ∃ K : ℂ, K ≠ 0 ∧ Tendsto (fun N : ℕ => ((√N : ℝ) : ℂ) * ((N : ℂ)⁻¹ * cexp (-(N * phase (t₀ + η * I))) *
      ∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), upper N (x + ((η * N : ℝ) : ℂ) * I) / (cexp (2 * Real.pi * I * (x + ((η * N : ℝ) : ℂ) * I)) - 1)))
      atTop (𝓝 K) := by
  set τ₀ : ℂ := t₀ + η * I with hτ₀
  have him0 : τ₀.im = η := by simp [hτ₀]
  obtain ⟨a, ha, hq⟩ := tendsto_phase_quad (τ := τ₀) (by rw [him0]; exact hη) hX hs
  let φ : ℝ → ℂ := fun y => phase (τ₀ + y) - phase τ₀
  have cp : Continuous fun t : ℝ => phase (t + η * I) := continuous_iff_continuousAt.2 fun t =>
    ContinuousAt.comp (f := fun t : ℝ => (t : ℂ) + η * I) (hasDerivAt_phase (by simpa using hη)).continuousAt (by fun_prop)
  -- the quadratic bound
  obtain ⟨κ, hκ, hκ2⟩ := exists_quadratic_max (f := fun t : ℝ => (phase (t + η * I)).re) (l := -(1 / 2)) (r := 1) (t₀ := t₀) (c := a.re)
    ⟨by linarith, h2.le⟩ (continuous_re.comp cp).continuousOn (fun t ht hne => (re_phase_lt h1 h2 hη hs ht hne).1) ha (by
      have h3 : Tendsto (fun t : ℝ => t - t₀) (𝓝[≠] t₀) (𝓝[≠] 0) := by
        refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
        · have : Continuous fun t : ℝ => t - t₀ := by fun_prop
          simpa using (this.tendsto t₀).mono_left nhdsWithin_le_nhds
        · filter_upwards [self_mem_nhdsWithin] with t ht using sub_ne_zero.2 ht
      refine ((continuous_re.tendsto a).comp (hq.comp h3)).congr fun t => ?_
      simp only [Function.comp]
      rw [show τ₀ + ((t - t₀ : ℝ) : ℂ) = t + η * I by rw [hτ₀]; push_cast; ring, ← ofReal_pow, div_ofReal_re, sub_re])
  obtain ⟨⟨M, hM⟩, hlim⟩ := amp_bound_limit hη
  have hB : ∀ y : ℝ, τ₀ + y = ((t₀ + y : ℝ) : ℂ) + η * I := fun y => by rw [hτ₀]; push_cast; ring
  have hU : ∀ (N : ℕ), N ≠ 0 → ∀ y : ℝ, cexp (N * φ y) * amp N (τ₀ + y) =
      cexp (-(N * phase τ₀)) * (upper N (N * (τ₀ + y)) / (cexp (2 * Real.pi * I * (N * (τ₀ + y))) - 1)) := fun N _ y => by
    have : cexp (N * φ y) = cexp (-(N * phase τ₀)) * cexp (N * phase (τ₀ + y)) := by rw [← exp_add]; congr 1; simp only [φ]; ring
    have e : cexp (N * phase (τ₀ + y)) * cexp (-(N * phase (τ₀ + y))) = 1 := by rw [← exp_add, add_neg_cancel, exp_zero]
    rw [this, amp, div_eq_mul_inv, div_eq_mul_inv]
    linear_combination cexp (-(N * phase τ₀)) * upper N (N * (τ₀ + y)) * (cexp (2 * Real.pi * I * (N * (τ₀ + y))) - 1)⁻¹ * e
  have L := laplace_seq (φ := φ) (B := fun N y => amp N (τ₀ + y)) (κ := κ) (M := M) (l := -(1 / 2) - t₀) (r := 1 - t₀) (l' := -t₀) (r' := (1 - t₀) / 2)
    (a := a) (A₀ := -cexp (-(Real.pi * I * (t₀ + η * I)) + 3 / 2 * log (1 - cexp (2 * Real.pi * I * (t₀ + η * I)))))
    (s := fun N => (N : ℝ)⁻¹ * (-(1 / 2)) - t₀) (t := fun N => (N : ℝ)⁻¹ * (N - 1 / 2) - t₀) (by linarith) (by linarith) hκ ha
    (by simp [φ]) hq (fun y hy => ?_) ?_ ?_ ?_ ?_ (fun y => ?_)
  rotate_left
  · have := hκ2 (t₀ + y) ⟨by linarith [hy.1], by linarith [hy.2]⟩
    simp only [φ]
    rw [sub_re, hB]
    simpa using this
  · filter_upwards [eventually_ge_atTop 1] with N hN
    have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
    have a1 : (N : ℝ)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hNr
    have a2 : (0 : ℝ) < (N : ℝ)⁻¹ := by positivity
    constructor <;> linarith
  · have : Tendsto (fun N : ℕ => (N : ℝ)⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
    filter_upwards [this.eventually (gt_mem_nhds (sub_pos.2 h2)), eventually_ge_atTop 1] with N hN hN1
    have hNr : (0 : ℝ) < N := by exact_mod_cast hN1
    have a2 : (0 : ℝ) < (N : ℝ)⁻¹ := by positivity
    have a3 : (N : ℝ)⁻¹ * (N - 1 / 2) = 1 - (N : ℝ)⁻¹ / 2 := by field_simp
    rw [a3]
    constructor <;> linarith
  · filter_upwards [eventually_ne_atTop 0] with N hN
    refine Continuous.continuousOn ?_
    simp_rw [hU N hN]
    have hNr : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
    have him : ∀ y : ℝ, (N * (τ₀ + y) : ℂ).im = N * η := fun y => by
      rw [← ofReal_natCast, im_ofReal_mul, add_im, ofReal_im, him0, add_zero]
    refine continuous_const.mul (Continuous.div ?_ (by fun_prop) fun y h0 => ?_)
    · unfold upper gauss
      refine Continuous.mul (by fun_prop) (continuous_exp.comp (continuous_const.mul ?_))
      exact continuous_iff_continuousAt.2 fun y => ContinuousAt.comp (f := fun y : ℝ => (N * (τ₀ + y) : ℂ))
        (hasDerivAt_upperLog hN (by rw [him]; positivity)).continuousAt (by fun_prop)
    · have h3 := congrArg norm (sub_eq_zero.1 h0)
      rw [norm_exp, norm_one, Real.exp_eq_one_iff, show 2 * Real.pi * I * (N * (τ₀ + y)) = ((2 * Real.pi : ℝ) : ℂ) * (I * (N * (τ₀ + y))) by
        push_cast; ring, re_ofReal_mul, I_mul_re, him] at h3
      have : 0 < 2 * Real.pi * (N * η) := by have := Real.pi_pos; positivity
      linarith
  · filter_upwards [eventually_ne_atTop 0] with N hN y hy
    change ‖amp N (τ₀ + y)‖ ≤ M
    rw [hB]
    exact hM N hN _ (abs_le.2 ⟨by linarith [hy.1], by linarith [hy.2]⟩)
  · -- the limit of the amplitude; a sequence that stays in the range
    have hy0 : Tendsto (fun N : ℕ => y / √N) atTop (𝓝 0) := by
      refine tendsto_const_nhds.div_atTop (tendsto_atTop.2 fun b => ?_)
      filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually_ge_atTop (b ^ 2)] with N hN using Real.le_sqrt_of_sq_le hN
    have hy1 : Tendsto (fun N : ℕ => t₀ + y / √N) atTop (𝓝 t₀) := by simpa using hy0.const_add t₀
    have hc : Continuous fun u : ℝ => max (-2) (min 2 u) := by fun_prop
    have h3 := hlim (fun N => max (-2) (min 2 (t₀ + y / √N))) t₀ (fun N => abs_le.2 ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩) (by
      have := (hc.tendsto t₀).comp hy1
      rwa [min_eq_right (by linarith), max_eq_right (by linarith)] at this)
    refine h3.congr' ?_
    filter_upwards [hy1.eventually (Ioo_mem_nhds (show (-2 : ℝ) < t₀ by linarith) (show t₀ < 2 by linarith))] with N hN
    rw [min_eq_right hN.2.le, max_eq_right hN.1.le, hB]
  · refine ⟨_, mul_ne_zero (neg_ne_zero.2 (exp_ne_zero _)) ?_, L.congr' ?_⟩
    · have ha0 : a ≠ 0 := by rintro rfl; simp at ha
      rw [Ne, cpow_eq_zero_iff, not_and_or]
      exact Or.inl (div_ne_zero (by exact_mod_cast Real.pi_pos.ne') (neg_ne_zero.2 ha0))
    · filter_upwards [eventually_ne_atTop 0] with N hN
      have hNr : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hN
      have hNc : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
      congr 1
      simp_rw [hU N hN]
      rw [intervalIntegral.integral_const_mul]
      have h3 := intervalIntegral.integral_comp_mul_add (a := (N : ℝ)⁻¹ * (-(1 / 2)) - t₀) (b := (N : ℝ)⁻¹ * (N - 1 / 2) - t₀)
        (fun x : ℝ => upper N (x + ((η * N : ℝ) : ℂ) * I) / (cexp (2 * Real.pi * I * (x + ((η * N : ℝ) : ℂ) * I)) - 1)) hNr (N * t₀)
      have e1 : ∀ c : ℝ, (N : ℝ) * ((N : ℝ)⁻¹ * c - t₀) + N * t₀ = c := fun c => by field_simp; ring
      rw [e1, e1, real_smul] at h3
      have e2 : ∀ x : ℝ, ((N * x + N * t₀ : ℝ) : ℂ) + ((η * N : ℝ) : ℂ) * I = N * (τ₀ + x) := fun x => by rw [hτ₀]; push_cast; ring
      simp_rw [e2] at h3
      rw [h3]; push_cast; ring

end QOU.Mass.FiveTwoVolume
