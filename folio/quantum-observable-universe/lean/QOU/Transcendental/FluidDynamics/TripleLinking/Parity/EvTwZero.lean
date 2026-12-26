import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.ExistsPairData
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.IsLoopInvEvenLoop
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.OffLoopBase

/-!
# The comparison of two links is even: `evTw_zero`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `evTw_zero`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- **Loops that are not linked with the two knots.** -/
theorem evTw_zero (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    {c c' : ℝ → S3} (hc : OffLoop X Y r c 0 0) (hc' : OffLoop X' Y' r c' 0 0) : EvTw D (charQ X Y c) (charQ X' Y' c') := by
  obtain ⟨P, Q, ζ, P', Q', ζ', hζ, hζ', _, _, _, _, i, j, -, -, -, -, -, -, law⟩ := exists_pair_data hD h h' hr hr' ⟨c 0, hc.off 0⟩ ⟨c' 0, hc'.off 0⟩
  exact ⟨_, by rw [zero_mul, zero_mul, add_zero, add_zero]; exact dvd_sub (hζ.even_loop hc.base) (hζ'.even_loop hc'.base), law hc.base hc'.base hc.degs hc'.degs⟩

end QOU.TripleLinking
