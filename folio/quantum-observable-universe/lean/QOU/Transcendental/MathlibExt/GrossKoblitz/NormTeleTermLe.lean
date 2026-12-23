import QOU.Transcendental.MathlibExt.GrossKoblitz.HasSumRising

/-!
# Gross–Koblitz formula: `norm_teleTerm_le`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_teleTerm_le
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- The terms of the two series of the telescoping: `s = 0, 1`. -/
noncomputable def teleTerm (p : ℕ) [Fact p.Prime] (a k : ℕ) (x : ℤ_[p]) (j : ℕ) : ℚ_[p] :=
  (-(p : ℚ_[p])) ^ j * (p : ℚ_[p]) ^ k * rising k (x + (j : ℤ_[p]))
    * ((dworkCoeff p (a + p * k + (p - 1) * j) : ℚ) : ℚ_[p])

theorem norm_teleTerm_le (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) (x : ℤ_[p]) (j : ℕ) :
    ‖teleTerm p a k x j‖
      ≤ (p : ℝ) ^ (2 * k + 2) * coeffBound (p := p) hp2 (a + p * k + (p - 1) * j) := by
  have h2 := hp.out.two_le
  have hp1 : (p : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hp.out.ne_zero
  have h1 : a + p * k + (p - 1) * j ≤ (p - 1) * (j + (2 * k + 2)) := by
    obtain ⟨q, rfl⟩ : ∃ q, p = q + 2 := ⟨p - 2, by omega⟩
    rw [show q + 2 - 1 = q + 1 by omega]; nlinarith [Nat.zero_le (q * k)]
  have h3 := norm_pow_mul_dworkCoeff_le hp2 h1
  have hr : ‖rising k (x + (j : ℤ_[p]))‖ ≤ 1 := by rw [rising, padic_norm_e_of_padicInt]; exact norm_le_one _
  have hq : ‖(p : ℚ_[p]) ^ k‖ ≤ 1 := by
    rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (by exact_mod_cast Padic.norm_int_le_one (p := p) p)
  rw [pow_add, mul_right_comm, norm_mul, norm_pow (p : ℚ_[p]) (2 * k + 2), Padic.norm_p] at h3
  have h4 : ‖(p : ℚ_[p]) ^ j * (dworkCoeff p (a + p * k + (p - 1) * j) : ℚ)‖
      ≤ (p : ℝ) ^ (2 * k + 2) * coeffBound (p := p) hp2 (a + p * k + (p - 1) * j) := by
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left h3 (by positivity))
    rw [mul_left_comm, ← mul_pow, mul_inv_cancel₀ hp1, one_pow, mul_one]
  refine le_trans ?_ h4
  rw [teleTerm, norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, norm_neg, ← norm_pow]
  refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
  rw [mul_assoc]
  exact mul_le_of_le_one_right (norm_nonneg _) (mul_le_one₀ hq (norm_nonneg _) hr)

end MoritaGamma
