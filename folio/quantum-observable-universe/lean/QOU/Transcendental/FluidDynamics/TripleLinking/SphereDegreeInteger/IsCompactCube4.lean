import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `isCompact_cube4`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `isCompact_cube4`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

/-- The domain of the cone is contained in a compact set. -/
lemma isCompact_cube4 : ∃ C : Set E4, IsCompact C ∧ {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1} ⊆ C := by
  refine ⟨(EuclideanSpace.equiv (Fin 4) ℝ).toHomeomorph ⁻¹' Icc 0 1, (Homeomorph.isCompact_preimage _).2 isCompact_Icc, fun q hq => ⟨fun i => ?_, fun i => ?_⟩⟩
  · refine Fin.cases hq.1.1.le (fun j => hq.2.1 j) i
  · refine Fin.cases hq.1.2.le (fun j => hq.2.2 j) i

end QOU.TripleLinking
