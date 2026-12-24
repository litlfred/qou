import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs

/-!
# The composition law for Pontryagin's invariant: `conjLoop_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `conjLoop_eq`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma LoopLift.conjLoop_eq {X Y : ℝ → S3} {b : S3} {c : ℝ → S3} (hc : PerCurve c) {a : Fin 3 → ℤ} {W : pathGroup (chB X Y b)} (h : LoopLift X Y b c a W) :
    conjLoop W.1 (chB X Y b) = charQ X Y c := funext fun x => by
  have hp : Function.Periodic c 1 := hc.per
  have e : c (Int.fract (x 2)) = c (x 2) := by rw [Int.fract]; simpa using hp.sub_int_mul_eq ⌊x 2⌋ (x := x 2)
  rw [conjLoop, closeUp, h.lift _ ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, mul_assoc, mul_star_self_of_norm (UQ.norm _), mul_one, e]
  rfl

end QOU.TripleLinking
