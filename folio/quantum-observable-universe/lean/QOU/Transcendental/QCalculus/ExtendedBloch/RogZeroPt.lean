import QOU.Transcendental.QCalculus.ExtendedBloch.RogShiftZeroPt

/-!
# The five-term relation over the upper half plane, and its lifts: `rog_zeroPt`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem rog_zeroPt {z : ℂ} (hz : z ∈ rogersDomain) :
    rog (zeroPt z) = cls (cRogersL z - (Real.pi : ℂ) ^ 2 / 6) := by
  have h := rog_shift_zeroPt hz 0 0
  simpa [shiftPt] using h

end ExtendedBloch
