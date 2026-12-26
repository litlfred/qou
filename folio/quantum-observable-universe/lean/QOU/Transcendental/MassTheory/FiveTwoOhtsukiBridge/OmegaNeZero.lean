import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.TwoPiReZetaEqThreeBlochWigner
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
# `FiveTwoOhtsukiBridge`, step 9 of 15: `omega_ne_zero`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omega_ne_zero
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **The field that is no longer a field.** The previous version of this class
carried `omega_ne_zero` as an assumption. It is a theorem: `ω² = i(y−1)/(2y+1)`
and neither factor vanishes at a root of the cubic. -/
theorem omega_ne_zero (kashaev : ℕ → ℂ) (y ζ ω : ℂ)
    [h : OhtsukiAsymptotic kashaev y ζ ω] : ω ≠ 0 := by
  intro h0
  refine ohtsukiOmegaSq_ne_zero h.shape ?_
  rw [← h.omega_sq, h0]
  ring


end QOU.Archimedean.FiveTwoOhtsukiBridge
