import QOU.Transcendental.MathlibExt.CompactSurface.DiscCover.TransitionEventually

/-!
# Finite covers of a compact Riemann surface by coordinate discs: `transition_contDiffAt`

One step towards `exists_discCover`; see `DiscCover.lean`.

Archimedean step: T3 transition_contDiffAt
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- Hence it is smooth over `ℝ`. -/
theorem transition_contDiffAt {e e' : OpenPartialHomeomorph X ℂ}
    (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) (h' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {w : ℂ}
    (hw : w ∈ e.target) (hx : e.symm w ∈ e'.source) :
    ContDiffAt ℝ 2 (fun w => e' (e.symm w)) w := by
  have h1 : AnalyticAt ℂ (fun w => e' (e.symm w)) w := by
    rw [Complex.analyticAt_iff_eventually_differentiableAt]
    filter_upwards [transition_eventually hw hx] with v hv
    exact transition h h' hv.1 hv.2
  exact (h1.contDiffAt (n := 2)).restrict_scalars ℝ

end CompactSurface
