import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup.IsUIEqCirc

/-!
# The group of paths of maps of the 2-torus into the 3-sphere: `comm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup`.

Archimedean step: T2 `comm`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The centralizer of a unit imaginary quaternion is commutative. -/
lemma IsUI.comm {g v w : ℍ[ℝ]} (h : IsUI g) (hv : v * g = g * v) (hw : w * g = g * w) : v * w = w * v := by
  rw [h.eq_circ hv]
  simp only [circ, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hw]

end QOU.TripleLinking
