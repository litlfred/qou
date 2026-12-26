/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularPoints.SeriesTauDual

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `seriesOne_dual`

Regular points, and the state integral at them.

Archimedean step: T3 `seriesOne_dual`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem seriesOne_dual {τ : ℂ} (h0 : τ ≠ 0) (z : ℂ) (p : Param n) (j : Fin (n + 1)) :
    seriesOne (integralPoint (dualArg τ p z) (dualParam τ p) τ) j = nodeParam (a (τ⁻¹ • p)) (b (-1 / τ) (τ⁻¹ • p)) (e (-1 / τ)) j (e (z / τ)) := by
  have hq := e_ne_zero (-1 / τ)
  have k1 : e (dualArg τ p z / τ) = e (z / τ) * ∏ i, a (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) i := by
    have : ((n : ℂ) + 1) * (1 + τ) = ∑ _i : Fin (n + 1), (1 + τ) := by rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; rfl
    rw [dualArg, this, add_assoc, ← Finset.sum_add_distrib, add_div, e_add, Finset.sum_div, e_sum]; congr 1
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [← e_FA', ← e_FB' h0, ← e_sub, show (shiftA p i - shiftB τ p i + (1 + τ)) / τ = (shiftA p i + 1) / τ - shiftB τ p i / τ + 1 by field_simp; ring, e_add _ 1, e_one, mul_one]
  rw [seriesOne_eq h0, nodeParam, dualNodeParam, k1, mul_assoc, ← Finset.prod_mul_distrib]
  congr 1
  · rw [Finset.prod_eq_one fun i _ => ?_, mul_one]
    rw [a_ph' h0, b_ph' h0]; have := a_ne (τ⁻¹ • p) i; have := b_ne (-1 / τ) (τ⁻¹ • p) i
    generalize a (τ⁻¹ • p) i = x at *; generalize b (-1 / τ) (τ⁻¹ • p) i = y at *; generalize e (-1 / τ) = w at *; field_simp
  congr 1
  · funext i; rw [a_ph' h0, b_ph' h0]; have := a_ne (τ⁻¹ • p) i; have := b_ne (-1 / τ) (τ⁻¹ • p) j; field_simp
  · congr 1; funext i; rw [b_ph' h0, b_ph' h0]; have := b_ne (-1 / τ) (τ⁻¹ • p) i; have := b_ne (-1 / τ) (τ⁻¹ • p) j; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
