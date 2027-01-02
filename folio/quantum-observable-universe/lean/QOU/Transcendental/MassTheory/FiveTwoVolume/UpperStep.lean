import QOU.Transcendental.MathlibExt.CyclicPoch.UpperShift
import QOU.Transcendental.MassTheory.FiveTwoVolume.Defs

/-!
# The functional equation of the summand on the two half planes

Archimedean step: T3 upper_lower_step
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex _root_.MathlibExt.CyclicPoch ComplexConjugate

/-- `upper (z + 1) = upper z · step (z + 1)` for `Im z > 0`, and the same for `lower` when `Im z < 0`. -/
theorem upper_lower_step {N : ℕ} (hN : N ≠ 0) (z : ℂ) :
    (0 < z.im → upper N (z + 1) = upper N z * step N (z + 1)) ∧ (z.im < 0 → lower N (z + 1) = lower N z * step N (z + 1)) := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have hNr : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have e2 : gauss N (z + 1) = gauss N z * -cexp (-(2 * Real.pi * I / N * (z + 1))) := by
    rw [gauss, gauss, show Real.pi * I * (z + 1) - 2 * Real.pi * I / N * ((z + 1) * (z + 1 + 1) / 2) =
      (Real.pi * I * z - 2 * Real.pi * I / N * (z * (z + 1) / 2)) + -(2 * Real.pi * I / N * (z + 1)) + Real.pi * I by ring, exp_add, exp_add,
      exp_pi_mul_I]; ring
  have key : ∀ w : ℂ, 0 < w.im → cexp (upperLog N (w + 1)) = cexp (upperLog N w) * (1 - cexp (2 * Real.pi * I / N * (w + 1))) := fun w hw => by
    rw [upperLog_add_one hN, exp_add, exp_log]
    intro h
    have : ‖cexp (2 * Real.pi * I / N * (w + 1))‖ < 1 := by
      rw [norm_exp, Real.exp_lt_one_iff, show 2 * Real.pi * I / N * (w + 1) = ((2 * Real.pi / N : ℝ) : ℂ) * (I * (w + 1)) by push_cast; ring,
        re_ofReal_mul]
      have : (I * (w + 1)).re = -w.im := by simp
      rw [this, mul_neg, neg_lt_zero]; positivity
    rw [← sub_eq_zero.1 h] at this
    simp at this
  have h3 : ∀ u : ℂ, cexp (3 * u) = cexp u ^ 3 := fun u => by rw [← exp_nat_mul]; norm_num
  refine ⟨fun hz => ?_, fun hz => ?_⟩
  · rw [upper, upper, h3, h3, key z hz, e2, step]; ring
  · have k := key (conj z) (by simpa using hz)
    have c2 : conj (2 : ℂ) = 2 := by rw [← ofReal_ofNat, conj_ofReal]
    have k2 : conj (cexp (upperLog N (conj (z + 1)))) = conj (cexp (upperLog N (conj z))) * (1 - cexp (-(2 * Real.pi * I / N * (z + 1)))) := by
      rw [map_add, map_one, k, map_mul, map_sub, map_one, ← exp_conj (2 * Real.pi * I / N * (conj z + 1))]
      congr 3; simp [c2]; ring
    have k3 : cexp (2 * Real.pi * I / N * (((z + 1) ^ 2 - (N - 1) * (z + 1)) / 2)) =
        cexp (2 * Real.pi * I / N * ((z ^ 2 - (N - 1) * z) / 2)) * -cexp (2 * Real.pi * I / N * (z + 1)) := by
      rw [show 2 * Real.pi * I / N * (((z + 1) ^ 2 - (N - 1) * (z + 1)) / 2) =
        2 * Real.pi * I / N * ((z ^ 2 - (N - 1) * z) / 2) + 2 * Real.pi * I / N * (z + 1) - Real.pi * I by field_simp; ring, exp_sub, exp_add,
        exp_pi_mul_I]; ring
    have k4 : cexp (2 * Real.pi * I / N * (z + 1)) * cexp (-(2 * Real.pi * I / N * (z + 1))) = 1 := by rw [← exp_add, add_neg_cancel, exp_zero]
    have k5 : -cexp (2 * Real.pi * I / N * (z + 1)) * (1 - cexp (-(2 * Real.pi * I / N * (z + 1)))) = 1 - cexp (2 * Real.pi * I / N * (z + 1)) := by
      linear_combination k4
    rw [lower, lower, k2, k3, e2, step, ← k5]; ring

end QOU.Mass.FiveTwoVolume
