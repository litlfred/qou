import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.GrowthRateEqTwoPiReZeta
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
# `FiveTwoOhtsukiBridge`, step 12 of 15: `volume_conjecture_five_two`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 volume_conjecture_five_two
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **The bridge, in its raw form.** Combining (A) with the two identities (B)
and (D) *as hypotheses*, the volume conjecture holds for `5₂`.

This is the lemma; `volume_conjecture_five_two_wired` below is the theorem. Both
are kept: this one is the reusable shape (any knot with an Ohtsuki-type
expansion and a `vol = 3·D` triangulation), the wired one is `5₂` with both
identities discharged. -/
theorem volume_conjecture_five_two
    (kashaev : ℕ → ℂ) (y ζ ω : ℂ) (vol : ℝ)
    [OhtsukiAsymptotic kashaev y ζ ω]
    (hzeta : 2 * Real.pi * ζ.re = 3 * BlochWigner_lob y)
    (hvol : vol = 3 * BlochWigner_lob y) :
    Filter.Tendsto
      (fun N : ℕ => (2 * Real.pi / N) * Real.log ‖kashaev N‖)
      Filter.atTop (nhds vol) := by
  have h := growth_rate_eq_two_pi_re_zeta kashaev y ζ ω
  rwa [hvol, ← hzeta]


end QOU.Archimedean.FiveTwoOhtsukiBridge
