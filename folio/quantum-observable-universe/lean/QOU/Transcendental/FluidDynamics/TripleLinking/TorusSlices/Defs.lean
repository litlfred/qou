import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Two maps of the 3-torus into the unit imaginary quaternions are homotopic. -/
def IHtp (G G' : E3 → ℍ[ℝ]) : Prop :=
  ∃ H : ℝ × E3 → ℍ[ℝ], Continuous H ∧ (∀ t, IsPer fun x => H (t, x)) ∧ (∀ q, IsUI (H q)) ∧ (∀ x, H (0, x) = G x) ∧ ∀ x, H (1, x) = G' x

/-- The continuous map `G` of the 3-torus into the 2-sphere has the degrees `p` on the coordinate tori. -/
def HasDegs (G : E3 → ℍ[ℝ]) (p : Fin 3 → ℤ) : Prop := ∃ g, SphMap g p ∧ IHtp G g

/-- The map that puts the coordinate `i` equal to `0`. -/
def zeroAt (i : Fin 3) (x : E3) : E3 := Function.update x i 0

end QOU.TripleLinking
