import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant.Defs

/-!
# The integer `ζ` of a loop in the complement of two curves: `conj_quot`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant`.

Archimedean step: T2 `conj_quot`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma LoopLift.conj_quot {X Y : ℝ → S3} {b : S3} {c c' : ℝ → S3} {a a' : Fin 3 → ℤ} {W W' : pathGroup (chB X Y b)} (hW : LoopLift X Y b c a W)
    (hc : PerCurve c) (hc' : PerCurve c') (hW' : LoopLift X Y b c' a' W') (x : E3) :
    closeUp (W * W'⁻¹).1 x * charQ X Y c' x = charQ X Y c x * closeUp (W * W'⁻¹).1 x := by
  have a1 := congrFun (hW.conjLoop_eq hc) x
  have a2 := congrFun (hW'.conjLoop_eq hc') x
  rw [conjLoop] at a1 a2
  rw [← a1, ← a2]
  show closeUp W.1 x * star (closeUp W'.1 x) * _ = _ * (closeUp W.1 x * star (closeUp W'.1 x))
  have s1 : star (closeUp W.1 x) * closeUp W.1 x = 1 := star_mul_self_of_norm (UQ.norm _)
  have s2 : star (closeUp W'.1 x) * closeUp W'.1 x = 1 := star_mul_self_of_norm (UQ.norm _)
  calc _ = closeUp W.1 x * (star (closeUp W'.1 x) * closeUp W'.1 x) * chB X Y b x * star (closeUp W'.1 x) := by noncomm_ring
    _ = closeUp W.1 x * chB X Y b x * (star (closeUp W.1 x) * closeUp W.1 x) * star (closeUp W'.1 x) := by rw [s1, s2]; noncomm_ring
    _ = _ := by noncomm_ring

end QOU.TripleLinking
