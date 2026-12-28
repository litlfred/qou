/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousContour
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyNear
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyIntegrable
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousExpInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyExpInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyExpInvDiv
import Mathlib.Analysis.Calculus.ParametricIntegral

/-!
# Differentiation in `w` cancels the factor `1/t`

Archimedean step: T3 `hasDerivAt_singleIntegral`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a w : ℂ}

/-- Differentiation in `w` cancels the factor `1/t`. -/
theorem hasDerivAt_singleIntegral (hg : LineBelow c a) (h0 : 0 < w.re) (h1 : w.re < a.re) :
    HasDerivAt (singleIntegral c a) (∫ x, exp (w * contour c x) * expInv a (contour c x)) w := by
  obtain ⟨ε, hε, C, hC⟩ := (kernelFamily_expInv hg).near c h0 h1
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 hC
  have hin : ∀ z ∈ ball w r, (z, a) ∈ ball (w, a) r := fun z hz => by
    rw [mem_ball, Prod.dist_eq]; simpa using hz
  have hl := continuous_contour c
  have hli : Continuous fun x => (contour c x)⁻¹ := hl.inv₀ (contour_ne_zero hg.1)
  have hE := continuous_expInv hg
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := fun z x => exp (z * contour c x) * (expInv a (contour c x) * (contour c x)⁻¹))
    (F' := fun z x => exp (z * contour c x) * expInv a (contour c x))
    (bound := fun x => C * Real.exp (-(ε * |x|))) (ball_mem_nhds _ hr)
    (Eventually.of_forall fun z => Continuous.aestronglyMeasurable (by fun_prop))
    ((kernelFamily_expInv_div hg).integrable c h0 h1) (Continuous.aestronglyMeasurable (by fun_prop))
    (Eventually.of_forall fun x z hz => (hrU (hin z hz)).2.2 x)
    ((RamanujanMaster.integrable_exp_neg_mul_abs hε).const_mul C)
    (Eventually.of_forall fun x z _ => ?_)).2
  have h2 : HasDerivAt (fun z => exp (z * contour c x)) (exp (z * contour c x) * (1 * contour c x)) z :=
    ((hasDerivAt_id z).mul_const (contour c x)).cexp
  refine (h2.mul_const (expInv a (contour c x) * (contour c x)⁻¹)).congr_deriv ?_
  have := contour_ne_zero hg.1 x
  field_simp

end Complex.Faddeev
