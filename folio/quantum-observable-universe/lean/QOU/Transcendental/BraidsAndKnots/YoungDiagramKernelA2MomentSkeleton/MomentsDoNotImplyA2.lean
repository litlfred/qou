import QOU.Transcendental.BraidsAndKnots.YoungDiagramKernelA2MomentSkeleton
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# `YoungDiagramKernelA2MomentSkeleton`, step 2 of 2: `moments_do_not_imply_a2`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramKernelA2MomentSkeleton` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 moments_do_not_imply_a2
-/


namespace QOU.BraidsAndKnots.A2MomentSkeleton


/-- **The moment skeleton does not imply A2.** There is a signed measure `ν` on
positive integers with total mass `0`, every moment `M_k` (`k ≥ 1`) strictly
positive, and `Σ ν_v log v < 0`. -/
theorem moments_do_not_imply_a2 :
    ∃ (w : Fin 3 → ℝ) (p : Fin 3 → ℕ),
      (∀ i, 1 ≤ p i) ∧ (∑ i, w i = 0) ∧
      (∀ k : ℕ, 1 ≤ k → 0 < ∑ i, w i * (p i : ℝ) ^ k) ∧
      ∑ i, w i * Real.log (p i) < 0 :=
  ⟨ν, pt, by intro i; fin_cases i <;> simp [pt], moment_zero, moment_pos,
    log_moment_neg⟩


end QOU.BraidsAndKnots.A2MomentSkeleton
