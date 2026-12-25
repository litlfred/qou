import QOU.Transcendental.MathlibExt.CompactSurface.Correction.ExistsCutoff

/-!
# Solving `∂̄ u = Ω` up to an integral operator: `dzbar_transition`

One step towards `exists_dbar`; see `Correction.lean`.

Archimedean step: T3 dzbar_transition
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric Dolbeault
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] {ι : Type*} [Fintype ι]

/-- The derivatives `∂̄v` in two coordinates. -/
theorem dzbar_transition {e e' : OpenPartialHomeomorph X ℂ} (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ))
    (h' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) {w : ℂ} (hw : w ∈ e.target) (hx : e.symm w ∈ e'.source)
    {v : X → ℂ} (hv : DifferentiableAt ℝ (fun z => v (e'.symm z)) (e' (e.symm w))) :
    dzbar (fun w => v (e.symm w)) w = dzbar (fun z => v (e'.symm z)) (e' (e.symm w)) *
      (starRingEnd ℂ) (deriv (fun w => e' (e.symm w)) w) := by
  rw [← dzbar_comp_holo hv (transition h h' hw hx).hasDerivAt]
  refine dzbar_congr ?_
  filter_upwards [transition_eventually hw hx] with y hy
  rw [e'.left_inv hy.2]

end CompactSurface
