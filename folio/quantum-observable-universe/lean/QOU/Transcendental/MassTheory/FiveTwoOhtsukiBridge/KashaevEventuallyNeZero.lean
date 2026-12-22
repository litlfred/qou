import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.OmegaNeZero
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
# `FiveTwoOhtsukiBridge`, step 10 of 15: `kashaev_eventually_ne_zero`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaev_eventually_ne_zero
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **A second field that is not a field.** `⟨5₂⟩_N ≠ 0` eventually — because a
ratio tending to `1` is eventually non-zero, and a quotient is non-zero only if
its numerator is.

Worth isolating: the obvious way to supply this is to assume it, and assuming it
would be assuming something about the Kashaev invariant that Ohtsuki's theorem
already implies. -/
theorem kashaev_eventually_ne_zero (kashaev : ℕ → ℂ) (y ζ ω : ℂ)
    [h : OhtsukiAsymptotic kashaev y ζ ω] :
    ∀ᶠ N : ℕ in Filter.atTop, kashaev N ≠ 0 := by
  filter_upwards [h.ratio_tendsto_one.eventually_ne (by norm_num : (1 : ℂ) ≠ 0)] with N hN
  exact (div_ne_zero_iff.mp hN).1


end QOU.Archimedean.FiveTwoOhtsukiBridge
