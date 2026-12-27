import QOU.Transcendental.MathlibExt.Polylog.Sign.BlochRamakrishnanConj

/-!
# `Sign`, step 9 of 23: `blochRamakrishnan_inv`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 blochRamakrishnan_inv
-/

namespace Polylog
open Complex

/-- `D_m` changes sign under inversion. -/
theorem blochRamakrishnan_inv (m : ℕ) (z : ℂ) :
    blochRamakrishnan m z⁻¹ = -blochRamakrishnan m z := by
  rcases eq_or_ne z 0 with rfl | hz0
  · have : ramakrishnanL m 0 = 0 := by simp [ramakrishnanL, polylog]
    simp [blochRamakrishnan, this]
  have hp : 0 < ‖z‖ := norm_pos_iff.mpr hz0
  rcases lt_trichotomy ‖z‖ 1 with h | h | h
  · have h' : ¬ ‖z⁻¹‖ ≤ 1 := by rw [norm_inv, not_le]; exact (one_lt_inv₀ hp).mpr h
    rw [blochRamakrishnan, if_neg h', blochRamakrishnan, if_pos h.le, inv_inv]
  · have : z⁻¹ = starRingEnd ℂ z := by
      rw [inv_def, normSq_eq_norm_sq, h]; simp
    rw [this, blochRamakrishnan_conj]
  · have h' : ‖z⁻¹‖ ≤ 1 := by rw [norm_inv]; exact (inv_le_one₀ hp).mpr h.le
    rw [blochRamakrishnan, if_pos h', blochRamakrishnan, if_neg (not_le.mpr h), neg_neg]

end Polylog
