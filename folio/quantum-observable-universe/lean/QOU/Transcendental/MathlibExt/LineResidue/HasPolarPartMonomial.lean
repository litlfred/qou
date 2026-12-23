/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCongr
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartOfAnalyticAt

/-!
# Residues along horizontal lines

Archimedean step: T3 `hasPolarPart_monomial`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `z ^ a` over `z ^ N` -/
theorem hasPolarPart_monomial (a N : ℕ) : ∃ B : ℂ[X], HasPolarPart (fun z => z ^ a * z⁻¹ ^ N) 0 B ∧
    B.coeff 1 = if a + 1 = N then 1 else 0 := by
  rcases lt_or_ge a N with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt h
    refine ⟨X ^ (d + 1), ⟨fun _ => 0, analyticAt_const, ?_⟩, ?_⟩
    · filter_upwards [self_mem_nhdsWithin] with z hz
      have hz : z ≠ 0 := hz
      rw [add_assoc, pow_add _ a, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ hz]; simp
    · rw [coeff_X_pow]; congr 1; simp only [eq_iff_iff]; omega
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    refine ⟨0, (HasPolarPart.of_analyticAt (f := fun z => z ^ d) (by fun_prop)).congr ?_, ?_⟩
    · filter_upwards [self_mem_nhdsWithin] with z hz
      have hz : z ≠ 0 := hz
      rw [pow_add, mul_right_comm, ← mul_pow, mul_inv_cancel₀ hz]; simp
    · rw [coeff_zero, if_neg (by omega)]

end Complex.LineResidue
