import QOU.Transcendental.BraidKnotOctonion.KeystoneHabiroRootFamily.FoldValueInjOn
import BraidKnotOctonion.KeystoneGaugeRowRigidity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneHabiroRootFamily`, step 3 of 4: `foldPoints_card`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneHabiroRootFamily` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 foldPoints_card
-/


namespace QOU.BraidKnot.KeystoneHabiroRootFamily

open Polynomial Real


/-- The finset of level-`N` fold values `{2cos(kπ/N) : 1 ≤ k ≤ N−1}` has exactly
`N − 1` elements. -/
theorem foldPoints_card (N : ℕ) (hN : 0 < N) :
    ((Finset.Icc 1 (N - 1)).image (foldValue N)).card = N - 1 := by
  rw [Finset.card_image_of_injOn (foldValue_injOn N hN), Nat.card_Icc]
  omega


end QOU.BraidKnot.KeystoneHabiroRootFamily
