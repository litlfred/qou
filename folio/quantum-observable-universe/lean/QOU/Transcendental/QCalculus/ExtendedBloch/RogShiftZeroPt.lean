import QOU.Transcendental.QCalculus.ExtendedBloch.OverFTZeroLift

/-!
# The five-term relation over the upper half plane, and its lifts: `rog_shift_zeroPt`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The value at `(z; p, q)`, for `z` off both cuts. -/
theorem rog_shift_zeroPt {z : ℂ} (hz : z ∈ rogersDomain) (p q : ℤ) :
    rog (shiftPt p q (zeroPt z)) = cls (cRogersL z
      + Real.pi * I / 2 * (p * log (1 - z) + q * log z) - (Real.pi : ℂ) ^ 2 / 6) := by
  unfold rog
  rw [if_pos (show (shiftPt p q (zeroPt z)).1 ∈ notCut from hz.2)]
  congr 1
  simp only [shiftPt, zeroPt, cRogersL]
  ring

end ExtendedBloch
