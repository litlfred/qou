import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Transcendental.MathlibExt.CauchyHeine.IntegrableMoment

/-!
# A Cauchy transform is the Laplace transform of its Borel transform

One step of the chain in `CauchyHeine.lean`.

With `v = 1/p` and `𝔅(ζ) = ∫ w v² e^{ζ v}`, for `0 ≤ s₀ < A` and `t > 0`

`∫ w v/(1 + t v) = ∫ w v − ∫₀^{s₀} e^{−s/t} 𝔅(−s) ds − e^{−s₀/t} ∫ w e^{−s₀ v} t v²/(1 + t v)`.

*Why.* `v/(1 + t v) = v − t v²/(1 + t v)`, and `t v²/(1 + t v) (1 − e^{−s₀ (1/t + v)})` is the integral
of `v² e^{−s (1/t + v)}` over `0 ≤ s ≤ s₀`. Exchange the two integrals.

Archimedean step: T3 cauchy_eq_laplace
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory

/-- **A Cauchy transform as a truncated Laplace integral of its Borel transform.** -/
theorem cauchy_eq_laplace {X : Type*} [MeasurableSpace X] {μ : Measure X} [SFinite μ] {w v : X → ℂ}
    {A c t s₀ : ℝ} (hw : AEStronglyMeasurable w μ) (hv : AEStronglyMeasurable v μ) (hc : 0 < c)
    (h : Integrable (fun x => ‖w x‖ * Real.exp (A * ‖v x‖)) μ) (ht : 0 < t)
    (hs : ∀ᵐ x ∂μ, c ≤ ‖1 + t * v x‖) (h0 : 0 ≤ s₀) (h1 : s₀ < A) :
    ∫ x, w x * (v x / (1 + t * v x)) ∂μ = (∫ x, w x * v x ∂μ) -
      (∫ s in (0 : ℝ)..s₀, exp (-(s / t)) * ∫ x, w x * (v x ^ 2 * exp (-s * v x)) ∂μ) -
      exp (-(s₀ / t)) * ∫ x, w x * (exp (-s₀ * v x) * (t * v x ^ 2 / (1 + t * v x))) ∂μ := by
  have ht0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have hexp : ∀ s : ℝ, AEStronglyMeasurable (fun x => exp (-(s : ℂ) * v x)) μ := fun s =>
    continuous_exp.comp_aestronglyMeasurable (hv.const_mul _)
  have hd : AEStronglyMeasurable (fun x => 1 + (t : ℂ) * v x) μ :=
    aestronglyMeasurable_const.add (hv.const_mul _)
  have hA : 0 < A := h0.trans_lt h1
  have i1 : Integrable (fun x => w x * v x) μ :=
    (integrable_moment hw hv h hA 1).mono' (hw.mul hv)
      (Filter.Eventually.of_forall fun x => by simp)
  have ne : ∀ s : ℝ, 0 ≤ s → ∀ x, ‖exp (-(s : ℂ) * v x)‖ ≤ Real.exp (s * ‖v x‖) := fun s hs x => by
    refine (norm_exp_le_exp_norm _).trans (Real.exp_le_exp.2 ?_)
    rw [norm_mul, norm_neg, norm_real, Real.norm_of_nonneg hs]
  have i2 : Integrable (fun x => w x * (exp (-s₀ * v x) * (t * v x ^ 2 / (1 + t * v x)))) μ := by
    refine ((integrable_moment hw hv h h1 2).const_mul (t * c⁻¹)).mono'
      (hw.mul ((hexp s₀).mul (((hv.pow 2).const_mul (t : ℂ)).aemeasurable.div hd.aemeasurable).aestronglyMeasurable)) ?_
    filter_upwards [hs] with x hx
    rw [norm_mul, norm_mul, norm_div, norm_mul, norm_pow, norm_real, Real.norm_of_nonneg ht.le,
      div_eq_mul_inv]
    have a : ‖1 + t * v x‖⁻¹ ≤ c⁻¹ := inv_anti₀ hc hx
    calc _ ≤ ‖w x‖ * (Real.exp (s₀ * ‖v x‖) * (t * ‖v x‖ ^ 2 * c⁻¹)) := by
          gcongr; exact ne s₀ h0 x
      _ = _ := by ring
  -- the inner integral
  have inner : ∀ᵐ x ∂μ, w x * (v x / (1 + t * v x)) = w x * v x -
      (∫ s in (0 : ℝ)..s₀, w x * (v x ^ 2 * exp (-(s * ((t : ℂ)⁻¹ + v x))))) -
        exp (-(s₀ / t)) * (w x * (exp (-s₀ * v x) * (t * v x ^ 2 / (1 + t * v x)))) := by
    filter_upwards [hs] with x hx
    have hx0 : 1 + (t : ℂ) * v x ≠ 0 := norm_pos_iff.1 (hc.trans_le hx)
    have ha : (t : ℂ)⁻¹ + v x ≠ 0 := by
      intro h2; apply hx0; rw [← mul_inv_cancel₀ ht0, ← mul_add, h2, mul_zero]
    have e1 : ∫ s in (0 : ℝ)..s₀, exp (-(s * ((t : ℂ)⁻¹ + v x))) =
        (1 - exp (-(s₀ * ((t : ℂ)⁻¹ + v x)))) / ((t : ℂ)⁻¹ + v x) := by
      have := integral_exp_mul_complex (a := 0) (b := s₀) (neg_ne_zero.2 ha)
      simp only [ofReal_zero, mul_zero, exp_zero] at this
      rw [show (fun s : ℝ => exp (-(s * ((t : ℂ)⁻¹ + v x)))) =
        fun s : ℝ => exp (-((t : ℂ)⁻¹ + v x) * s) by funext s; congr 1; ring, this,
        div_neg, ← neg_div, neg_sub]
      congr 3; ring
    rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, e1,
      show exp (-(s₀ * ((t : ℂ)⁻¹ + v x))) = exp (-(s₀ / t)) * exp (-s₀ * v x) by
        rw [← exp_add]; congr 1; ring]
    have : (t : ℂ)⁻¹ + v x = (1 + t * v x) / t := by field_simp
    have h3 : v x / (1 + t * v x) = v x - t * v x ^ 2 / (1 + t * v x) := by
      rw [eq_sub_iff_add_eq, ← add_div, div_eq_iff hx0]; ring
    rw [this, h3, div_div_eq_mul_div]
    ring
  -- Fubini
  have hf : Integrable (Function.uncurry fun (s : ℝ) x =>
      w x * (v x ^ 2 * exp (-(s * ((t : ℂ)⁻¹ + v x)))))
      ((volume.restrict (Set.uIoc 0 s₀)).prod μ) := by
    have m := integrable_moment hw hv h h1 2
    have c1 : Integrable (fun _ : ℝ => (1 : ℝ)) (volume.restrict (Set.uIoc 0 s₀)) := by
      rw [Set.uIoc_of_le h0]; exact integrable_const _
    refine (c1.mul_prod m).mono' ?_ ?_
    · have a1 : AEStronglyMeasurable (fun p : ℝ × X => w p.2) ((volume.restrict (Set.uIoc 0 s₀)).prod μ) :=
        hw.comp_snd
      have a2 : AEStronglyMeasurable (fun p : ℝ × X => v p.2) ((volume.restrict (Set.uIoc 0 s₀)).prod μ) :=
        hv.comp_snd
      have a3 : AEStronglyMeasurable (fun p : ℝ × X => (p.1 : ℂ)) ((volume.restrict (Set.uIoc 0 s₀)).prod μ) :=
        (continuous_ofReal.aestronglyMeasurable).comp_fst
      exact a1.mul ((a2.pow 2).mul (continuous_exp.comp_aestronglyMeasurable
        (a3.mul (aestronglyMeasurable_const.add a2)).neg))
    · have : ∀ᵐ s ∂(volume.restrict (Set.uIoc 0 s₀)), s ∈ Set.uIoc 0 s₀ :=
        ae_restrict_mem measurableSet_uIoc
      filter_upwards [Measure.quasiMeasurePreserving_fst.ae this] with p hp
      rw [Set.uIoc_of_le h0] at hp
      simp only [Function.uncurry, norm_mul, norm_pow, one_mul]
      gcongr
      rw [show -((p.1 : ℂ) * ((t : ℂ)⁻¹ + v p.2)) = -(p.1 : ℂ) * v p.2 + ((-(p.1 * t⁻¹) : ℝ) : ℂ) by
        push_cast; ring, exp_add, norm_mul, ← ofReal_exp, norm_real,
        Real.norm_of_nonneg (Real.exp_pos _).le]
      have b1 : Real.exp (-(p.1 * t⁻¹)) ≤ 1 := Real.exp_le_one_iff.2 (by
        have := mul_pos hp.1 (inv_pos.2 ht); linarith)
      have b2 := (ne p.1 hp.1.le p.2).trans (Real.exp_le_exp.2
        (mul_le_mul_of_nonneg_right hp.2 (norm_nonneg (v p.2))))
      calc _ ≤ Real.exp (s₀ * ‖v p.2‖) * 1 := by gcongr
        _ = _ := mul_one _
  have sw := intervalIntegral_integral_swap (μ := μ) (a := 0) (b := s₀)
    (f := fun (s : ℝ) x => w x * (v x ^ 2 * exp (-(s * ((t : ℂ)⁻¹ + v x))))) hf
  have i3 : Integrable (fun x => ∫ s in (0 : ℝ)..s₀,
      w x * (v x ^ 2 * exp (-(s * ((t : ℂ)⁻¹ + v x))))) μ := by
    have := hf.integral_prod_right
    simp only [intervalIntegral.integral_of_le h0]
    simpa only [Function.uncurry, Set.uIoc_of_le h0] using this
  have i4 : Integrable (fun x => w x * v x - ∫ s in (0 : ℝ)..s₀,
      w x * (v x ^ 2 * exp (-(s * ((t : ℂ)⁻¹ + v x))))) μ := i1.sub i3
  rw [integral_congr_ae inner, integral_sub i4 (i2.const_mul _), integral_sub i1 i3,
    ← sw, integral_const_mul]
  congr 2
  refine intervalIntegral.integral_congr fun s _ => ?_
  simp only
  rw [← integral_const_mul]
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  simp only
  rw [show exp (-(s * ((t : ℂ)⁻¹ + v x))) = exp (-(s / t)) * exp (-s * v x) by
    rw [← exp_add]; congr 1; ring]
  ring

end Complex.CauchyHeine
