import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.LadderFactorBound

/-!
# LadderFactorBound: the archimedean step

The algebraic part of this module lives in `QOU.Core.LadderFactorBound` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `ladderN2_le` (kept with it, because their statements or proofs are analytic or use it: `ladderN2_lt_of_one_le`, `ladder_lt_of_one_le`, `ladder_lt_of_rungs`, `ladder_deficit_ge_of_rungs`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 ladderN2_le
-/
set_option autoImplicit false

namespace QOU.QBeta.LadderFactorBound

theorem ladderN2_le (u a : ℝ) (hu2 : u ^ 2 ≤ 1) :
    Real.cos (a - u / 2) * (1 - u ^ 2) ≤ 1 - u ^ 2 := by
  nlinarith [Real.cos_le_one (a - u / 2), Real.neg_one_le_cos (a - u / 2)]

theorem ladderN2_lt_of_one_le (u a F : ℝ) (hu : 0 < u) (hu2 : u ^ 2 < 1)
    (hF : 1 ≤ F) : Real.cos (a - u / 2) * (1 - u ^ 2) < F := by
  have h := ladderN2_le u a (le_of_lt hu2)
  nlinarith [pow_pos hu 2]

theorem ladder_lt_of_one_le (u a F P : ℝ) (hu : 0 < u) (hu2 : u ^ 2 < 1)
    (hP0 : 0 < P) (hP1 : P ≤ 1) (hF : 1 ≤ F) :
    Real.cos (a - u / 2) * (1 - u ^ 2) * P < F := by
  have hu2p : (0:ℝ) < u ^ 2 := pow_pos hu 2
  have hq : (0:ℝ) < 1 - u ^ 2 := by linarith
  have hqP : (0:ℝ) < (1 - u ^ 2) * P := mul_pos hq hP0
  have step1 : Real.cos (a - u / 2) * ((1 - u ^ 2) * P) ≤ 1 * ((1 - u ^ 2) * P) :=
    mul_le_mul_of_nonneg_right (Real.cos_le_one _) (le_of_lt hqP)
  have step2 : (1 - u ^ 2) * P ≤ (1 - u ^ 2) * 1 :=
    mul_le_mul_of_nonneg_left hP1 (le_of_lt hq)
  have : Real.cos (a - u / 2) * (1 - u ^ 2) * P
      = Real.cos (a - u / 2) * ((1 - u ^ 2) * P) := by ring
  rw [this]
  linarith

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

/-- **Quantitative deficit lower bound**: for any target `F` and rung list `l` with
entries in `(0, 1]`, the gap `F − cos(α − u/2)(1 − u²) ∏ l` is at least
`(F − 1) + u² · ∏ l`. -/
theorem ladder_deficit_ge_of_rungs (u a F : ℝ) (_hu : 0 < u) (hu2 : u ^ 2 < 1)
    (l : List ℝ) (hl : ∀ x ∈ l, 0 < x ∧ x ≤ 1) :
    (F - 1) + u ^ 2 * l.prod ≤ F - Real.cos (a - u / 2) * (1 - u ^ 2) * l.prod := by
  obtain ⟨hP0, hP1⟩ := prod_pos_le_one l hl
  have hq : (0 : ℝ) < 1 - u ^ 2 := by linarith
  have hqP : (0 : ℝ) < (1 - u ^ 2) * l.prod := mul_pos hq hP0
  have s1 : Real.cos (a - u / 2) * ((1 - u ^ 2) * l.prod)
      ≤ 1 * ((1 - u ^ 2) * l.prod) :=
    mul_le_mul_of_nonneg_right (Real.cos_le_one _) (le_of_lt hqP)
  have e : Real.cos (a - u / 2) * (1 - u ^ 2) * l.prod
      = Real.cos (a - u / 2) * ((1 - u ^ 2) * l.prod) := by ring
  rw [e]
  linarith

end QOU.QBeta.LadderFactorBound
