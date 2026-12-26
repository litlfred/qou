import QOU.Transcendental.MathlibExt.CompactSurface.DiscCover.ExistsDiscCover

/-!
# Finite covers of a compact Riemann surface by coordinate discs: `transition`

One step towards `exists_discCover`; see `DiscCover.lean`.

Archimedean step: T3 transition
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The change of coordinates is holomorphic. -/
theorem transition {e e' : OpenPartialHomeomorph X ℂ} (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ))
    (h' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {w : ℂ} (hw : w ∈ e.target)
    (hx : e.symm w ∈ e'.source) : DifferentiableAt ℂ (fun w => e' (e.symm w)) w :=
  mdifferentiableAt_iff_differentiableAt.1
    ((h'.mdifferentiableAt hx).comp w (h.mdifferentiableAt_symm hw))

end CompactSurface
