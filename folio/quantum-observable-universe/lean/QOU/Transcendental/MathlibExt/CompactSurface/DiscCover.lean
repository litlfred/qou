import QOU.Transcendental.MathlibExt.CompactSurface.DiscCover.ExtEventually

/-!
# Finite covers of a compact Riemann surface by coordinate discs

`exists_discCover`: a compact Riemann surface has a finite cover by discs of radius `1/2`, each
contained in a coordinate disc of radius `4`, and one of the discs has its centre at a given point.
`ext e φ` extends a function on a coordinate disc by zero.

Archimedean step: T3 ext_contDiffAt
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology Metric
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- A smooth function with support in a disc extends smoothly. -/
theorem ext_contDiffAt [T2Space X] {e e' : OpenPartialHomeomorph X ℂ}
    (h : e.MDifferentiable 𝓘(ℂ) 𝓘(ℂ)) (h' : e'.MDifferentiable 𝓘(ℂ) 𝓘(ℂ))
    (hb : closedBall 0 4 ⊆ e'.target) {φ : ℂ → ℂ} (hφ : ContDiff ℝ 2 φ) {r : ℝ} (hr : r ≤ 4)
    (h0 : ∀ w, r < ‖w‖ → φ w = 0) {w : ℂ} (hw : w ∈ e.target) :
    ContDiffAt ℝ 2 (fun w => ext e' φ (e.symm w)) w := by
  by_cases hx : e.symm w ∈ e'.source
  · refine (hφ.contDiffAt.comp w (transition_contDiffAt h h' hw hx)).congr_of_eventuallyEq ?_
    filter_upwards [transition_eventually hw hx] with v hv
    exact ext_of_mem hv.2
  · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
    have h1 := ext_eventually hb hr (x := e.symm w) fun h => absurd h hx
    filter_upwards [(e.continuousAt_symm hw).eventually h1] with v hv
    by_cases hv' : e.symm v ∈ e'.source
    · rw [ext_of_mem hv', h0 _ (hv hv')]
    · exact ext_of_notMem hv'

end CompactSurface
