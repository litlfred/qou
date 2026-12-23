import QOU.Transcendental.MathlibExt.GrossKoblitz.TeleEqSum

/-!
# Gross–Koblitz formula: `norm_teleTerm_pow_le`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_teleTerm_pow_le
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- At the levels `k = p^e` the terms are small. -/
theorem norm_teleTerm_pow_le (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (e : ℕ) (x : ℤ_[p]) (j : ℕ) :
    ‖teleTerm p a (p ^ e) x j‖
      ≤ (p : ℝ) ^ 2 * coeffBound (p := p) hp2 (a + p * p ^ e + (p - 1) * j) := by
  have hp1 : (p : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hp.out.ne_zero
  have hpos : 0 < p ^ e := pow_pos hp.out.pos e
  set v := padicValNat p (p ^ e).factorial with hv
  have h1 : a + p * p ^ e + (p - 1) * j ≤ (p - 1) * (j + p ^ e + v + 2) := by
    have h2 := padicValNat_factorial_pow (p := p) e
    have h3 : (p - 1) * p ^ e + p ^ e = p * p ^ e := by
      rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel hp.out.one_lt.le]
    have := hp.out.two_le
    rw [← hv] at h2
    rw [mul_add, mul_add, mul_add, h2]; omega
  have h3 := norm_pow_mul_dworkCoeff_le hp2 h1
  rw [pow_add, mul_right_comm, norm_mul, norm_pow (p : ℚ_[p]) 2, Padic.norm_p] at h3
  have h4 : ‖(p : ℚ_[p]) ^ (j + p ^ e + v) * (dworkCoeff p (a + p * p ^ e + (p - 1) * j) : ℚ)‖
      ≤ (p : ℝ) ^ 2 * coeffBound (p := p) hp2 (a + p * p ^ e + (p - 1) * j) := by
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left h3 (by positivity))
    rw [mul_left_comm, ← mul_pow, mul_inv_cancel₀ hp1, one_pow, mul_one]
  refine le_trans ?_ h4
  rw [teleTerm, norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, norm_neg, pow_add, pow_add, norm_mul,
    norm_mul, norm_pow (p : ℚ_[p]) j, norm_pow _ v, hv, ← norm_factorial]
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (norm_rising_le _ _)
    (mul_nonneg (pow_nonneg (norm_nonneg _) _) (norm_nonneg _)))
    (norm_nonneg _)

end MoritaGamma
