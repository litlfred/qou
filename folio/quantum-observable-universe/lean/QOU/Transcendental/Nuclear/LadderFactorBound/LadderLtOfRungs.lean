import QOU.Transcendental.Nuclear.LadderFactorBound.LadderLtOfOneLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.LadderFactorBound

/-!
# `LadderFactorBound`, step 4 of 5: `ladder_lt_of_rungs`

Split from `QOU.Transcendental.Nuclear.LadderFactorBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ladder_lt_of_rungs
-/

set_option autoImplicit false


namespace QOU.QBeta.LadderFactorBound


/-- The ladder is below any requirement `≥ 1` at EVERY truncation order, given
only that each rung lies in `(0, 1]`. No per-order numerical discharge. -/
theorem ladder_lt_of_rungs (u a F : ℝ) (hu : 0 < u) (hu2 : u ^ 2 < 1) (hF : 1 ≤ F)
    (l : List ℝ) (hl : ∀ x ∈ l, 0 < x ∧ x ≤ 1) :
    Real.cos (a - u / 2) * (1 - u ^ 2) * l.prod < F := by
  obtain ⟨hP0, hP1⟩ := prod_pos_le_one l hl
  have hu2p : (0:ℝ) < u ^ 2 := pow_pos hu 2
  have hq : (0:ℝ) < 1 - u ^ 2 := by linarith
  have hqP : (0:ℝ) < (1 - u ^ 2) * l.prod := mul_pos hq hP0
  have s1 : Real.cos (a - u / 2) * ((1 - u ^ 2) * l.prod)
      ≤ 1 * ((1 - u ^ 2) * l.prod) :=
    mul_le_mul_of_nonneg_right (Real.cos_le_one _) (le_of_lt hqP)
  have s2 : (1 - u ^ 2) * l.prod ≤ (1 - u ^ 2) * 1 :=
    mul_le_mul_of_nonneg_left hP1 (le_of_lt hq)
  have e : Real.cos (a - u / 2) * (1 - u ^ 2) * l.prod
      = Real.cos (a - u / 2) * ((1 - u ^ 2) * l.prod) := by ring
  rw [e]; linarith


end QOU.QBeta.LadderFactorBound
