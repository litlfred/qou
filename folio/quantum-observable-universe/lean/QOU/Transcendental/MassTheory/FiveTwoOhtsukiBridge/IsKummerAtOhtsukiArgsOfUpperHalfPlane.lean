import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.IsKummerAtOfUpper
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
# `FiveTwoOhtsukiBridge`, step 5 of 15: `IsKummerAtOhtsukiArgs.of_upper_half_plane`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsKummerAtOhtsukiArgs.of_upper_half_plane
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **What the `5₂` bridge really needs of a dilogarithm.** Kummer's identity on
the *upper* half plane — which `QOU.Knot.KummerRadial.kummer` proves — together
with conjugation symmetry off the real axis.

This retires "extend `kummer` across the real axis by Schwarz reflection" as the
blocker: it is sufficient to know that `Li₂` commutes with conjugation, which is
a statement about `Li₂`'s own series/integral representation and needs no
continuation. -/
theorem IsKummerAtOhtsukiArgs.of_upper_half_plane {Li₂ : ℂ → ℂ} {y : ℂ}
    (hy : IsOhtsukiShape y)
    (hconj : ∀ w : ℂ, w.im ≠ 0 → Li₂ ((starRingEnd ℂ) w) = (starRingEnd ℂ) (Li₂ w))
    (hupper : ∀ w : ℂ, 0 < w.im → IsKummerAt Li₂ w) :
    IsKummerAtOhtsukiArgs Li₂ y :=
  IsKummerAtOhtsukiArgs.of_forall hy fun _ hz => isKummerAt_of_upper hz hconj hupper


end QOU.Archimedean.FiveTwoOhtsukiBridge
