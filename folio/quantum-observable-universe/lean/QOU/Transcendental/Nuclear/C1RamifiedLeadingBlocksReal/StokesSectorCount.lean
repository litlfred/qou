import QOU.Transcendental.Nuclear.C1RamifiedLeadingBlocksReal.BlocksDistinctIff
import QOU.Nuclear.C1RamifiedLeadingBlocks

/-!
# `C1RamifiedLeadingBlocksReal`, step 3 of 3: `stokes_sector_count`

Split from `QOU.Transcendental.Nuclear.C1RamifiedLeadingBlocksReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 stokes_sector_count
-/


namespace QOU.QBeta.C1Ramified


/-- **The Stokes space is two-dimensional** at `p ≠ 1`: exactly two roots, hence
exactly two sectors. -/
theorem stokes_sector_count (p : ℝ) (hp : 0 < p) (hp1 : 1 < p) :
    ({Real.sqrt ((p ^ 2 - 1) / p ^ 3),
      -Real.sqrt ((p ^ 2 - 1) / p ^ 3)} : Finset ℝ).card = 2 := by
  have hp2 : (1 : ℝ) ≤ p ^ 2 := by nlinarith
  rw [Finset.card_insert_of_notMem, Finset.card_singleton]
  simp only [Finset.mem_singleton]
  exact (blocks_distinct_iff p hp hp2).mpr (by linarith)


end QOU.QBeta.C1Ramified
