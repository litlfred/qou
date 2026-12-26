import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.HasDegsEqOfIHtp

/-!
# The linking numbers of a loop as additive functions: `free`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `free`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The linking numbers do not change under homotopies of closed loops.** -/
theorem LoopDegs.free {X Y : ℝ → S3} (h : CurvePair X Y) {r p q p' q' : ℤ} {C : ℝ × ℝ → S3} (cC : Continuous C) (oC : ∀ q, C q ∈ Off X Y)
    (C1 : ∀ τ, C (τ, 1) = C (τ, 0)) (hp : LoopDegs X Y r (perL fun s => C (0, s)) p q) (hp' : LoopDegs X Y r (perL fun s => C (1, s)) p' q') :
    p = p' ∧ q = q' := by
  have c : Continuous fun q : ℝ × ℝ => C (q.1, Int.fract q.2) := by
    have c1 : Continuous (Function.uncurry fun (q : ℝ × ℝ) (t : ℝ) => C (q.1, t)) := cC.comp (f := fun z : (ℝ × ℝ) × ℝ => (z.1.1, z.2)) (by fun_prop)
    exact ContinuousOn.comp_fract (β := ℝ × ℝ) (s := fun q => q.2) (f := fun q t => C (q.1, t)) c1.continuousOn continuous_snd fun q => (C1 _).symm
  have := HasDegs.eq_of_iHtp hp hp' (iHtp_charQ h (C := fun q => C (q.1, Int.fract q.2)) c (fun τ s => by simp only [Int.fract_add_one]) fun _ => oC _)
  exact ⟨congrFun this 0, congrFun this 1⟩

end QOU.TripleLinking
