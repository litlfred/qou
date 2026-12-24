import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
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
# `FiveTwoOhtsukiBridge`, step 2 of 15: `IsKummerAtOhtsukiArgs.of_forall`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsKummerAtOhtsukiArgs.of_forall
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **The old half-plane hypothesis still discharges the new one.** Anything
that could supply `∀ z, z.im ≠ 0 → …` to this bridge is unaffected by the
weakening. -/
theorem IsKummerAtOhtsukiArgs.of_forall {Li₂ : ℂ → ℂ} {y : ℂ} (hy : IsOhtsukiShape y)
    (hbw : ∀ z : ℂ, z.im ≠ 0 → IsKummerAt Li₂ z) :
    IsKummerAtOhtsukiArgs Li₂ y :=
  have hyim : y.im ≠ 0 := ne_of_gt hy.2
  have hxyim : (xOf y * y).im ≠ 0 := xOf_mul_self_im_ne_zero hy
  have hxim : (xOf y).im ≠ 0 := xOf_im_ne_zero hyim
  { at_xy := hbw _ hxyim
    at_inv_xy := hbw _ (one_div_im_ne_zero hxyim)
    at_y := hbw _ hyim
    at_inv_y := hbw _ (one_div_im_ne_zero hyim)
    at_inv_x := hbw _ (one_div_im_ne_zero hxim) }


end QOU.Archimedean.FiveTwoOhtsukiBridge
