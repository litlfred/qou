import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass

/-!
# Pontryagin's invariant of three-component links: `contDiffAt_nrm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `contDiffAt_nrm`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma contDiffAt_nrm {v : E3} (h : v ≠ 0) : ContDiffAt ℝ 1 nrm v :=
  (contDiffAt_norm ℝ (E := EuclideanSpace ℝ (Fin 3)) (x := (EuclideanSpace.equiv (Fin 3) ℝ).symm v) (by simpa using h)).comp v
    ((EuclideanSpace.equiv (Fin 3) ℝ).symm.contDiff.contDiffAt)

end QOU.TripleLinking
