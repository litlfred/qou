/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularPoints.SeriesOneEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `seriesTau_dual`

Regular points, and the state integral at them.

Archimedean step: T3 `seriesTau_dual`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem seriesTau_dual (z : ℂ) (p : Param n) (τ : ℂ) (j : Fin (n + 1)) :
    seriesTau (integralPoint (dualArg τ p z) (dualParam τ p) τ) j = dualNodeParam (a p) (b τ p) (e τ) j (e z) := by
  have hq := e_ne_zero τ
  have k1 : e (dualArg τ p z) = e z * ∏ i, e τ * a p i / b τ p i := by
    have : ((n : ℂ) + 1) * (1 + τ) = ∑ _i : Fin (n + 1), (1 + τ) := by rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; rfl
    rw [dualArg, this, add_assoc, ← Finset.sum_add_distrib, e_add, e_sum]; congr 1
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [← e_shiftA, ← e_shiftB, ← e_add, ← e_sub, show shiftA p i - shiftB τ p i + (1 + τ) = τ + shiftA p i - shiftB τ p i + 1 by ring, e_add _ 1, e_one, mul_one]
  rw [seriesTau_eq, nodeParam, dualNodeParam, k1]
  congr 3
  · funext i; rw [a_dualParam, b_dualParam]; have := a_ne p i; have := b_ne τ p j; field_simp
  · congr 1; funext i; rw [b_dualParam, b_dualParam]; have := b_ne τ p i; have := b_ne τ p j; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
