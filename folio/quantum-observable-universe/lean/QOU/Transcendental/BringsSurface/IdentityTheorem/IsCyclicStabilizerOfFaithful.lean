import QOU.Transcendental.BringsSurface.IdentityTheorem
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import Mathlib.Topology.Algebra.ConstMulAction
import QOU.Transcendental.BringsSurface.ChartStep.IsCyclicStabilizerOfChart

/-!
# `IdentityTheorem`, step 2 of 3: `isCyclic_stabilizer_of_faithful`

Split from `QOU.Transcendental.BringsSurface.IdentityTheorem` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isCyclic_stabilizer_of_faithful
-/


namespace QOU.RiemannSurface.IdentityTheorem

open Filter Topology Set Manifold
variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M]
variable {G : Type*} [Group G] [MulAction G M]


/-- **Point stabilisers of a finite faithful holomorphic action on a connected Riemann surface
are cyclic.** This is `ChartStep.isCyclic_stabilizer_of_chart` with its local-effectiveness
hypothesis `hloc` discharged by the identity theorem. The holomorphy in the chart `φ` at `p`
remains the chart step's own hypothesis. -/
theorem isCyclic_stabilizer_of_faithful [T2Space M] [ConnectedSpace M] [FaithfulSMul G M]
    [ContinuousConstSMul G M] [Finite G]
    (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x))
    (φ : OpenPartialHomeomorph M ℂ) (p : M) (hp : p ∈ φ.source) (hφp : φ p = 0)
    (hchart : ∀ g ∈ MulAction.stabilizer G p, ∀ᶠ z in 𝓝 (0 : ℂ),
      DifferentiableAt ℂ (fun z => φ (g • φ.symm z)) z) :
    IsCyclic (MulAction.stabilizer G p) :=
  ChartStep.isCyclic_stabilizer_of_chart φ p hp hφp hchart
    (fun g _ hg => local_effective_of_faithful hhol p g hg)


end QOU.RiemannSurface.IdentityTheorem
