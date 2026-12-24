import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.ContDiffExpMap
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.ExpMapAdd
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.NormCirc
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.PerExpMap
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.SphDegExpMapSingle

/-!
# The degree of a map that commutes with a map into the 2-sphere: `sphDeg_expMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `sphDeg_expMap`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

/-- **The degree of `exp (2π (a·x) G)`** is `2 (a·p)`, where `p` are the degrees of `G` on the coordinate tori. -/
theorem sphDeg_expMap (h : SphMap G p) (a : Fin 3 → ℤ) : sphDeg (expMap a G) = 2 * ∑ i, (a i : ℝ) * p i := by
  have hn : ∀ a x, ‖expMap a G x‖ = 1 := fun a x => norm_circ (h.im x) (h.unit x) (cos_sq_add_sin_sq _)
  have hadd : ∀ a b, sphDeg (expMap (a + b) G) = sphDeg (expMap a G) + sphDeg (expMap b G) := fun a b => by
    rw [← sphDeg_mul (contDiff_expMap a h.smooth) (contDiff_expMap b h.smooth) (per_expMap a h.per) (per_expMap b h.per) (hn a) (hn b)]
    exact congrArg sphDeg (funext fun x => expMap_add h a b x)
  let D : (Fin 3 → ℤ) →+ ℝ := AddMonoidHom.mk' (fun a => sphDeg (expMap a G)) hadd
  have e : a = ∑ i, a i • (Pi.single i 1 : Fin 3 → ℤ) := by
    ext j; simp [Finset.sum_apply, Pi.single_apply]
  show D a = _
  rw [e, map_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_zsmul, ← e, zsmul_eq_mul, show D (Pi.single i 1) = 2 * p i from sphDeg_expMap_single h i]; ring

end QOU.TripleLinking
