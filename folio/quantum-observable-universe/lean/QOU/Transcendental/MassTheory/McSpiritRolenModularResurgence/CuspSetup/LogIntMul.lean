import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspAtRational
import QOU.Transcendental.MathlibExt.MedianSum.Flip

/-!
# The function `G(t) = f(-d/c + t)` and its second expansion: `log_int_mul`

A step of `CuspSetup`.

Archimedean step: T2 log_int_mul
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real
open MathlibExt.SLTwoEntries (det_eq)

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- `f(x + t)`. -/
noncomputable def HalfIntegralCuspForm.at (x : ℂ) (t : ℂ) : ℂ := F.f (x + t)

/-- `c^{-s}` on the side of the cut which the upper half-plane selects: `(ct)^{-s} = c^{-s} t^{-s}`
for `Im t > 0`. -/
noncomputable def cutPow (c : ℤ) (s : ℝ) : ℂ :=
  exp (-(s * (Real.log |(c : ℝ)| + if 0 < c then 0 else -(π * I))))

theorem log_int_mul {c : ℤ} (hc : c ≠ 0) {ζ : ℂ} (h0 : 0 < ζ.im) (h1 : ζ.im < π) :
    log (c * exp ζ) = Real.log |(c : ℝ)| + (if 0 < c then 0 else -(π * I)) + ζ := by
  have hc' : (0 : ℝ) < |(c : ℝ)| := abs_pos.2 (by exact_mod_cast hc)
  have e1 : (c : ℂ) * exp ζ =
      exp (Real.log |(c : ℝ)| + (if 0 < c then 0 else -(π * I)) + ζ) := by
    rw [exp_add, exp_add, ← ofReal_exp, Real.exp_log hc']
    split_ifs with h
    · have : (0 : ℝ) < c := by exact_mod_cast h
      rw [abs_of_pos this]; simp
    · have : (c : ℝ) < 0 := by exact_mod_cast lt_of_le_of_ne (not_lt.1 h) hc
      rw [abs_of_neg this, exp_neg, exp_pi_mul_I]; push_cast; ring
  rw [e1, log_exp] <;> split_ifs <;> simp <;> linarith

end QOU.MassTheory.McSpiritRolenModularResurgence
