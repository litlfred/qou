import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import QOU.Core.LadderUniformBound

/-!
# LadderUniformBound: the archimedean step

The algebraic part of this module lives in `QOU.Core.LadderUniformBound` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `ladder_lt_of_sum_bound` (kept with it, because their statements or proofs are analytic or use it: `sum_bound_of_ladder_ge`, `ladder_lt_of_sum_bound_exp`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 ladder_lt_of_sum_bound

Archimedean step: T3 `ladder_lt_of_sum_bound`. The remaining 2 statement(s) of this file are one per module in the `LadderUniformBound/` chain; import `QOU.Transcendental.Nuclear.LadderUniformBound.LadderLtOfSumBoundExp` for all of them.

-/
set_option autoImplicit false

namespace QOU.QBeta.LadderUniformBound

/-- **The sign-independent ladder exclusion.**  With the cosine cap and a
uniform bound `S` on the total absolute rung weight, the ladder is strictly
below any requirement `F` with `1 < F · (1 - S)` — equivalently `F > 1/(1-S)`
— for rungs of **either sign**. -/
theorem ladder_lt_of_sum_bound (u α F S : ℝ) (l : List ℝ)
    (hu : 0 < u) (hu2 : u ^ 2 < 1)
    (hS : (l.map abs).sum ≤ S) (hS1 : S < 1) (hF : 1 < F * (1 - S)) :
    Real.cos (α - u / 2) * (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod < F := by
  have hSt1 : (l.map abs).sum < 1 := lt_of_le_of_lt hS hS1
  have hP0 := prod_one_add_pos l hSt1
  have hPle := prod_one_add_mul_le_one l hSt1
  have hd' : (0:ℝ) < 1 - S := by nlinarith
  -- prod * (1 - S) ≤ prod * (1 - sum) ≤ 1 < F * (1 - S), so prod < F
  have hstep : (l.map (fun x => 1 + x)).prod * (1 - S) ≤ 1 := by
    nlinarith [mul_le_mul_of_nonneg_left hS (le_of_lt hP0)]
  have hprodF : (l.map (fun x => 1 + x)).prod < F := by nlinarith
  have hu2p : (0:ℝ) < u ^ 2 := pow_pos hu 2
  have hq : (0:ℝ) < 1 - u ^ 2 := by linarith
  have hqP : (0:ℝ) < (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod := mul_pos hq hP0
  have s1 : Real.cos (α - u / 2) * ((1 - u ^ 2) * (l.map (fun x => 1 + x)).prod)
      ≤ 1 * ((1 - u ^ 2) * (l.map (fun x => 1 + x)).prod) :=
    mul_le_mul_of_nonneg_right (Real.cos_le_one _) (le_of_lt hqP)
  have s2 : (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod
      ≤ 1 * (l.map (fun x => 1 + x)).prod :=
    mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hP0)
  have e : Real.cos (α - u / 2) * (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod
      = Real.cos (α - u / 2) * ((1 - u ^ 2) * (l.map (fun x => 1 + x)).prod) := by
    ring
  rw [e]
  linarith


end QOU.QBeta.LadderUniformBound
