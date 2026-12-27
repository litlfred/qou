import QOU.Transcendental.MathlibExt.CompactSurface.DiscCover.Transition

/-!
# Finite covers of a compact Riemann surface by coordinate discs: `transition_eventually`

One step towards `exists_discCover`; see `DiscCover.lean`.

Archimedean step: T3 transition_eventually
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem transition_eventually {e e' : OpenPartialHomeomorph X ℂ} {w : ℂ}
    (hw : w ∈ e.target) (hx : e.symm w ∈ e'.source) :
    ∀ᶠ v in 𝓝 w, v ∈ e.target ∧ e.symm v ∈ e'.source :=
  (e.open_target.eventually_mem hw).and
    ((e.continuousAt_symm hw).eventually (e'.open_source.eventually_mem hx))

end CompactSurface
