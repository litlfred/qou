import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.IsKummerAtOhtsukiArgsCLiTwoExt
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
# `FiveTwoOhtsukiBridge`, step 15 of 15: `volume_conjecture_five_two_cLiTwoExt`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 volume_conjecture_five_two_cLiTwoExt
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **The bridge at the corpus's own dilogarithm.** The `Li₂` parameter and both
identity hypotheses of `volume_conjecture_five_two_wired` are gone.

Read the residue directly off the statement: `[OhtsukiAsymptotic …]` is (A),
`[FiveTwoTriangulation …]` is (D), and `hζ` is a transcription. Nothing else. -/
theorem volume_conjecture_five_two_cLiTwoExt
    (kashaev : ℕ → ℂ) (y ζ ω : ℂ) (vol : ℝ)
    [h : OhtsukiAsymptotic kashaev y ζ ω]
    [FiveTwoTriangulation ((starRingEnd ℂ) (1 / y)) vol]
    (hζ : ζ = ohtsukiSum QOU.MathlibExt.cLiTwoExt y / (2 * (Real.pi : ℂ) * Complex.I)) :
    Filter.Tendsto
      (fun N : ℕ => (2 * Real.pi / N) * Real.log ‖kashaev N‖)
      Filter.atTop (nhds vol) :=
  volume_conjecture_five_two_wired QOU.MathlibExt.cLiTwoExt kashaev y ζ ω vol
    (isKummerAtOhtsukiArgs_cLiTwoExt h.shape) QOU.MathlibExt.cLiTwoExt_one_im hζ


end QOU.Archimedean.FiveTwoOhtsukiBridge
