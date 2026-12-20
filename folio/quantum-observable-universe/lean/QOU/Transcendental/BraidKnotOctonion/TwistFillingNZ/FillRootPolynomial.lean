import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.VxZero
import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ
import QOU.Core.TwistFillingQr
import QOU.Core.ImaginaryUnitZpow
import QOU.Core.TwistFillingNZAlgebra
import QOU.Core.FillingContraction
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.CurveVolumeEqTwistVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.CrossingBoundOfVolLe
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `TwistFillingNZ`, step 11 of 14: `fillRoot_polynomial`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 fillRoot_polynomial
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- **The filling root solves the filling polynomial.** With `w = i·e^{x}` at the root
`x = x_{4n+1}`, `w^(4n+1) (w + 1) = w − 1`: the root is a twist-knot shape
(`WhiteheadDeformationCurve.filling_iff`). -/
theorem fillRoot_polynomial (n : ℤ) (hk : (800 : ℝ) ≤ ((4 * n + 1 : ℤ) : ℝ) ^ 2 + 1) :
    let w := I * exp (fillRoot (4 * n + 1))
    w ^ (4 * n + 1) * (w + 1) = w - 1 := by
  intro w
  obtain ⟨hx, hfix⟩ := fillRoot_spec hk
  set x := fillRoot (4 * n + 1) with hxdef
  set k : ℤ := 4 * n + 1 with hkdef
  have hK := norm_k_add_I_ge hk
  have hne : (k : ℂ) + I ≠ 0 := by intro h; rw [h, norm_zero] at hK; linarith
  have hyim := im_abs_lt_of_norm_le hx
  -- the log form of the fixed point
  have heq : (k : ℂ) * x + ell x - I * (Real.pi / 2 : ℝ) = 2 * Real.pi * I := by
    have h := hfix; unfold fillT QOU.Core.FillingContraction.fillGen phi at h
    rw [div_eq_iff hne] at h
    linear_combination -h
  have hexp := congrArg Complex.exp heq
  rw [Complex.exp_sub, Complex.exp_add, show (2 * Real.pi * I : ℂ) = 2 * Real.pi * I from rfl,
    Complex.exp_two_pi_mul_I] at hexp
  have hell : exp (ell x) = (1 + w) / (1 - w) := by
    unfold ell gq
    rw [Complex.exp_log (by
      exact div_ne_zero (one_add_I_exp_ne hyim) (one_sub_I_exp_ne hyim))]
  have hmI : exp (I * (Real.pi / 2 : ℝ)) = I := by
    rw [show I * ((Real.pi / 2 : ℝ) : ℂ) = (Real.pi : ℂ) / 2 * I by push_cast; ring,
      Complex.exp_pi_div_two_mul_I]
  have hkx : exp ((k : ℂ) * x) = -I * w ^ k := by
    rw [Complex.exp_int_mul, show w = I * exp x from rfl, mul_zpow, hkdef,
      I_zpow_four_mul_add_one]
    ring_nf; rw [Complex.I_sq]; ring
  rw [hkx, hell, hmI] at hexp
  have h1w : (1 : ℂ) - w ≠ 0 := one_sub_I_exp_ne hyim
  field_simp at hexp
  show w ^ k * (w + 1) = w - 1
  linear_combination -hexp

end QOU.Transcendental.TwistFillingNZ
