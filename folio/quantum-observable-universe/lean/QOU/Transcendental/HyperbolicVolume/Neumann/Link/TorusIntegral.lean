import QOU.Transcendental.HyperbolicVolume.Neumann.Link.Winding
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusResidue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The integral of the radial 2-form over a torus of rotations

Archimedean step: T3 exists_torus_integral
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Function
open QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- The point `e^{iθ/2}`. -/
noncomputable def halfTurn (θ : ℝ) : ℂ := Complex.exp ((θ / 2 : ℝ) * Complex.I)

theorem continuous_halfTurn : Continuous halfTurn := by unfold halfTurn; fun_prop

theorem halfTurn_re_im (θ : ℝ) : (halfTurn θ).re = Real.cos (θ / 2) ∧ (halfTurn θ).im = Real.sin (θ / 2) :=
  ⟨Complex.exp_ofReal_mul_I_re _, Complex.exp_ofReal_mul_I_im _⟩

theorem hasDerivAt_mul_halfTurn (a : ℂ) (θ : ℝ) : HasDerivAt (fun θ => (a * halfTurn θ).re) (-(a * halfTurn θ).im / 2) θ ∧
    HasDerivAt (fun θ => (a * halfTurn θ).im) ((a * halfTurn θ).re / 2) θ := by
  have hc : HasDerivAt (fun θ : ℝ => Real.cos (θ / 2)) (-Real.sin (θ / 2) * (1 / 2)) θ := ((hasDerivAt_id θ).div_const 2).cos
  have hs : HasDerivAt (fun θ : ℝ => Real.sin (θ / 2)) (Real.cos (θ / 2) * (1 / 2)) θ := ((hasDerivAt_id θ).div_const 2).sin
  have e : ∀ θ, (a * halfTurn θ).re = a.re * Real.cos (θ / 2) - a.im * Real.sin (θ / 2) ∧
      (a * halfTurn θ).im = a.re * Real.sin (θ / 2) + a.im * Real.cos (θ / 2) := fun θ => by
    rw [Complex.mul_re, Complex.mul_im, (halfTurn_re_im θ).1, (halfTurn_re_im θ).2]; exact ⟨rfl, rfl⟩
  simp only [fun θ => (e θ).1, fun θ => (e θ).2]
  exact ⟨((hc.const_mul a.re).sub (hs.const_mul a.im)).congr_deriv (by ring), ((hs.const_mul a.re).add (hc.const_mul a.im)).congr_deriv (by ring)⟩

/-- The integral of a product of two coordinates over the circle. -/
theorem integral_mul_halfTurn (a a' : ℂ) : (∫ θ in (-Real.pi)..Real.pi, (a' * halfTurn θ).re * (a * halfTurn θ).im) =
      Real.pi * (a'.re * a.im - a'.im * a.re) ∧ (∫ θ in (-Real.pi)..Real.pi, (a * halfTurn θ).im ^ 2) = Real.pi * (a.re ^ 2 + a.im ^ 2) := by
  have h2 : ∀ θ : ℝ, Real.cos (θ / 2) ^ 2 = 1 / 2 + Real.cos θ / 2 := fun θ => by rw [Real.cos_sq]; ring_nf
  have h3 : ∀ θ : ℝ, Real.sin (θ / 2) ^ 2 = 1 / 2 - Real.cos θ / 2 := fun θ => by rw [Real.sin_sq, h2]; ring
  have h4 : ∀ θ : ℝ, Real.sin (θ / 2) * Real.cos (θ / 2) = Real.sin θ / 2 := fun θ => by
    have := Real.sin_two_mul (θ / 2); rw [show 2 * (θ / 2) = θ by ring] at this; linarith
  have key : ∀ p q r : ℝ, ∫ θ in (-Real.pi)..Real.pi, (p + q * Real.cos θ + r * Real.sin θ) = 2 * Real.pi * p := fun p q r => by
    rw [intervalIntegral.integral_add (by apply Continuous.intervalIntegrable; fun_prop) (by apply Continuous.intervalIntegrable; fun_prop),
      intervalIntegral.integral_add (by apply Continuous.intervalIntegrable; fun_prop) (by apply Continuous.intervalIntegrable; fun_prop)]
    rw [intervalIntegral.integral_const, intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_cos, integral_sin,
      Real.sin_neg, Real.sin_pi, Real.cos_neg, smul_eq_mul]; ring
  constructor
  · rw [show Real.pi * (a'.re * a.im - a'.im * a.re) = 2 * Real.pi * ((a'.re * a.im - a'.im * a.re) / 2) by ring,
      ← key _ ((a'.re * a.im + a'.im * a.re) / 2) ((a'.re * a.re - a'.im * a.im) / 2)]
    refine intervalIntegral.integral_congr fun θ _ => ?_
    simp only [Complex.mul_re, Complex.mul_im, (halfTurn_re_im θ).1, (halfTurn_re_im θ).2]
    linear_combination a'.re * a.im * h2 θ - a'.im * a.re * h3 θ + (a'.re * a.re - a'.im * a.im) * h4 θ
  · rw [show Real.pi * (a.re ^ 2 + a.im ^ 2) = 2 * Real.pi * ((a.re ^ 2 + a.im ^ 2) / 2) by ring,
      ← key _ ((a.im ^ 2 - a.re ^ 2) / 2) (a.re * a.im)]
    refine intervalIntegral.integral_congr fun θ _ => ?_
    simp only [Complex.mul_im, (halfTurn_re_im θ).1, (halfTurn_re_im θ).2]
    linear_combination a.im ^ 2 * h2 θ + a.re ^ 2 * h3 θ + 2 * a.re * a.im * h4 θ

