import QOU.Observations.PhotonPolarisationCount
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ModeSlotMixed

/-!
# `FormCTwoLoopIndependence`: `gauge_line_slot`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`. The mode count is not
put in by hand: it is the rank of the transverse potentials on the contact space.

Archimedean step: T3 gauge_line_slot
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Observations.PhotonPolarisationCount

/-- **A Bose gauge field on the contact space gives `Δ`.** Take one Bose mode for each transverse
potential at a momentum `(E, a, b)` with `E ≠ 0` on the shell. The slot of that line is the value of
the conjecture. -/
theorem gauge_line_slot {q : ℝ} (hq : 1 ≤ q) {w E a b : ℝ} (hE : E ≠ 0)
    (hs : E ^ 2 = w ^ 2 * (a ^ 2 + b ^ 2)) :
    modeSlot (fun _ => (Module.finrank ℝ (contactTransverse w E a b) : ℤ)) q = deltaB3 q := by
  have h := modeSlot_mixed hq 1 0
  rw [finrank_contactTransverse (inv_mul_cancel₀ hE) hs]
  simpa using h

end QOU.Archimedean.FormCTwoLoopIndependence
