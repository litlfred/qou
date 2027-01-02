import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CorrectedPolylogConj

/-!
# `SingleValued`, `reflectedPolylog_inv`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 reflectedPolylog_inv
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- `f_c(1/z) = (-1)^{n+1} f_c(z)` for every `z ≠ 0`. -/
theorem reflectedPolylog_inv (n : ℕ) (c : ℕ → ℝ) {z : ℂ} (hz : z ≠ 0) :
    reflectedPolylog n c z⁻¹ = (-1) ^ (n + 1) * reflectedPolylog n c z := by
  have hp : 0 < ‖z‖ := norm_pos_iff.mpr hz
  have hs : ((-1 : ℝ) ^ (n + 1)) * (-1) ^ (n + 1) = 1 := by rw [← mul_pow]; simp
  rcases lt_trichotomy ‖z‖ 1 with h | h | h
  · have h' : ¬ ‖z⁻¹‖ ≤ 1 := by rw [norm_inv, not_le]; exact (one_lt_inv₀ hp).mpr h
    rw [reflectedPolylog, if_neg h', reflectedPolylog, if_pos h.le, inv_inv]
  · have : z⁻¹ = starRingEnd ℂ z := by
      rw [inv_def, normSq_eq_norm_sq, h]; simp
    rw [this, reflectedPolylog, reflectedPolylog, RCLike.norm_conj, if_pos h.le, if_pos h.le, correctedPolylog_conj]
  · have h' : ‖z⁻¹‖ ≤ 1 := by rw [norm_inv]; exact (inv_le_one₀ hp).mpr h.le
    rw [reflectedPolylog, if_pos h', reflectedPolylog, if_neg (not_le.mpr h), ← mul_assoc, hs, one_mul]

end Polylog
