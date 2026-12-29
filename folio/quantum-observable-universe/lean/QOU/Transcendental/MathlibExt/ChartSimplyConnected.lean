import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.OpenPartialHomeomorph.IsImage

/-!
# The source of a chart onto a vector space is simply connected

Archimedean step: T3 `simplyConnectedSpace_source`
-/

/-- **The source of a chart onto a real vector space is simply connected.** -/
theorem simplyConnectedSpace_source {X E : Type*} [TopologicalSpace X] [AddCommGroup E]
    [Module ℝ E] [TopologicalSpace E] [ContinuousAdd E] [ContinuousSMul ℝ E]
    (φ : OpenPartialHomeomorph X E) (h : φ.target = Set.univ) : SimplyConnectedSpace φ.source := by
  have e : φ.source ≃ₜ E :=
    φ.toHomeomorphSourceTarget.trans ((Homeomorph.setCongr h).trans (Homeomorph.Set.univ E))
  have := RealTopologicalVectorSpace.contractibleSpace (E := E)
  have : ContractibleSpace φ.source := e.contractibleSpace
  infer_instance
