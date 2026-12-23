import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.WindSpec

/-!
# `LiWangRegulatorPeriods`, step 7 of 51: `steinbergMain_eq_inverted`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 steinbergMain_eq_inverted
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- The two expressions agree off the real axis. -/
theorem steinbergMain_eq_inverted {z b : ℂ} (hz : z.im ≠ 0) (hb : exp b = 1 - z) : steinbergMain z b =
    steinbergInverted z b := by
  have hw : z ∈ invDomain := mem_invDomain_iff.2 (Or.inr hz)
  have hz0 : z ≠ 0 := fun h => hz (by rw [h]; rfl)
  have h1 := invCombo_eq hw
  unfold invCombo at h1
  have h2 := log_one_sub_inv_add_log_neg hw
  have h3 := wind_spec hb
  obtain ⟨s, hs, hl⟩ : ∃ s : ℂ, s ^ 2 = 1 ∧ log (-z) = log z - s * (Real.pi * I) := by
    rcases lt_or_gt_of_ne hz with h | h
    · refine ⟨-1, by norm_num, ?_⟩
      rw [log, arg_neg_eq_arg_add_pi_of_im_neg h, norm_neg, log]; push_cast; ring
    · refine ⟨1, by norm_num, ?_⟩
      rw [log, arg_neg_eq_arg_sub_pi_of_im_pos h, norm_neg, log]; push_cast; ring
  unfold steinbergMain steinbergInverted
  generalize wind z b = n at *
  have h4 : z ^ (-n) = exp (-n * log z) := by
    rw [← Int.cast_neg, exp_int_mul, exp_log hz0]
  rw [h4, ← exp_add]; congr 1
  have hI : I ^ 2 = -1 := I_sq
  rw [div_add' _ _ _ two_pi_I_ne]; congr 1
  have h5 : cLiTwoExt z = -((Real.pi ^ 2 / 6 : ℝ) : ℂ) - cLiTwoExt z⁻¹ - log (-z) ^ 2 / 2 := by
    linear_combination h1
  rw [h5, h3, ← h2, hl]; push_cast
  linear_combination (Real.pi ^ 2 / 2 * s ^ 2 : ℂ) * hI * (-1) + (Real.pi ^ 2 / 2 : ℂ) * hs

end QOU.MassTheory.LiWangRegulatorPeriods
