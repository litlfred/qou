import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TendstoChartPunctured
import Mathlib.Analysis.Meromorphic.Basic

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `dichotomy_of_meromorphic`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 dichotomy_of_meromorphic
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- **isolated zeros on a surface**: a function meromorphic in the charts is, near every point,
identically zero or nowhere zero on a punctured neighbourhood -/
theorem dichotomy_of_meromorphic {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] {f : M → ℂ}
    (hf : ∀ y, MeromorphicAt (inChart y f) (chartPoint y)) (y : M) :
    (Filter.Eventually (fun z => f z = 0) (𝓝[≠] y)) ∨ (Filter.Eventually (fun z => f z ≠ 0) (𝓝[≠] y)) := by
  have hs : (chartAt ℂ y).source ∈ 𝓝[≠] y :=
    nhdsWithin_le_nhds ((chartAt ℂ y).open_source.mem_nhds (mem_chart_source ℂ y))
  have back : ∀ᶠ z in 𝓝[≠] y, inChart y f (chartAt ℂ y z) = f z := by
    filter_upwards [hs] with z hz; simp only [inChart]; rw [(chartAt ℂ y).left_inv hz]
  rcases (hf y).eventually_eq_zero_or_eventually_ne_zero with h | h
  · left; filter_upwards [tendsto_chart_punctured y h, back] with z h1 h2; rwa [← h2]
  · right; filter_upwards [tendsto_chart_punctured y h, back] with z h1 h2; rwa [← h2]

end QOU.MassTheory.LiWangRegulatorPeriods
