import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.Defs

/-!
# Homotopies of maps into the 2-sphere lift to the 3-sphere: `rotTo_mul`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift`.

Archimedean step: T2 `rotTo_mul`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma rotTo_mul {u v : ℍ[ℝ]} (hu : u * u = -1) (hv : v * v = -1) : rotTo u v * u = v * rotTo u v := by
  rw [rotTo, nrmQ, smul_mul_assoc, mul_smul_comm, one_sub_mul hu hv]

end QOU.TripleLinking
