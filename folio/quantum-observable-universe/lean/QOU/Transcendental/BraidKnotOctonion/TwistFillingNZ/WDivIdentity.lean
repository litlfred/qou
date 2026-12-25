import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.ImIExp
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
# `TwistFillingNZ`, step 3 of 14: `w_div_identity`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 w_div_identity
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- The key algebraic identity: with `w = i eʸ`, `w/(w − 1) − w/(w + 1) = −i·sech y`. -/
theorem w_div_identity {y : ℂ} (hy : |y.im| < Real.pi / 2) :
    I * exp y / (I * exp y - 1) - I * exp y / (1 + I * exp y) = -(I * sch y) := by
  have h1 := one_sub_I_exp_ne hy
  have h2 := one_add_I_exp_ne hy
  have h1' : I * exp y - 1 ≠ 0 := by intro h; apply h1; linear_combination -h
  have e2 : exp (2 * y) = exp y * exp y := by rw [two_mul, Complex.exp_add]
  have h3 : (1 : ℂ) + exp (2 * y) ≠ 0 := by
    rw [e2]
    have : (1 : ℂ) + exp y * exp y = (1 + I * exp y) * (1 - I * exp y) := by
      ring_nf; simp [Complex.I_sq]
    rw [this]; exact mul_ne_zero h2 h1
  unfold sch
  rw [e2] at h3 ⊢
  rw [div_sub_div _ _ h1' h2, eq_neg_iff_add_eq_zero, mul_div_assoc', div_add_div _ _ (mul_ne_zero h1' h2) h3,
    div_eq_zero_iff]
  left
  ring_nf
  rw [show I ^ 3 = -I by rw [pow_succ, Complex.I_sq]; ring]
  ring

end QOU.Transcendental.TwistFillingNZ
