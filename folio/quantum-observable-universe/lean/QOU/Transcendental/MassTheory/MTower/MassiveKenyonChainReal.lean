import QOU.MassTheory.MTower.MassiveKenyonChain
import Mathlib.Analysis.Complex.Trigonometric
import QOU.Core.MassiveKenyonChainReal

/-!
# The colour ladder as a massive Kenyon chain — evaluation layer (`ℝ`): the archimedean step

The algebraic part of this module lives in `QOU.Core.MassiveKenyonChainReal` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `mass_sq_sinh` (kept with it, because their statements or proofs are analytic or use it: `qIntBal_sinh`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 mass_sq_sinh
-/

namespace QOU.MassTheory.MTower.MassiveKenyonChain

open MathlibExt.Electrical.Ladder

/-- `m² = [2] − 2 = 4 sinh²(λ/2)` at `q = e^λ`. -/
theorem mass_sq_sinh (l : ℝ) :
    Real.exp l + (Real.exp l)⁻¹ - 2 = 4 * Real.sinh (l / 2) ^ 2 := by
  rw [Real.sinh_eq]
  have e1 : Real.exp (l / 2) * Real.exp (l / 2) = Real.exp l := by
    rw [← Real.exp_add]; ring_nf
  have e2 : Real.exp (-(l / 2)) * Real.exp (-(l / 2)) = (Real.exp l)⁻¹ := by
    rw [← Real.exp_add, ← Real.exp_neg]; ring_nf
  have e3 : Real.exp (l / 2) * Real.exp (-(l / 2)) = 1 := by
    rw [← Real.exp_add]; simp
  linear_combination -e1 - e2 + 2 * e3

/-- `[n] = sinh(nλ)/sinh λ` at `q = e^λ`. -/
theorem qIntBal_sinh (l : ℝ) (n : ℕ) :
    qIntBal (Real.exp l) n = Real.sinh (n * l) / Real.sinh l := by
  have h1 : Real.exp l ^ n = Real.exp (n * l) := (Real.exp_nat_mul l n).symm
  have h2 : (Real.exp l)⁻¹ ^ n = Real.exp (-(n * l)) := by
    rw [← Real.exp_neg, ← Real.exp_nat_mul]; ring_nf
  unfold qIntBal
  rw [h1, h2, ← Real.exp_neg l, Real.sinh_eq, Real.sinh_eq,
    div_div_div_cancel_right₀ (two_ne_zero : (2 : ℝ) ≠ 0)]

end QOU.MassTheory.MTower.MassiveKenyonChain
