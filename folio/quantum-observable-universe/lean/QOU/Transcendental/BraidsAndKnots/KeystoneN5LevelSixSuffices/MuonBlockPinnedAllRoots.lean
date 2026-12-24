import QOU.Transcendental.BraidsAndKnots.KeystoneN5LevelSixSuffices
import QOU.BraidsAndKnots.KeystoneN5ValueMapRigidity
import QOU.Transcendental.BraidKnotOctonion.KeystoneHabiroInfiniteRigidity

/-!
# `KeystoneN5LevelSixSuffices`, step 2 of 3: `muon_block_pinned_all_roots`

Split from `QOU.Transcendental.BraidsAndKnots.KeystoneN5LevelSixSuffices` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 muon_block_pinned_all_roots
-/


namespace QOU.BraidKnot.KeystoneN5LevelSixSuffices

open Polynomial Real
open QOU.BraidKnot.KeystoneN5ValueMapRigidity
open QOU.BraidKnot.KeystoneHabiroRootFamily


/-! ### The degree hypothesis, dropped -/

/-- **The muon block, pinned with no degree hypothesis at all.**

Agreement across the full fibre-root family `2cos(π/(N+2))` forces equality outright.
This is `bwsd`'s dissolution applied to a concrete physical block —
`eq_of_habiro_root_agreement` had no consumer anywhere in the corpus, and the `n = 5`
theorems went on carrying the hypothesis it removes. -/
theorem muon_block_pinned_all_roots (bwPoly : ℝ[X])
    (h : ∀ N : ℕ, bwPoly.eval (2 * Real.cos (π / ((N : ℝ) + 2)))
      = poly32.eval (2 * Real.cos (π / ((N : ℝ) + 2)))) :
    bwPoly = poly32 :=
  KeystoneHabiroInfiniteRigidity.eq_of_habiro_root_agreement bwPoly poly32 h


end QOU.BraidKnot.KeystoneN5LevelSixSuffices
