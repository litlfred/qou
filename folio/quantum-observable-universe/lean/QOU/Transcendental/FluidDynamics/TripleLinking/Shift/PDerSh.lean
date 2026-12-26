import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.ShAddSingle

/-!
# The cyclic permutation of the three coordinates: `pDer_sh`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Shift`.

Archimedean step: T2 `pDer_sh`

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma pDer_sh {G : E3 → ℍ[ℝ]} (h : ContDiff ℝ 1 G) (i : Fin 3) (x : E3) : pDer (fun x => G (sh x)) i x = pDer G (i + 1) (sh x) := by
  let L : E3 →L[ℝ] E3 := ContinuousLinearMap.pi fun i => ContinuousLinearMap.proj (i + 2)
  have d : HasFDerivAt sh L x := L.hasFDerivAt
  have e := (h.differentiable one_ne_zero (sh x)).hasFDerivAt.comp x d
  have s : L (Pi.single i 1) = Pi.single (i + 1) 1 := by
    have := sh_add_single 0 i
    rwa [zero_add, show sh 0 = 0 from rfl, zero_add] at this
  have e' : fderiv ℝ (fun x => G (sh x)) x = (fderiv ℝ G (sh x)).comp L := e.fderiv
  rw [pDer, pDer, e', ContinuousLinearMap.comp_apply, s]

end QOU.TripleLinking
