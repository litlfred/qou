import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.Zeta5PowFive
import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.GaussSum5Reduced
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import QOU.BringsSurface.zeta5_residue_monodromy

/-!
# `Zeta5ResidueMonodromyReal`, step 4 of 9: `zeta5_add_inv`

Split from `QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zeta5_add_inv
-/

set_option autoImplicit false
namespace QOU.HyperellipticQuintic

lemma zeta5_add_inv : zeta5 + zeta5 ^ 4 = 2 * (Real.cos (2 * Real.pi / 5) : ℂ) := by
  have h_nz : zeta5 ≠ 0 := by
    intro h
    have h_pow : zeta5 ^ 5 = 0 := by rw [h]; ring
    rw [zeta5_pow_five] at h_pow
    exact one_ne_zero h_pow
  have h_inv : zeta5 ^ 4 = zeta5⁻¹ := by
    calc zeta5 ^ 4 = zeta5 ^ 4 * (zeta5 * zeta5⁻¹) := by rw [mul_inv_cancel₀ h_nz, mul_one]
      _ = (zeta5 ^ 4 * zeta5) * zeta5⁻¹ := by ring
      _ = zeta5 ^ 5 * zeta5⁻¹ := by ring_nf
      _ = 1 * zeta5⁻¹ := by rw [zeta5_pow_five]
      _ = zeta5⁻¹ := by ring
  rw [h_inv, zeta5]
  have h_arg : 2 * Real.pi * Complex.I / 5 = (2 * Real.pi / 5 : ℝ) * Complex.I := by
    push_cast; ring
  rw [h_arg, ← Complex.exp_neg]
  have h_arg_neg : -((2 * Real.pi / 5 : ℝ) * Complex.I) = (-(2 * Real.pi / 5 : ℝ)) * Complex.I := by
    ring
  rw [h_arg_neg, Complex.exp_mul_I, Complex.exp_mul_I]
  rw [Complex.cos_neg, Complex.sin_neg]
  push_cast
  ring
end QOU.HyperellipticQuintic
