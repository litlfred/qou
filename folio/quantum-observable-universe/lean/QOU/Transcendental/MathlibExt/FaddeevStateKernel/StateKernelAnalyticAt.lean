import QOU.Transcendental.MathlibExt.FaddeevStateKernel.Defs

/-!
# `FaddeevStateKernel`, step 6 of 7: `stateKernel_analyticAt`

One archimedean step per module; the overview is in `FaddeevStateKernel.lean`.

Archimedean step: T2 stateKernel_analyticAt
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- The kernel is analytic in `(ζ, b, w)` off the poles. -/
theorem stateKernel_analyticAt {b ζ w : ℂ} (hb : 0 < b.re)
    (hw : ∀ m n : ℕ, w * b ≠ -(m + n * (b * b))) :
    AnalyticAt ℂ (fun p : ℂ × ℂ × ℂ => stateKernel p.2.1 p.1 p.2.2) (ζ, b, w) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have aζ : AnalyticAt ℂ (fun p : ℂ × ℂ × ℂ => p.1) (ζ, b, w) := analyticAt_fst
  have ab : AnalyticAt ℂ (fun p : ℂ × ℂ × ℂ => p.2.1) (ζ, b, w) :=
    analyticAt_fst.fun_comp analyticAt_snd
  have aw : AnalyticAt ℂ (fun p : ℂ × ℂ × ℂ => p.2.2) (ζ, b, w) :=
    analyticAt_snd.fun_comp analyticAt_snd
  have aE : AnalyticAt ℂ (fun p : ℂ × ℂ × ℂ => extension p.2.1 p.2.2) (ζ, b, w) :=
    AnalyticAt.comp (g := fun q : ℂ × ℂ => extension q.2 q.1)
      (f := fun p : ℂ × ℂ × ℂ => (p.2.2, p.2.1)) (analyticAt_extension hb hw) (aw.prod ab)
  exact ((aE.pow 2).mul (analyticAt_const.mul
    ((aw.pow 2).sub ((ab.add (ab.inv hb0)).mul aw))).neg.cexp).mul
      ((analyticAt_const.mul aζ).mul aw).cexp

end Complex.Faddeev