/-- **The integral over the torus.** -/
theorem exists_torus_integral {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (hodd : ∀ t, ψ (-t) = -ψ t) {t₁ : ℝ}
    (hP : ∀ t, |t| ≤ t₁ → 3 * t * ψ t - (1 - t ^ 2) * deriv ψ t = 1) {a b a' b' : ℝ → ℂ} (ha : ∀ x, HasDerivAt a (a' x) x)
    (hb : ∀ x, HasDerivAt b (b' x) x) (hac : Continuous a') (hbc : Continuous b')
    (hn : ∀ x, (a x).re ^ 2 + (a x).im ^ 2 + ((b x).re ^ 2 + (b x).im ^ 2) = 1) (hb0 : ∀ x, b x ≠ 0) (ha1 : ∀ x, ‖a x‖ ≤ t₁)
    (hper : a 1 = a 0 ∧ b 1 = b 0 ∨ a 1 = -a 0 ∧ b 1 = -b 0) :
    ∃ m : ℤ, ∫ x in (0 : ℝ)..1, (-(2 * Real.pi) * ((a x).re * (a' x).im - (a x).im * (a' x).re - ((b x).re * (b' x).im - (b x).im * (b' x).re)) -
      4 * ∫ θ in (-Real.pi)..Real.pi, torusForm ψ (a x) (b x) (a' x) (b' x) (halfTurn θ)) = m * (2 * Real.pi ^ 2) := by
  have hac0 : Continuous a := continuous_iff_continuousAt.2 fun x => (ha x).continuousAt
  have hbc0 : Continuous b := continuous_iff_continuousAt.2 fun x => (hb x).continuousAt
  have hψc := hψ.continuous
  have hdc : Continuous (deriv ψ) := hψ.continuous_deriv le_rfl
  have hhc := continuous_halfTurn
  let η : ℝ → ℝ := fun x => (b' x / b x).im
  have hηc : Continuous η := Complex.continuous_im.comp (hbc.div hbc0 hb0)
  have hη : ∀ x, η x * ((b x).re ^ 2 + (b x).im ^ 2) = (b x).re * (b' x).im - (b x).im * (b' x).re := fun x => by
    have h1 : b' x = b' x / b x * b x := (div_mul_cancel₀ _ (hb0 x)).symm
    have h2 := congrArg Complex.re h1
    have h3 := congrArg Complex.im h1
    rw [Complex.mul_re] at h2
    rw [Complex.mul_im] at h3
    show (b' x / b x).im * _ = _
    rw [h2, h3]; ring
  have hd : ∀ x, (a x).re * (a' x).re + (a x).im * (a' x).im + ((b x).re * (b' x).re + (b x).im * (b' x).im) = 0 := fun x => by
    have r1 : HasDerivAt (fun x => (a x).re) (a' x).re x := Complex.reCLM.hasFDerivAt.comp_hasDerivAt x (ha x)
    have r2 : HasDerivAt (fun x => (a x).im) (a' x).im x := Complex.imCLM.hasFDerivAt.comp_hasDerivAt x (ha x)
    have r3 : HasDerivAt (fun x => (b x).re) (b' x).re x := Complex.reCLM.hasFDerivAt.comp_hasDerivAt x (hb x)
    have r4 : HasDerivAt (fun x => (b x).im) (b' x).im x := Complex.imCLM.hasFDerivAt.comp_hasDerivAt x (hb x)
    have h1 := ((r1.fun_pow 2).add (r2.fun_pow 2)).add ((r3.fun_pow 2).add (r4.fun_pow 2))
    have h2 := h1.unique ((hasDerivAt_const x (1 : ℝ)).congr_of_eventuallyEq (Filter.Eventually.of_forall hn))
    simp at h2
    linarith
  -- the function `M` and its derivatives
  let M : ℂ → ℝ := fun z => ψ z.re * (1 - z.re ^ 2) * z.im
  let dM : ℂ → ℂ → ℝ := fun z w => (deriv ψ z.re * (1 - z.re ^ 2) - 2 * z.re * ψ z.re) * w.re * z.im + ψ z.re * (1 - z.re ^ 2) * w.im
  have hM : ∀ {z : ℝ → ℂ} {p q s : ℝ}, HasDerivAt (fun s => (z s).re) p s → HasDerivAt (fun s => (z s).im) q s →
      HasDerivAt (fun s => M (z s)) ((deriv ψ (z s).re * (1 - (z s).re ^ 2) - 2 * (z s).re * ψ (z s).re) * p * (z s).im +
        ψ (z s).re * (1 - (z s).re ^ 2) * q) s := fun {z p q s} h1 h2 => by
    have h3 : HasDerivAt (fun s => ψ (z s).re) (deriv ψ (z s).re * p) s := ((hψ.differentiable le_rfl _).hasDerivAt.comp s h1)
    refine ((h3.mul ((h1.fun_pow 2).const_sub 1)).mul h2).congr_deriv ?_
    simp only [Pi.mul_apply]; push_cast; ring
  have hMneg : ∀ z, M (-z) = M z := fun z => by simp only [M, Complex.neg_re, Complex.neg_im, hodd]; ring
  have hMc : Continuous M := by simp only [M]; fun_prop
  have hMx : ∀ θ x, HasDerivAt (fun x => M (a x * halfTurn θ)) (dM (a x * halfTurn θ) (a' x * halfTurn θ)) x := fun θ x => by
    have h1 := (ha x).mul_const (halfTurn θ)
    exact hM (Complex.reCLM.hasFDerivAt.comp_hasDerivAt x h1) (Complex.imCLM.hasFDerivAt.comp_hasDerivAt x h1)
  have hMθ : ∀ x θ, HasDerivAt (fun θ => M (a x * halfTurn θ)) ((deriv ψ (a x * halfTurn θ).re * (1 - (a x * halfTurn θ).re ^ 2) -
      2 * (a x * halfTurn θ).re * ψ (a x * halfTurn θ).re) * (-(a x * halfTurn θ).im / 2) * (a x * halfTurn θ).im +
        ψ (a x * halfTurn θ).re * (1 - (a x * halfTurn θ).re ^ 2) * ((a x * halfTurn θ).re / 2)) θ := fun x θ =>
    hM (hasDerivAt_mul_halfTurn (a x) θ).1 (hasDerivAt_mul_halfTurn (a x) θ).2
  have hu : ∀ θ, (halfTurn θ).re ^ 2 + (halfTurn θ).im ^ 2 = 1 := fun θ => by
    rw [(halfTurn_re_im θ).1, (halfTurn_re_im θ).2]; exact Real.cos_sq_add_sin_sq _
  have hle : ∀ x θ, |(a x * halfTurn θ).re| ≤ t₁ := fun x θ => (Complex.abs_re_le_norm _).trans (by
    rw [norm_mul, show ‖halfTurn θ‖ = 1 from Complex.norm_exp_ofReal_mul_I _, mul_one]; exact ha1 x)
  let R : ℝ → ℝ → ℝ := fun x θ => (deriv ψ (a x * halfTurn θ).re * (1 - (a x * halfTurn θ).re ^ 2) -
      2 * (a x * halfTurn θ).re * ψ (a x * halfTurn θ).re) * (-(a x * halfTurn θ).im / 2) * (a x * halfTurn θ).im +
        ψ (a x * halfTurn θ).re * (1 - (a x * halfTurn θ).re ^ 2) * ((a x * halfTurn θ).re / 2)
  have hform : ∀ x θ, torusForm ψ (a x) (b x) (a' x) (b' x) (halfTurn θ) = 1 / 2 * dM (a x * halfTurn θ) (a' x * halfTurn θ) + η x * R x θ +
      1 / 2 * ((a' x * halfTurn θ).re * (a x * halfTurn θ).im) - 1 / 2 * η x * (a x * halfTurn θ).im ^ 2 := fun x θ =>
    torusForm_eq (hu θ) (hn x) (hd x) (hη x) (by linarith [hP _ (hle x θ)])
  have hz : Continuous fun z : ℝ × ℝ => a z.1 * halfTurn z.2 := (hac0.comp continuous_fst).mul (hhc.comp continuous_snd)
  have hz' : Continuous fun z : ℝ × ℝ => a' z.1 * halfTurn z.2 := (hac.comp continuous_fst).mul (hhc.comp continuous_snd)
  have hdMc : Continuous fun z : ℝ × ℝ => dM (a z.1 * halfTurn z.2) (a' z.1 * halfTurn z.2) := by simp only [dM]; fun_prop
  have hRc : Continuous fun z : ℝ × ℝ => R z.1 z.2 := by simp only [R]; fun_prop
  have hxc : ∀ x, Continuous fun θ => a x * halfTurn θ := fun x => continuous_const.mul hhc
  have hxc' : ∀ x, Continuous fun θ => a' x * halfTurn θ := fun x => continuous_const.mul hhc
  let I₀ : ℝ → ℝ := fun x => ∫ θ in (-Real.pi)..Real.pi, dM (a x * halfTurn θ) (a' x * halfTurn θ)
  have hI₀c : Continuous I₀ := intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hdMc _ _
  have hRθ : ∀ x, ∫ θ in (-Real.pi)..Real.pi, R x θ = 0 := fun x => by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun θ _ => hMθ x θ)
      ((hRc.comp (continuous_const.prodMk continuous_id)).intervalIntegrable _ _)]
    have h1 : halfTurn Real.pi = -halfTurn (-Real.pi) := by
      apply Complex.ext
      · rw [Complex.neg_re, (halfTurn_re_im _).1, (halfTurn_re_im _).1, neg_div, Real.cos_neg]; simp
      · rw [Complex.neg_im, (halfTurn_re_im _).2, (halfTurn_re_im _).2, neg_div, Real.sin_neg]; simp
    rw [h1, mul_neg, hMneg, sub_self]
  have hin : ∀ x, ∫ θ in (-Real.pi)..Real.pi, torusForm ψ (a x) (b x) (a' x) (b' x) (halfTurn θ) = 1 / 2 * I₀ x +
      1 / 2 * (Real.pi * ((a' x).re * (a x).im - (a' x).im * (a x).re)) - 1 / 2 * η x * (Real.pi * ((a x).re ^ 2 + (a x).im ^ 2)) := fun x => by
    have hx1 := hxc x
    have hx2 := hxc' x
    have hR1 : Continuous fun θ => R x θ := hRc.comp (continuous_const.prodMk continuous_id)
    have hM1 : Continuous fun θ => dM (a x * halfTurn θ) (a' x * halfTurn θ) :=
      hdMc.comp (f := fun θ : ℝ => ((x, θ) : ℝ × ℝ)) (continuous_const.prodMk continuous_id)
    simp only [hform]
    rw [intervalIntegral.integral_sub, intervalIntegral.integral_add, intervalIntegral.integral_add, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hRθ,
      (integral_mul_halfTurn (a x) (a' x)).1, (integral_mul_halfTurn (a x) (a' x)).2, mul_zero, add_zero]
    all_goals apply Continuous.intervalIntegrable; fun_prop
  have hI₀ : ∫ x in (0 : ℝ)..1, I₀ x = 0 := by
    have hpi : -Real.pi ≤ Real.pi := by linarith [Real.pi_pos]
    have h1 : ∀ x, I₀ x = ∫ θ in Ioc (-Real.pi) Real.pi, dM (a x * halfTurn θ) (a' x * halfTurn θ) := fun x =>
      intervalIntegral.integral_of_le hpi
    simp only [h1]
    rw [intervalIntegral_integral_swap (f := fun x θ => dM (a x * halfTurn θ) (a' x * halfTurn θ))]
    · refine (integral_congr_ae (Filter.Eventually.of_forall fun θ => ?_)).trans (integral_zero _ _)
      refine (intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hMx θ x)
        ((hdMc.comp (continuous_id.prodMk continuous_const)).intervalIntegrable _ _)).trans ?_
      rcases hper with h | h
      · rw [h.1, sub_self]
      · rw [h.1, neg_mul, hMneg, sub_self]
    · rw [Measure.prod_restrict]
      exact (hdMc.continuousOn.integrableOn_compact (isCompact_uIcc.prod isCompact_Icc)).mono_set (prod_mono uIoc_subset_uIcc Ioc_subset_Icc_self)
  obtain ⟨m, hm⟩ := exists_integral_im_logDeriv hb hbc hb0 (hper.imp And.right And.right)
  refine ⟨m, ?_⟩
  have h1 : ∀ x, -(2 * Real.pi) * ((a x).re * (a' x).im - (a x).im * (a' x).re - ((b x).re * (b' x).im - (b x).im * (b' x).re)) -
      4 * ∫ θ in (-Real.pi)..Real.pi, torusForm ψ (a x) (b x) (a' x) (b' x) (halfTurn θ) = 2 * Real.pi * η x - 2 * I₀ x := fun x => by
    rw [hin, ← hη x]
    linear_combination 2 * Real.pi * η x * hn x
  simp only [h1]
  rw [intervalIntegral.integral_sub ((continuous_const.mul hηc).intervalIntegrable _ _) ((continuous_const.mul hI₀c).intervalIntegrable _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, hI₀, hm]
  ring

end QOU.HyperbolicVolume.Neumann
