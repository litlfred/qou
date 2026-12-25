import QOU.Transcendental.MathlibExt.FaddeevStateShift.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateShift.DslopeNeZero

/-!
# `FaddeevStateShift`, step 3 of 5: `regExtension_analyticAt`

One archimedean step per module; the overview is in `FaddeevStateShift.lean`.

Archimedean step: T2 regExtension_analyticAt
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- The regularised function is analytic in `(b, w)` in the strip. -/
theorem regExtension_analyticAt {b w : ℂ} (hb : 0 < b.re) (h0 : -b.re < w.re)
    (hw : |w.re| < b⁻¹.re) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => regExtension p.1 p.2) (b, w) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have ds : AnalyticAt ℂ (dslope exp 0) (2 * Real.pi * I * b * w) := by
    have : Differentiable ℂ (dslope exp 0) := fun x =>
      ((differentiableOn_dslope (univ_mem' fun _ => trivial)).2
        differentiable_exp.differentiableOn).differentiableAt univ_mem
    exact this.analyticAt _
  have hu : AnalyticAt ℂ (fun p : ℂ × ℂ => 2 * Real.pi * I * p.1 * p.2) (b, w) :=
    (analyticAt_const.mul analyticAt_fst).mul analyticAt_snd
  have hpole : ∀ m n : ℕ, (w + b) * b ≠ -(m + n * (b * b)) := by
    have hwb : (w + b).re = w.re + b.re := add_re _ _
    exact not_pole hb (by rw [hwb]; linarith) (by rw [hwb]; linarith [(abs_lt.1 hw).1])
      (by rw [hwb]; linarith)
  refine AnalyticAt.mul (AnalyticAt.comp' (g := fun q : ℂ × ℂ => extension q.2 q.1)
    (f := fun p : ℂ × ℂ => (p.2 + p.1, p.1)) (analyticAt_extension hb hpole)
    ((analyticAt_snd.add analyticAt_fst).prod analyticAt_fst)) (AnalyticAt.inv ?_ ?_)
  · exact ((analyticAt_const.mul analyticAt_fst).neg).mul (AnalyticAt.comp' (g := dslope exp 0)
      (f := fun p : ℂ × ℂ => 2 * Real.pi * I * p.1 * p.2) ds hu)
  · exact mul_ne_zero (neg_ne_zero.2 (mul_ne_zero two_pi_I_ne_zero hb0)) (dslope_ne_zero hb hw)

end Complex.Faddeev
