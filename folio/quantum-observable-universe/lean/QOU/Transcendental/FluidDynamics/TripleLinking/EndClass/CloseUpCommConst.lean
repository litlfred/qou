import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.IsDegreeStar

/-!
# The end of a lift determines the degrees of the loop: `closeUp_comm_const`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `closeUp_comm_const`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion commutatorElement

namespace QOU.TripleLinking

lemma closeUp_comm_const {f : E3 → ℍ[ℝ]} (hc : Continuous f) (hp : IsPer f) (h : ∀ x, IsUI (f x)) (W : pathGroup f) (b : Fin 3 → ℤ) (x : E3) :
    closeUp ⁅W, commPath (uMap_expMap b hc hp h) fun _ => circ_comm _ _ _⁆.1 x = expMap b (conjLoop W.1 f) x * star (expMap b f x) := by
  have hn : ‖closeUp W.1 x‖ = 1 := UQ.norm _
  show _ = circ _ _ (conjLoop W.1 f x) * _
  rw [conjLoop, ← conj_circ (mul_star_self_of_norm hn)]
  rfl

end QOU.TripleLinking
