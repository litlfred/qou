import Mathlib.MeasureTheory.Integral.Prod
import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableBorel
import QOU.Transcendental.MathlibExt.CauchyHeine.SegmentLog
import QOU.Transcendental.MathlibExt.CauchyHeine.IntegralExpDiv

/-!
# The first singularity of a Borel transform

One step of the chain in `CauchyHeine.lean`.

Let `φ(t) = a₀ − ∫₀^{s₀} e^{−s/t} B(−s) ds − e^{−s₀/t} R(t)` for `0 < t ≤ r`, with `B` holomorphic near the
closed disc of radius `s₀` and `R` bounded. Then `∫₀ʳ φ(t) e^{−δ/t} t⁻² dt` is
`a₀/δ + B(δ) log δ` plus a function that is holomorphic on the disc of radius `s₀`.

*Why.* Integrate the three terms of `φ`. The first gives `a₀ e^{−δ/r}/δ`. The second gives a Cauchy
integral of `B` along a segment, which is the logarithm. The third converges for `Re δ > −s₀`.

Archimedean step: T3 local_structure
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The first singularity of the Borel transform.** -/
theorem local_structure {r ρ s₀ M : ℝ} {φ R : ℝ → ℂ} {B : ℂ → ℂ} {a₀ : ℂ} (hr : 0 < r) (h0 : 0 < s₀)
    (h1 : s₀ < ρ) (hB : DifferentiableOn ℂ B (Metric.ball 0 ρ))
    (hR : AEStronglyMeasurable R (volume.restrict (Ioc 0 r))) (hM : ∀ t ∈ Ioc 0 r, ‖R t‖ ≤ M)
    (hφ : ∀ t ∈ Ioc 0 r, φ t = a₀ - (∫ s in (0 : ℝ)..s₀, exp (-(s / t)) * B (-(s : ℂ))) -
      exp (-(s₀ / t)) * R t) :
    ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball 0 s₀) ∧
      ∀ δ ∈ Metric.ball (0 : ℂ) s₀, 0 < δ.re →
        ∫ t in Ioc 0 r, φ t * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
          a₀ / δ + B δ * log δ + h δ := by
  have hrr : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  -- the segment
  have hF : DifferentiableOn ℂ (fun z => B z * exp (z * (r : ℂ)⁻¹)) (Metric.ball 0 ρ) :=
    hB.mul (by fun_prop)
  obtain ⟨k, hk, hk'⟩ := segment_log h0 h1 hF
  -- the remainder
  have mv : AEStronglyMeasurable (fun t : ℝ => (t : ℂ)⁻¹) (volume.restrict (Ioc 0 r)) :=
    (Measurable.inv (by fun_prop)).aestronglyMeasurable
  have mw : AEStronglyMeasurable (fun t : ℝ => exp (-(s₀ / t)) * R t) (volume.restrict (Ioc 0 r)) :=
    (Measurable.aestronglyMeasurable (by fun_prop)).mul hR
  have iw : Integrable (fun t : ℝ => ‖exp (-(s₀ / t)) * R t‖ * Real.exp (s₀ * ‖(t : ℂ)⁻¹‖))
      (volume.restrict (Ioc 0 r)) := by
    refine (integrable_const M).mono' (mw.norm.mul (Real.continuous_exp.comp_aestronglyMeasurable
      (mv.norm.const_mul _))) ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => ?_))
    rw [Real.norm_of_nonneg (by positivity), norm_mul, norm_inv, norm_real,
      Real.norm_of_nonneg ht.1.le, norm_exp, ← ofReal_div, ← ofReal_neg, ofReal_re]
    calc _ = Real.exp (-(s₀ / t)) * Real.exp (s₀ * t⁻¹) * ‖R t‖ := by ring
      _ = ‖R t‖ := by rw [← Real.exp_add, div_eq_mul_inv, neg_add_cancel, Real.exp_zero, one_mul]
      _ ≤ M := hM t ht
  have hJ := differentiableOn_borel mw mv iw
  let J : ℂ → ℂ := fun ζ => ∫ t in Ioc 0 r, exp (-(s₀ / t)) * R t * ((t : ℂ)⁻¹ ^ 2 * exp (ζ * (t : ℂ)⁻¹))
  -- the regular part of `e^{−δ/r}/δ`
  let e : ℂ → ℂ := fun δ => exp (-(δ * (r : ℂ)⁻¹))
  have de : Differentiable ℂ e := by fun_prop
  refine ⟨fun δ => a₀ * dslope e 0 δ - e δ * k δ - J (-δ), ?_, fun δ hδ hre => ?_⟩
  · have d1 : DifferentiableOn ℂ (dslope e 0) (Metric.ball 0 s₀) :=
      (differentiableOn_dslope (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self h0))).2 de.differentiableOn
    have d2 : DifferentiableOn ℂ (fun δ => J (-δ)) (Metric.ball 0 s₀) :=
      hJ.comp (by fun_prop) fun δ hδ => by simpa using hδ
    exact ((d1.const_mul a₀).sub (de.differentiableOn.mul hk)).sub d2
  · have hδ0 : δ ≠ 0 := by rintro rfl; simp at hre
    obtain ⟨i1, e1⟩ := integral_exp_div hr hre
    -- the double integral
    have cB : ContinuousOn (fun s : ℝ => B (-(s : ℂ))) (Icc 0 s₀) :=
      hB.continuousOn.comp (by fun_prop) fun s hs => by
        rw [mem_ball_zero_iff, norm_neg, norm_real, Real.norm_of_nonneg hs.1]; exact hs.2.trans_lt h1
    have iB : IntegrableOn (fun s : ℝ => B (-(s : ℂ))) (Ioc 0 s₀) :=
      (cB.integrableOn_Icc).mono_set Ioc_subset_Icc_self
    have dbl : Integrable (Function.uncurry fun (t s : ℝ) => exp (-(s / t)) * B (-(s : ℂ)) *
        (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2))
        ((volume.restrict (Ioc 0 r)).prod (volume.restrict (Ioc 0 s₀))) := by
      have b := i1.mul_prod iB
      refine b.norm.mono' ?_ ?_
      · have m1 : AEStronglyMeasurable (fun p : ℝ × ℝ => exp (-((p.2 : ℂ) / p.1)))
            ((volume.restrict (Ioc 0 r)).prod (volume.restrict (Ioc 0 s₀))) :=
          (Measurable.aestronglyMeasurable (by fun_prop))
        refine (m1.mul b.aestronglyMeasurable).congr (Eventually.of_forall fun p => ?_)
        simp only [Function.uncurry, Pi.mul_apply]; ring
      · have h2 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc 0 r))
          (ν := volume.restrict (Ioc 0 s₀)) |>.ae (ae_restrict_mem measurableSet_Ioc)
        have h3 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc 0 r))
          (ν := volume.restrict (Ioc 0 s₀)) |>.ae (ae_restrict_mem measurableSet_Ioc)
        filter_upwards [h2, h3] with p h4 h5
        have : ‖exp (-((p.2 : ℂ) / p.1))‖ ≤ 1 := by
          rw [norm_exp, ← ofReal_div, ← ofReal_neg, ofReal_re]
          exact Real.exp_le_one_iff.2 (by have := div_pos h5.1 h4.1; linarith)
        simp only [Function.uncurry]
        calc _ = ‖exp (-((p.2 : ℂ) / p.1))‖ *
              ‖exp (-(δ * (p.1 : ℂ)⁻¹)) * (p.1 : ℂ)⁻¹ ^ 2 * B (-(p.2 : ℂ))‖ := by
              rw [← norm_mul]; congr 1; ring
          _ ≤ 1 * _ := by gcongr
          _ = _ := one_mul _
    have sw := integral_integral_swap dbl
    have inner : ∀ s ∈ Ioc 0 s₀, ∫ t in Ioc 0 r, exp (-(s / t)) * B (-(s : ℂ)) *
        (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        e δ * (B (-(s : ℂ)) * exp (-(s : ℂ) * (r : ℂ)⁻¹) / (δ + s)) := by
      intro s hs
      have hs' : 0 < (δ + s).re := by simp only [add_re, ofReal_re]; linarith [hs.1]
      have := (integral_exp_div hr hs').2
      have q : (fun t : ℝ => exp (-(s / t)) * B (-(s : ℂ)) * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) =
          fun t : ℝ => B (-(s : ℂ)) * (exp (-((δ + s) * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
        funext t
        rw [show exp (-((δ + s) * (t : ℂ)⁻¹)) = exp (-(s / t)) * exp (-(δ * (t : ℂ)⁻¹)) by
          rw [← exp_add]; congr 1; ring]
        ring
      rw [q, integral_const_mul, this, show exp (-((δ + s) * (r : ℂ)⁻¹)) = e δ * exp (-(s : ℂ) * (r : ℂ)⁻¹) by
        simp only [e]; rw [← exp_add]; congr 1; ring]
      ring
    have e2 : ∫ t in Ioc 0 r, (∫ s in (0 : ℝ)..s₀, exp (-(s / t)) * B (-(s : ℂ))) *
        (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) = e δ * k δ - B δ * log δ := by
      have : e δ * k δ - B δ * log δ = e δ * ∫ s in Ioc 0 s₀,
          B (-(s : ℂ)) * exp (-(s : ℂ) * (r : ℂ)⁻¹) / (δ + s) := by
        rw [hk' δ hδ hre]
        have : e δ * exp (δ * (r : ℂ)⁻¹) = 1 := by simp only [e]; rw [← exp_add, neg_add_cancel, exp_zero]
        linear_combination (B δ * log δ) * this
      rw [this, ← integral_const_mul, ← setIntegral_congr_fun measurableSet_Ioc inner, ← sw]
      refine integral_congr_ae (Eventually.of_forall fun t => ?_)
      simp only
      rw [intervalIntegral.integral_of_le h0.le, ← integral_mul_const]
    have i2 : IntegrableOn (fun t : ℝ => (∫ s in (0 : ℝ)..s₀, exp (-(s / t)) * B (-(s : ℂ))) *
        (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) (Ioc 0 r) := by
      refine dbl.integral_prod_left.congr (Eventually.of_forall fun t => ?_)
      simp only [Function.uncurry]
      rw [intervalIntegral.integral_of_le h0.le, ← integral_mul_const]
    have i3 : IntegrableOn (fun t : ℝ => exp (-(s₀ / t)) * R t *
        ((t : ℂ)⁻¹ ^ 2 * exp (-δ * (t : ℂ)⁻¹))) (Ioc 0 r) := by
      have := integrable_moment mw mv iw (mem_ball_zero_iff.1 hδ) 2
      refine this.mono' (mw.mul ((mv.pow 2).mul (continuous_exp.comp_aestronglyMeasurable
        (mv.const_mul (-δ))))) (Eventually.of_forall fun t => ?_)
      rw [norm_mul, norm_mul ((t : ℂ)⁻¹ ^ 2), norm_pow]
      gcongr
      refine (norm_exp_le_exp_norm _).trans (Real.exp_le_exp.2 ?_)
      rw [norm_mul, norm_neg]
    have e4 : ∫ t in Ioc 0 r, φ t * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) =
        ∫ t in Ioc 0 r, (a₀ * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) -
          (∫ s in (0 : ℝ)..s₀, exp (-(s / t)) * B (-(s : ℂ))) *
            (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) -
          exp (-(s₀ / t)) * R t * ((t : ℂ)⁻¹ ^ 2 * exp (-δ * (t : ℂ)⁻¹))) := by
      refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
      rw [hφ t ht, neg_mul]; ring
    have i12 : IntegrableOn (fun t : ℝ => a₀ * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) -
          (∫ s in (0 : ℝ)..s₀, exp (-(s / t)) * B (-(s : ℂ))) *
            (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) (Ioc 0 r) := (i1.const_mul a₀).sub i2
    rw [e4, integral_sub i12 i3, integral_sub (i1.const_mul a₀) i2, e2, integral_const_mul, e1]
    have ds : dslope e 0 δ = (e δ - 1) / δ := by
      rw [dslope_of_ne _ hδ0, slope_def_field, sub_zero]; simp [e]
    simp only [ds, J]
    simp only [e]
    field_simp
    ring

end Complex.CauchyHeine
