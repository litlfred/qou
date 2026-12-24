import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.IsKummerAtOfConj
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
# `FiveTwoOhtsukiBridge`, step 4 of 15: `isKummerAt_of_upper`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isKummerAt_of_upper
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **Kummer on the upper half plane, plus conjugation symmetry, gives Kummer
off the real axis.**

This is *not* an analytic continuation: `hupper` is only ever evaluated where it
already holds, and the lower half plane is reached by the algebraic identity
above. `hconj` is restricted to `w.im ≠ 0` because the unrestricted form is
false on the cut (see the section docstring). -/
theorem isKummerAt_of_upper {Li₂ : ℂ → ℂ} {z : ℂ} (hz : z.im ≠ 0)
    (hconj : ∀ w : ℂ, w.im ≠ 0 → Li₂ ((starRingEnd ℂ) w) = (starRingEnd ℂ) (Li₂ w))
    (hupper : ∀ w : ℂ, 0 < w.im → IsKummerAt Li₂ w) :
    IsKummerAt Li₂ z := by
  rcases hz.lt_or_lt with hlt | hgt
  · refine isKummerAt_of_conj hz (hconj z hz) (hupper _ ?_)
    simpa using hlt
  · exact hupper z hgt


end QOU.Archimedean.FiveTwoOhtsukiBridge
