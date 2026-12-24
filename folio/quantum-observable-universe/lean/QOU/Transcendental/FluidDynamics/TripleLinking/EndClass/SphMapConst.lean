import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs

/-!
# The end of a lift determines the degrees of the loop: `sphMap_const`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `sphMap_const`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A constant map has the degrees `0`. -/
lemma sphMap_const {g : ℍ[ℝ]} (h : IsUI g) : SphMap (fun _ => g) 0 :=
  ⟨contDiff_const, fun _ _ => rfl, fun _ => h.unit, fun _ => h.im, fun i s => by
    simp only [sliceInt, pDer_const_eq (c := g) (fun _ => rfl)]; simp [vol3]⟩

end QOU.TripleLinking
