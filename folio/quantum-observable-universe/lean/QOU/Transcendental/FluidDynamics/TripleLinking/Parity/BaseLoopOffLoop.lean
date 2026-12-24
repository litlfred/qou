import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs

/-!
# The comparison of two links is even: `offLoop`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `offLoop`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma BaseLoop.offLoop {X Y : ℝ → S3} {r : ℤ} {b : S3} {c : ℝ → S3} {p q : ℤ} (h : BaseLoop X Y b c) (hd : LoopDegs X Y r c p q) : OffLoop X Y r c p q :=
  ⟨h.per, h.off, hd⟩

end QOU.TripleLinking
