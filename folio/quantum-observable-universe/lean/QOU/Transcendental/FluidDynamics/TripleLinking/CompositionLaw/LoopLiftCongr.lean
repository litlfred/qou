import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs

/-!
# The composition law for Pontryagin's invariant: `congr`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `congr`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma LoopLift.congr {X Y : ℝ → S3} {b : S3} {c c' : ℝ → S3} {a : Fin 3 → ℤ} {W : pathGroup (chB X Y b)} (h : LoopLift X Y b c a W)
    (e : ∀ t ∈ Icc (0 : ℝ) 1, c t = c' t) : LoopLift X Y b c' a W := ⟨h.start, h.stop, fun t ht x => e t ht ▸ h.lift t ht x, h.flat⟩

end QOU.TripleLinking
