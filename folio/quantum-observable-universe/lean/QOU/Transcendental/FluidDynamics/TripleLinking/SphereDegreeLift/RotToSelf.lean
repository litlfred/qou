import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.Defs

/-!
# Homotopies of maps into the 2-sphere lift to the 3-sphere: `rotTo_self`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift`.

Archimedean step: T2 `rotTo_self`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma rotTo_self {u : ℍ[ℝ]} (hu : u * u = -1) : rotTo u u = 1 := by
  have e : (1 : ℍ[ℝ]) - u * u = (2 : ℝ) • 1 := by rw [hu, sub_neg_eq_add, two_smul]
  rw [rotTo, e, nrmQ, norm_smul, norm_one, smul_smul]; simp

end QOU.TripleLinking
