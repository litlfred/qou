import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `normSq_coord`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `normSq_coord`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma normSq_coord (q : ℍ[ℝ]) : ‖q‖ ^ 2 = q.re ^ 2 + q.imI ^ 2 + q.imJ ^ 2 + q.imK ^ 2 := by
  rw [sq ‖q‖, ← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']

end QOU.TripleLinking
