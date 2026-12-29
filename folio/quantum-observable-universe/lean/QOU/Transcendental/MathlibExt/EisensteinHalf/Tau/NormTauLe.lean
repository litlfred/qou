import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau.DifferentiableAtTau

/-!
# A double series over a quadrant: `norm_tau_le`

A step of `Tau`.

Archimedean step: T2 norm_tau_le
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem norm_tau_le {b : ℂ} (hb : 2 ≤ ‖b‖) : ‖tau b‖ ≤ 2 / ‖b‖ ^ 3 := by
  have hb0 : b ≠ 0 := norm_pos_iff.1 (by linarith)
  set w : ℂ := I / b with hw
  have hwn : ‖w‖ = ‖b‖⁻¹ := by rw [hw, norm_div, norm_I, one_div]
  have hw2 : ‖w‖ ≤ 1 / 2 := by rw [hwn, one_div]; exact inv_anti₀ two_pos hb
  have hw1 : 1 / 2 ≤ ‖1 + w‖ := by
    have := norm_sub_norm_le (1 : ℂ) (-w)
    rw [norm_one, norm_neg, sub_neg_eq_add] at this; linarith
  have h1w : 1 + w ≠ 0 := norm_pos_iff.1 (by linarith)
  have e1 : I / (2 * b) = w / 2 := by rw [hw]; field_simp
  have e2 : I / (2 * (b + I)) = w / (1 + w) / 2 := by
    have : 1 + w = (b + I) / b := by rw [hw]; field_simp
    have h2 : b + I ≠ 0 := fun h => h1w (by rw [this, h, zero_div])
    rw [this, hw]; field_simp
  have h3 := norm_log_sub_logTaylor_le 2 (z := w) (by linarith)
  have h4 : logTaylor (2 + 1) w = w - w ^ 2 / 2 := by
    simp [logTaylor, Finset.sum_range_succ]; ring
  rw [h4] at h3
  have e3 : tau b = w ^ 3 / (1 + w) / 2 - (log (1 + w) - (w - w ^ 2 / 2)) := by
    rw [tau, e1, e2, ← hw]; field_simp; ring
  have h5 : ‖w ^ 3 / (1 + w) / 2‖ ≤ ‖w‖ ^ 3 := by
    rw [norm_div, norm_div, norm_pow, Complex.norm_ofNat, div_div, div_le_iff₀ (by linarith)]
    nlinarith [pow_nonneg (norm_nonneg w) 3]
  have h6 : ‖w‖ ^ (2 + 1) * (1 - ‖w‖)⁻¹ / ((2 : ℕ) + 1) ≤ ‖w‖ ^ 3 := by
    have : (1 - ‖w‖)⁻¹ ≤ 2 := by
      rw [inv_le_comm₀ (by linarith) two_pos]; linarith
    push_cast
    rw [div_le_iff₀ (by norm_num)]
    nlinarith [pow_nonneg (norm_nonneg w) 3]
  rw [e3]
  refine (norm_sub_le _ _).trans ((add_le_add h5 (h3.trans h6)).trans (le_of_eq ?_))
  rw [hwn]; field_simp; norm_num

end MathlibExt.EisensteinHalf
