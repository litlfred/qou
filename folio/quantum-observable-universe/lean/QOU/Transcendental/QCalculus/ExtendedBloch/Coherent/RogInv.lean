import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogShift
import QOU.Transcendental.QCalculus.ExtendedBloch.RogOfNotCut
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.InvComboEq
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.LogOneSubInvAddLogNeg

/-!
# The Rogers dilogarithm at `1/z`

For `z` that is not real, `R(1/z; -a, a + b) + R(z; a, b)` is `0` or `½ π²` modulo `π²`, by the sign in `exp a = ± z`.

Archimedean step: T3 rog_inv
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.MathlibExt

/-- **The inversion formula** on the cover. -/
theorem rog_inv {z a b : ℂ} (hz : z.im ≠ 0) (hl : IsLift (z, a, b)) {p : ℤ} (hp : exp (a - p * (Real.pi * I)) = z) :
    rog (z⁻¹, -a, b + a) = -rog (z, a, b) + cls (p * Real.pi ^ 2 / 2) := by
  have hz0 : z ≠ 0 := fun h => hz (by rw [h, zero_im])
  have hz1 : 1 - z ≠ 0 := fun h => hz (by rw [← sub_eq_zero.1 h, one_im])
  have hi : z⁻¹.im ≠ 0 := by
    rw [inv_im]
    exact div_ne_zero (neg_ne_zero.2 hz) (normSq_pos.2 hz0).ne'
  have hw : z ∈ invDomain := mem_invDomain_iff.2 (Or.inr hz)
  have h1 := invCombo_eq hw
  have h2 := log_one_sub_inv_add_log_neg hw
  unfold invCombo at h1
  obtain ⟨s, hs, hls⟩ : ∃ s : ℤ, (s = 1 ∨ s = -1) ∧ log (-z) = log z - s * (Real.pi * I) := by
    rcases lt_or_gt_of_ne hz with h | h
    · refine ⟨-1, Or.inr rfl, ?_⟩
      rw [log, arg_neg_eq_arg_add_pi_of_im_neg h, norm_neg, log]; push_cast; ring
    · refine ⟨1, Or.inl rfl, ?_⟩
      rw [log, arg_neg_eq_arg_sub_pi_of_im_pos h, norm_neg, log]; push_cast; ring
  have hl' := hl
  obtain ⟨-, -, ⟨p₀, hp₀⟩, q, hq⟩ := hl'
  simp only at hp₀ hq
  have e1 : exp (2 * a) = z ^ 2 := by
    rw [hp₀, mul_add, exp_add, show 2 * (p₀ * (Real.pi * I)) = p₀ * (2 * Real.pi * I) by ring, exp_int_mul_two_pi_mul_I, mul_one, two_mul, exp_add,
      exp_log hz0, sq]
  have e2 : exp (2 * -b) = (1 - z) ^ 2 := by
    rw [hq, show 2 * -(-log (1 - z) + q * (Real.pi * I)) = log (1 - z) + log (1 - z) + (-q : ℤ) * (2 * Real.pi * I) by push_cast; ring, exp_add,
      exp_int_mul_two_pi_mul_I, mul_one, exp_add, exp_log hz1, sq]
  have h3 : 1 - z⁻¹ ≠ 0 := fun h => hz1 (by rw [sub_eq_zero] at h ⊢; rw [← inv_inv z, ← h, inv_one])
  have hL : IsLift (z⁻¹, -a, b + a) := by
    refine isLift_of_exp (inv_ne_zero hz0) h3 ?_ ?_
    · rw [mul_neg, exp_neg, e1, inv_pow]
    · rw [show 2 * -(b + a) = 2 * -b - 2 * a by ring, exp_sub, e1, e2, ← div_pow]
      rw [← neg_sq ((1 - z) / z)]
      congr 1
      field_simp
      ring
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 (hp.trans (exp_log hz0).symm)
  have h4 : (Real.pi : ℂ) * I ≠ 0 := by simp [Real.pi_ne_zero]
  have hpn : (p₀ : ℂ) - p = 2 * n := by
    apply mul_right_cancel₀ h4
    linear_combination hn - hp₀
  rw [rog_of_notCut hl (Or.inl hz) (exp_log hz0), rog_of_notCut hL (Or.inl hi) (u := -log z) (by rw [exp_neg, exp_log hz0]), ← map_neg, ← map_add]
  have h5 : log (1 - z⁻¹) = log (1 - z) - log z + s * (Real.pi * I) := by linear_combination h2 - hls
  rw [hls] at h1
  rw [h5]
  have hI := pi_I_sq
  have hp0 : (p₀ : ℂ) = p + 2 * n := by linear_combination hpn
  rcases hs with rfl | rfl
  · refine cls_eq n ?_
    push_cast at h1 ⊢
    rw [hp₀, hq, hp0]
    linear_combination h1 + (-(1 : ℂ) / 2 - (p + 2 * n) / 2) * hI
  · refine cls_eq (-p - n) ?_
    push_cast at h1 ⊢
    rw [hp₀, hq, hp0]
    linear_combination h1 + (-(1 : ℂ) / 2 + (p + 2 * n) / 2) * hI

end ExtendedBloch
