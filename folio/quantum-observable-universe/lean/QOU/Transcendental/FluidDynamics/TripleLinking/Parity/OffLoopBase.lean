import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs

/-!
# The comparison of two links is even: `base`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `base`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma OffLoop.base {X Y : ℝ → S3} {r : ℤ} {c : ℝ → S3} {p q : ℤ} (h : OffLoop X Y r c p q) : BaseLoop X Y (c 0) c := ⟨h.per, h.off, rfl⟩

end QOU.TripleLinking
