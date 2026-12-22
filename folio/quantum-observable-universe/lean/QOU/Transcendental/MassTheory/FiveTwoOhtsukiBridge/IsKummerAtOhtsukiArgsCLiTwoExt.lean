import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.VolumeConjectureFiveTwoWired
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
# `FiveTwoOhtsukiBridge`, step 14 of 15: `isKummerAtOhtsukiArgs_cLiTwoExt`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isKummerAtOhtsukiArgs_cLiTwoExt
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **Kummer's identity at Ohtsuki's five arguments, for the corpus's own
dilogarithm.** No hypotheses beyond the shape.

`kummer` states its right-hand side as `log‖z‖ · arg(1−z)`; `IsKummerAt` uses
the other factor order, which is what the trailing `ring` is for. -/
theorem isKummerAtOhtsukiArgs_cLiTwoExt {y : ℂ} (hy : IsOhtsukiShape y) :
    IsKummerAtOhtsukiArgs QOU.MathlibExt.cLiTwoExt y :=
  IsKummerAtOhtsukiArgs.of_upper_half_plane hy
    (fun _ hw => QOU.MathlibExt.cLiTwoExt_conj hw)
    (fun w hw => by
      unfold IsKummerAt
      rw [QOU.Knot.KummerRadial.kummer hw]
      ring)


end QOU.Archimedean.FiveTwoOhtsukiBridge
