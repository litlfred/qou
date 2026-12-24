/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# Residues along horizontal lines

Archimedean step: T3 `exists_taylor`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- finite Taylor expansion with an analytic remainder -/
theorem exists_taylor (M : ℕ) : ∀ φ : ℂ → ℂ, AnalyticAt ℂ φ 0 → ∃ (c : ℕ → ℂ) (R : ℂ → ℂ), AnalyticAt ℂ R 0 ∧
    (0 < M → c 0 = φ 0) ∧ ∀ x, φ x = ∑ j ∈ Finset.range M, c j * x ^ j + x ^ M * R x := by
  induction M with
  | zero => exact fun φ h => ⟨0, φ, h, by simp, by simp⟩
  | succ M ih =>
    intro φ h
    obtain ⟨q, hq⟩ := h
    obtain ⟨c, R, hR, -, e⟩ := ih (dslope φ 0) hq.has_fpower_series_dslope_fslope.analyticAt
    refine ⟨fun j => if j = 0 then φ 0 else c (j - 1), R, hR, by simp, fun x => ?_⟩
    have hd : φ x = φ 0 + x * dslope φ 0 x := by
      have := sub_smul_dslope φ 0 x
      rw [smul_eq_mul, sub_zero] at this
      rw [this]; ring
    rw [hd, e x, Finset.sum_range_succ']
    simp only [Nat.succ_ne_zero, if_false, Nat.add_sub_cancel, if_true, pow_zero, mul_one, mul_add, Finset.mul_sum]
    rw [add_comm (φ 0), add_right_comm]
    congr 1
    · congr 1; exact Finset.sum_congr rfl fun j _ => by ring
    · ring

end Complex.LineResidue
