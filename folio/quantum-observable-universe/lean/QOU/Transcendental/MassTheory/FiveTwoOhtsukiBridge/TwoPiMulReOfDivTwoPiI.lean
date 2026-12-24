import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.OhtsukiSumImEqThreeBlochWigner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConjInv
import QOU.Transcendental.MathlibExt.ExponentialGrowthRate
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Core.FiveTwoFormalGaussian
import QOU.MassTheory.FiveTwoOhtsukiAlgebra

/-!
# `FiveTwoOhtsukiBridge`, step 7 of 15: `two_pi_mul_re_of_div_two_pi_I`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_pi_mul_re_of_div_two_pi_I
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- `2π·Re (S/(2π√−1)) = Im S`. Pure arithmetic; isolated because it is the only
place the `√−1` in Ohtsuki's normalisation is used, and getting its sign wrong
would flip `Vol` against the Chern–Simons invariant without any other symptom.

Proof shape: clear the denominator to `ζ·2π√−1 = S` and read off imaginary
parts, rather than expanding `Complex.div_re`. -/
theorem two_pi_mul_re_of_div_two_pi_I {S ζ : ℂ}
    (hζ : ζ = S / (2 * (Real.pi : ℂ) * Complex.I)) :
    2 * Real.pi * ζ.re = S.im := by
  have hne : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := by
    simp [Complex.I_ne_zero, Real.pi_ne_zero]
  have h : ζ * (2 * (Real.pi : ℂ) * Complex.I) = S := by
    rw [hζ]; field_simp
  have him := congrArg Complex.im h
  simp [Complex.mul_im, Complex.mul_re] at him
  linarith [him]


end QOU.Archimedean.FiveTwoOhtsukiBridge
