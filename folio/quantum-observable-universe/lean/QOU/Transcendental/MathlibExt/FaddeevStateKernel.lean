import QOU.Transcendental.MathlibExt.FaddeevStateKernel.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateKernel.StateKernelBound
import QOU.Transcendental.MathlibExt.FaddeevStateKernel.StateKernelAnalyticAt
import QOU.Transcendental.MathlibExt.FaddeevStateKernel.GoodLineRight
import QOU.Transcendental.MathlibExt.FaddeevStateKernel.GoodLineLeft

/-!
# The state integral of the figure-eight knot on a vertical line

-- Ref: [garoufalidis-wheeler-modular] §5.5, eqs. (245)–(249).

`stateKernel b ζ w = extension b w ² · exp(−πi (w² − Qw)) · exp(2πi ζ w)`, `Q = b + b⁻¹`, and
`lineState h b ζ` is its integral over `Re w = h`. The integral is analytic in `(ζ, b)` where
`|Re ζ| < Re Q / 2 − h`, for a line to the right of the poles (`h > 0`) or between the pole `0` and
the next ones (`−min(Re b, Re b⁻¹) < h < 0`).

*Why.* `extension` is bounded on the upper half of the line and at most a constant times the
Gaussian on the lower half. In both halves the kernel is then at most a constant times
`exp(−π (Re Q − 2h ± 2 Re ζ) |Im w|)`.

Archimedean step: T3 analyticAt_lineState
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- **The state integral on a good line is analytic** in `(ζ, b)` for `|Re ζ| < Re Q / 2 − h`. -/
theorem analyticAt_lineState {h : ℝ} {b₀ ζ₀ : ℂ} (hb : 0 < b₀.re) (hg : GoodLine h b₀)
    (hζ : |ζ₀.re| < (b₀ + b₀⁻¹).re / 2 - h) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => lineState h p.2 p.1) (ζ₀, b₀) := by
  have hb0 : b₀ ≠ 0 := by rintro rfl; simp at hb
  obtain ⟨η, hη, C, hC⟩ := stateKernel_bound hb0 hg hζ
  have hr : ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ₀, b₀), 0 < p.2.re :=
    (continuous_re.comp continuous_snd).continuousAt.eventually (lt_mem_nhds hb)
  have hp := (continuous_snd.tendsto (ζ₀, b₀)).eventually hg.2
  refine analyticAt_integral (F := fun p (y : ℝ) => stateKernel p.2 p.1 (h + y * I)) ?_ ?_ hC
    ((RamanujanMaster.integrable_exp_neg_mul_abs hη).const_mul C)
  · filter_upwards [hr, hp] with p h1 h2
    refine Continuous.aestronglyMeasurable (continuous_iff_continuousAt.2 fun y => ?_)
    exact ContinuousAt.comp (g := fun q : ℂ × ℂ × ℂ => stateKernel q.2.1 q.1 q.2.2)
      (f := fun y : ℝ => (p.1, p.2, (h + y * I : ℂ)))
      (stateKernel_analyticAt h1 (h2 y)).continuousAt (by fun_prop)
  · filter_upwards [hr, hp] with p h1 h2 y
    exact AnalyticAt.comp' (g := fun q : ℂ × ℂ × ℂ => stateKernel q.2.1 q.1 q.2.2)
      (f := fun p : ℂ × ℂ => (p.1, p.2, (h + y * I : ℂ))) (stateKernel_analyticAt h1 (h2 y))
      (analyticAt_fst.prod (analyticAt_snd.prod analyticAt_const))

end Complex.Faddeev
