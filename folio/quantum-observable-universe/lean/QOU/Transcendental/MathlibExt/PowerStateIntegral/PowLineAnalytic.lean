import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelBound
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAnalyticAt
import QOU.Transcendental.MathlibExt.AnalyticIntegral
import QOU.Transcendental.MathlibExt.FaddeevStateKernel

/-!
# The integral is analytic in both parameters

One step of `PowerStateIntegral.lean`.

Differentiation under the integral.

Archimedean step: T3 powLine_analyticAt
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The integral over a line is analytic in `(ζ, b)`. -/
theorem powLine_analyticAt {A D : ℕ} {h : ℝ} {b₀ ζ₀ : ℂ} (hb : 0 < b₀.re) (hg : GoodLine h b₀)
    (hζ : InStrip A D h b₀ ζ₀) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => powLine A D h p.2 p.1) (ζ₀, b₀) := by
  have hb0 : b₀ ≠ 0 := by rintro rfl; simp at hb
  obtain ⟨η, hη, C, hC⟩ := powKernel_bound hb0 hg hζ
  have hr : ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ₀, b₀), 0 < p.2.re :=
    (continuous_re.comp continuous_snd).continuousAt.eventually (lt_mem_nhds hb)
  have hp := (continuous_snd.tendsto (ζ₀, b₀)).eventually hg.2
  refine analyticAt_integral (F := fun p (y : ℝ) => powKernel A D p.2 p.1 (h + y * I)) ?_ ?_ hC
    ((RamanujanMaster.integrable_exp_neg_mul_abs hη).const_mul C)
  · filter_upwards [hr, hp] with p h1 h2
    refine Continuous.aestronglyMeasurable (continuous_iff_continuousAt.2 fun y => ?_)
    exact ContinuousAt.comp (g := fun q : ℂ × ℂ × ℂ => powKernel A D q.2.1 q.1 q.2.2)
      (f := fun y : ℝ => (p.1, p.2, (h + y * I : ℂ)))
      (powKernel_analyticAt h1 (h2 y)).continuousAt (by fun_prop)
  · filter_upwards [hr, hp] with p h1 h2 y
    exact AnalyticAt.fun_comp (g := fun q : ℂ × ℂ × ℂ => powKernel A D q.2.1 q.1 q.2.2)
      (f := fun p : ℂ × ℂ => (p.1, p.2, (h + y * I : ℂ))) (powKernel_analyticAt h1 (h2 y))
      (analyticAt_fst.prod (analyticAt_snd.prod analyticAt_const))

end Complex.Faddeev
