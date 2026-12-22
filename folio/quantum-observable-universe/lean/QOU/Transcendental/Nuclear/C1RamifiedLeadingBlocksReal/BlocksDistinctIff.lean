import QOU.Transcendental.Nuclear.C1RamifiedLeadingBlocksReal
import QOU.Nuclear.C1RamifiedLeadingBlocks

/-!
# `C1RamifiedLeadingBlocksReal`, step 2 of 3: `blocks_distinct_iff`

Split from `QOU.Transcendental.Nuclear.C1RamifiedLeadingBlocksReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 blocks_distinct_iff
-/


namespace QOU.QBeta.C1Ramified


/-- **The two sectors are distinct exactly when `p ≠ 1`.** At `p = 1` the blocks
collide — the classical, non-`q`-deformed limit, which is also the only place
the untwisted convention would have agreed. -/
theorem blocks_distinct_iff (p : ℝ) (hp : 0 < p) (hp1 : 1 ≤ p ^ 2) :
    Real.sqrt ((p ^ 2 - 1) / p ^ 3) ≠ -Real.sqrt ((p ^ 2 - 1) / p ^ 3) ↔ p ≠ 1 := by
  have hp3 : (0 : ℝ) < p ^ 3 := by positivity
  have hnn : (0 : ℝ) ≤ (p ^ 2 - 1) / p ^ 3 := div_nonneg (by linarith) hp3.le
  constructor
  · intro h hq
    apply h
    subst hq
    norm_num
  · intro hq hcontra
    have h0 : Real.sqrt ((p ^ 2 - 1) / p ^ 3) = 0 := by linarith
    have hle : (p ^ 2 - 1) / p ^ 3 ≤ 0 := Real.sqrt_eq_zero'.mp h0
    have : p ^ 2 - 1 ≤ 0 := by
      by_contra hc
      push_neg at hc
      exact absurd hle (not_le.mpr (by positivity))
    have hp2 : p ^ 2 = 1 := by linarith
    have : (p - 1) * (p + 1) = 0 := by linarith [hp2]
    rcases mul_eq_zero.mp this with h | h
    · exact hq (by linarith [sub_eq_zero.mp h])
    · linarith


end QOU.QBeta.C1Ramified
