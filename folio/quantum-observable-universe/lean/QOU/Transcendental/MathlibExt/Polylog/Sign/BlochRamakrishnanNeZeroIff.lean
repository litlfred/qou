import QOU.Transcendental.MathlibExt.Polylog.Sign.BlochRamakrishnanPos

/-!
# `Sign`, step 11 of 23: `blochRamakrishnan_ne_zero_iff`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 blochRamakrishnan_ne_zero_iff
-/

namespace Polylog
open Complex

/-- **`D_m(z) ≠ 0` exactly off the real line.** -/
theorem blochRamakrishnan_ne_zero_iff {m : ℕ} (hm : 2 ≤ m) (z : ℂ) :
    blochRamakrishnan m z ≠ 0 ↔ z.im ≠ 0 := by
  constructor
  · intro h h0
    have : starRingEnd ℂ z = z := conj_eq_iff_im.mpr h0
    have h2 := blochRamakrishnan_conj m z
    rw [this] at h2
    exact h (by linarith)
  · intro h
    rcases h.lt_or_gt with h | h
    · have := blochRamakrishnan_pos hm (z := starRingEnd ℂ z) (by simpa using h)
      rw [blochRamakrishnan_conj] at this
      exact (by linarith : blochRamakrishnan m z < 0).ne
    · exact (blochRamakrishnan_pos hm h).ne'

end Polylog
