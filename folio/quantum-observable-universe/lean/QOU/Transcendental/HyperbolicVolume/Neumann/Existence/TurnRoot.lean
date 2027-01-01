import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars

/-!
# A square root of the turning function in a cusp

The function `w = 1 - r exp (2 π i x)` on `ℝ × (0, ∞)` has its zeros at the points with `x ∈ ℤ` and `r = 1`. For `r > 1` its square root changes
the sign under `x ↦ x + 1`. So the frame that turns by the argument of `w` has a lift to `SL(2, ℂ)` that is equivariant with a sign.

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_turn_root
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

/-- **The square root of the turning function** `1 - r exp (2 π i x)` for `r > 1`, up to the positive factor `r`. -/
theorem exists_turn_root : ∃ u : ℝ × ℝ → ℂ, ContDiffOn ℝ (⊤ : ℕ∞) u {z | 1 < z.2} ∧
    (∀ x r : ℝ, 1 < r → r * u (x, r) ^ 2 = 1 - r * Complex.exp (2 * Real.pi * Complex.I * x)) ∧
    (∀ x r : ℝ, u (x + 1, r) = -u (x, r)) ∧ ∀ x r : ℝ, 1 < r → u (x, r) ≠ 0 := by
  let e : ℝ × ℝ → ℂ := fun z => Complex.exp (Real.pi * Complex.I * z.1)
  let q : ℝ × ℝ → ℂ := fun z => 1 - Complex.exp (-(2 * Real.pi * Complex.I * z.1)) / z.2
  have hre : ∀ z : ℝ × ℝ, 1 < z.2 → 0 < (q z).re := fun z hz => by
    have h0 : 0 < z.2 := one_pos.trans hz
    have h1 : ‖Complex.exp (-(2 * Real.pi * Complex.I * z.1)) / z.2‖ < 1 := by
      rw [norm_div, Complex.norm_real, Real.norm_of_nonneg h0.le,
        show -(2 * (Real.pi : ℂ) * Complex.I * z.1) = ((-(2 * Real.pi * z.1) : ℝ) : ℂ) * Complex.I by push_cast; ring,
        Complex.norm_exp_ofReal_mul_I]
      exact (div_lt_one h0).2 hz
    have h2 := (abs_le.1 (Complex.abs_re_le_norm (Complex.exp (-(2 * Real.pi * Complex.I * z.1)) / z.2))).2
    show 0 < (1 - _ : ℂ).re
    rw [Complex.sub_re, Complex.one_re]; linarith
  have hx : ContDiff ℝ (⊤ : ℕ∞) fun z : ℝ × ℝ => (z.1 : ℂ) := Complex.ofRealCLM.contDiff.comp contDiff_fst
  have hy : ContDiff ℝ (⊤ : ℕ∞) fun z : ℝ × ℝ => (z.2 : ℂ) := Complex.ofRealCLM.contDiff.comp contDiff_snd
  have hq : ContDiffOn ℝ (⊤ : ℕ∞) q {z | 1 < z.2} := fun z hz => by
    have h0 : (z.2 : ℂ) ≠ 0 := by exact_mod_cast (one_pos.trans hz).ne'
    have h1 : ContDiffAt ℝ (⊤ : ℕ∞) (fun z : ℝ × ℝ => 1 - Complex.exp (-(2 * Real.pi * Complex.I * z.1)) * (z.2 : ℂ)⁻¹) z :=
      contDiffAt_const.sub ((contDiff_const.mul hx).neg.cexp.contDiffAt.mul (hy.contDiffAt.inv h0))
    simp only [← div_eq_mul_inv] at h1
    exact h1.contDiffWithinAt
  refine ⟨fun z => Complex.I * e z * Complex.exp (Complex.log (q z) / 2), ?_, fun x r hr => ?_, fun x r => ?_, fun x r _ => ?_⟩
  · refine ((contDiff_const.mul (contDiff_const.mul hx).cexp).contDiffOn).mul (ContDiffOn.cexp (ContDiffOn.div_const ?_ 2))
    intro z hz
    have h1 : ContDiffAt ℝ (⊤ : ℕ∞) Complex.log (q z) := (Complex.contDiffAt_log (.inl (hre z hz))).restrict_scalars ℝ
    exact h1.comp_contDiffWithinAt z (hq z hz)
  · have hr0 : (r : ℂ) ≠ 0 := by exact_mod_cast (one_pos.trans hr).ne'
    have hq0 : q (x, r) ≠ 0 := fun h => (hre (x, r) hr).ne' (by rw [h, Complex.zero_re])
    have h1 : Complex.exp (Complex.log (q (x, r)) / 2) ^ 2 = q (x, r) := by
      rw [← Complex.exp_nat_mul, Nat.cast_ofNat, mul_div_cancel₀ _ (two_ne_zero' ℂ), Complex.exp_log hq0]
    have h2 : e (x, r) ^ 2 = Complex.exp (2 * Real.pi * Complex.I * x) := by
      show Complex.exp _ ^ 2 = _
      rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring
    have h3 : Complex.exp (2 * Real.pi * Complex.I * x) * Complex.exp (-(2 * Real.pi * Complex.I * x)) = 1 := by
      rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
    show (r : ℂ) * (Complex.I * e (x, r) * Complex.exp (Complex.log (q (x, r)) / 2)) ^ 2 = _
    rw [mul_pow, mul_pow, h1, h2, Complex.I_sq]
    show (r : ℂ) * (-1 * Complex.exp (2 * Real.pi * Complex.I * x) * (1 - Complex.exp (-(2 * Real.pi * Complex.I * x)) / r)) = _
    have h4 : (r : ℂ) * (Complex.exp (-(2 * Real.pi * Complex.I * x)) / r) = Complex.exp (-(2 * Real.pi * Complex.I * x)) := mul_div_cancel₀ _ hr0
    linear_combination Complex.exp (2 * Real.pi * Complex.I * x) * h4 + h3
  · have h1 : e (x + 1, r) = -e (x, r) := by
      show Complex.exp (Real.pi * Complex.I * ((x + 1 : ℝ) : ℂ)) = -Complex.exp (Real.pi * Complex.I * x)
      rw [Complex.ofReal_add, Complex.ofReal_one, mul_add, mul_one, Complex.exp_add, Complex.exp_pi_mul_I, mul_neg_one]
    have h2 : q (x + 1, r) = q (x, r) := by
      show 1 - Complex.exp (-(2 * Real.pi * Complex.I * ((x + 1 : ℝ) : ℂ))) / r = 1 - Complex.exp (-(2 * Real.pi * Complex.I * x)) / r
      rw [Complex.ofReal_add, Complex.ofReal_one, mul_add, mul_one, neg_add, Complex.exp_add, Complex.exp_neg (2 * Real.pi * Complex.I),
        Complex.exp_two_pi_mul_I, inv_one, mul_one]
    show Complex.I * e (x + 1, r) * _ = -(Complex.I * e (x, r) * _)
    rw [h1, h2]; ring
  · exact mul_ne_zero (mul_ne_zero Complex.I_ne_zero (Complex.exp_ne_zero _)) (Complex.exp_ne_zero _)

end QOU.HyperbolicVolume.Neumann
