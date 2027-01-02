import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.DiffTh2

/-!
# The modular invariant in theta nullvalues: `isInv_jInv`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isInv_jInv`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

theorem isInv_jInv : IsInv jInv where
  diff τ h := by
    have h2 := diff_th2 h
    have h3 := diff_th3 h
    have h4 := diff_th4 h
    refine DifferentiableAt.div ?_ ?_
      (pow_ne_zero 8 (mul_ne_zero (mul_ne_zero (theta_ne h).1 (theta_ne h).2.1) (theta_ne h).2.2))
    · exact (((h2.pow 8).add (h3.pow 8)).add (h4.pow 8)).pow 3 |>.const_mul 32
    · exact ((h2.mul h3).mul h4).pow 8
  add_one τ h := by
    have e2 : th2 (τ + 1) ^ 8 = th2 τ ^ 8 := by
      rw [(theta_add_one τ).1, mul_pow, ← Complex.exp_nat_mul,
        show ((8 : ℕ) : ℂ) * (π * I / 4) = 2 * π * I by push_cast; ring,
        Complex.exp_two_pi_mul_I, one_mul]
    simp only [jInv, mul_pow]
    rw [e2, (theta_add_one τ).2.1, (theta_add_one τ).2.2, add_right_comm, mul_right_comm]
  inv τ h := by
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    have hr : (1 / (-I * τ) ^ (1 / 2 : ℂ)) ^ 8 = 1 / τ ^ 4 := by
      rw [div_pow, sqrt_pow, one_pow]
    have e2 : th2 τ ^ 8 = 1 / τ ^ 4 * th4 (-1 / τ) ^ 8 := by rw [th2_inv h0, mul_pow, hr]
    have e3 : th3 τ ^ 8 = 1 / τ ^ 4 * th3 (-1 / τ) ^ 8 := by rw [th3_inv, mul_pow, hr]
    have e4 : th4 τ ^ 8 = 1 / τ ^ 4 * th2 (-1 / τ) ^ 8 := by rw [th4_inv, mul_pow, hr]
    have hs : (1 / τ ^ 4 : ℂ) ≠ 0 := one_div_ne_zero (pow_ne_zero 4 h0)
    simp only [jInv, mul_pow]
    rw [e2, e3, e4]
    generalize (1 / τ ^ 4 : ℂ) = s at hs
    generalize th2 (-1 / τ) ^ 8 = a
    generalize th3 (-1 / τ) ^ 8 = b
    generalize th4 (-1 / τ) ^ 8 = c
    rw [show 32 * (s * c + s * b + s * a) ^ 3 = s ^ 3 * (32 * (a + b + c) ^ 3) by ring,
      show s * c * (s * b) * (s * a) = s ^ 3 * (a * b * c) by ring,
      mul_div_mul_left _ _ (pow_ne_zero 3 hs)]

end

end MathlibExt.SingularModuli
