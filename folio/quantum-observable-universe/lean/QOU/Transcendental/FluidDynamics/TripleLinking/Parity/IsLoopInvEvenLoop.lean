import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwEven

/-!
# The comparison of two links is even: `even_loop`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `even_loop`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma IsLoopInv.even_loop {X Y : ℝ → S3} {r : ℤ} {b : Off X Y} {P Q : PathHom (Off X Y) ℤ} {ζ : (ℝ → S3) → ℤ} (h : IsLoopInv X Y r D b P Q ζ)
    {c : ℝ → S3} (hc : BaseLoop X Y b c) : 2 ∣ ζ c := by
  have := h.even (pathOf hc); rwa [pLoop_pathOf] at this

end QOU.TripleLinking
