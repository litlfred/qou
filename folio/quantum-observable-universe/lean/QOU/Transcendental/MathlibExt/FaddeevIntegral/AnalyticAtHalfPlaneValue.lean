/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtStripValue
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtShear
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtFactor

/-!
# The half-plane function is jointly analytic for `Re w > 0`

Archimedean step: T3 `analyticAt_halfPlaneValue`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The half-plane function is jointly analytic for `Re w > 0`. -/
theorem analyticAt_halfPlaneValue (hb : 0 < b.re) (h0 : 0 < w.re) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => halfPlaneValue p.2 p.1) (w, b) := by
  have hV := inStripAfter_ceil hb h0
  generalize ⌈w.re / b.re⌉₊ - 1 = n at hV
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have a1 : AnalyticAt ℂ (fun p : ℂ × ℂ => shiftRight n p.2 p.1) (w, b) := by
    unfold shiftRight
    have h2 : AnalyticAt ℂ (fun p : ℂ × ℂ => stripValue p.2 p.1) (shear (-n) (w, b)) := by
      refine analyticAt_stripValue hb ?_ ?_
      · have := hV.1; simp; linarith
      · have := hV.2; simp at this ⊢; linarith
    have h3 : AnalyticAt ℂ ((fun p : ℂ × ℂ => stripValue p.2 p.1) ∘ shear (-n)) (w, b) := h2.comp (analyticAt_shear _ _)
    refine (h3.congr (Eventually.of_forall fun p => ?_)).mul (Finset.analyticAt_fun_prod _ fun j _ => ?_)
    · simp only [Function.comp, shear]; congr 1; ring
    · refine (analyticAt_factor (-(j + 1)) (w, b)).congr (Eventually.of_forall fun p => ?_)
      beta_reduce; congr 2; ring
  refine a1.congr ?_
  have t1 : ContinuousAt (fun p : ℂ × ℂ => p.1.re) (w, b) := (continuous_re.comp continuous_fst).continuousAt
  have t2 : ContinuousAt (fun p : ℂ × ℂ => p.2.re) (w, b) := (continuous_re.comp continuous_snd).continuousAt
  have t3 : ContinuousAt (fun p : ℂ × ℂ => p.2⁻¹.re) (w, b) :=
    continuous_re.continuousAt.comp (ContinuousAt.inv₀ continuousAt_snd hb0)
  have t4 : ContinuousAt (fun p : ℂ × ℂ => p.1.re - n * p.2.re) (w, b) := t1.sub (continuousAt_const.mul t2)
  filter_upwards [t1.eventually (lt_mem_nhds h0), t2.eventually (lt_mem_nhds hb),
    t4.eventually (lt_mem_nhds hV.1), t4.eventually_lt (t2.add t3) hV.2] with p a1 a2 a3 a4
  exact (halfPlaneValue_eq a2 a1 ⟨a3, a4⟩).symm

end Complex.Faddeev
