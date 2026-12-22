/-
  Archimedean Part 4 of `QOU.Nuclear.C1RamifiedLeadingBlocks`: the leading
  blocks as `±Real.sqrt ((p²−1)/p³)`.  Same namespace, original names kept.
-/
import QOU.Nuclear.C1RamifiedLeadingBlocks

namespace QOU.QBeta.C1Ramified

/-! ## Part 4 — solving over `ℝ`

The square root is the one archimedean step (§7c). 

Archimedean step: T3 `leading_blocks`. The remaining 2 statement(s) of this file are one per module in the `C1RamifiedLeadingBlocksReal/` chain; import `QOU.Transcendental.Nuclear.C1RamifiedLeadingBlocksReal.StokesSectorCount` for all of them.

-/

/-- **The leading blocks.** For `p > 0` with `p² ≥ 1`, the solutions of the
twisted edge equation are `B₁,₂ = ±√((p²−1)/p³)`. In the unramified variable
`q = p²` that is `±√(q−1)/q^{3/4}` — **not** `±√(q−1)/q`. -/
theorem leading_blocks (p T : ℝ) (hp : 0 < p) (hp1 : 1 ≤ p ^ 2) :
    p ^ 3 * T ^ 2 = p ^ 2 - 1 ↔
      T = Real.sqrt ((p ^ 2 - 1) / p ^ 3) ∨ T = -Real.sqrt ((p ^ 2 - 1) / p ^ 3) := by
  have hp3 : (0 : ℝ) < p ^ 3 := by positivity
  have hnn : (0 : ℝ) ≤ (p ^ 2 - 1) / p ^ 3 := by
    apply div_nonneg (by linarith) hp3.le
  constructor
  · intro h
    have hT2 : T ^ 2 = (p ^ 2 - 1) / p ^ 3 := by
      field_simp
      linarith [h]
    have habs : |T| = Real.sqrt ((p ^ 2 - 1) / p ^ 3) := by
      rw [← Real.sqrt_sq_eq_abs, hT2]
    rcases (abs_eq (Real.sqrt_nonneg _)).mp habs with h' | h'
    · exact Or.inl h'
    · exact Or.inr h'
  · intro h
    have hT2 : T ^ 2 = (p ^ 2 - 1) / p ^ 3 := by
      rcases h with h | h <;> subst h <;>
        [skip; rw [neg_pow, neg_one_pow_two, one_mul]] <;>
        rw [Real.sq_sqrt hnn]
    rw [hT2]
    field_simp


end QOU.QBeta.C1Ramified
