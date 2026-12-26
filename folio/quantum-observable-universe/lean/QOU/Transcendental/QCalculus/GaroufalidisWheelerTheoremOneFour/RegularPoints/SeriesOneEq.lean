/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RegularPoints.SeriesTauEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `seriesOne_eq`

Regular points, and the state integral at them.

Archimedean step: T3 `seriesOne_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem seriesOne_eq {τ : ℂ} (h0 : τ ≠ 0) (z : ℂ) (p : Param n) (j : Fin (n + 1)) :
    seriesOne (integralPoint z p τ) j = dualNodeParam (a (τ⁻¹ • p)) (b (-1 / τ) (τ⁻¹ • p)) (e (-1 / τ)) j (e (z / τ)) := by
  have k1 : e ((z + ∑ i, (shiftA p i - shiftB τ p i)) / τ) = e (z / τ) * ∏ i, e (-1 / τ) * a (τ⁻¹ • p) i / b (-1 / τ) (τ⁻¹ • p) i := by
    rw [add_div, e_add, Finset.sum_div, e_sum]; congr 1
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [← e_FA', ← e_FB' h0, ← e_add, ← e_sub]; congr 1; field_simp; ring
  have k2 : ∀ i, e (-((polePoint (shiftB τ p) τ j + shiftA p i) / τ)) = b (-1 / τ) (τ⁻¹ • p) j / a (τ⁻¹ • p) i := fun i => by
    rw [← e_FA', ← e_FB' h0, ← e_sub, polePoint, show -((1 + τ - shiftB τ p j + shiftA p i) / τ) = shiftB τ p j / τ - (shiftA p i + 1) / τ - 1 by field_simp; ring, e_sub _ 1, e_one, div_one]
  have k3 : ∀ i, e (-((polePoint (shiftB τ p) τ j + shiftB τ p i) / τ)) = e (-1 / τ) * b (-1 / τ) (τ⁻¹ • p) j / b (-1 / τ) (τ⁻¹ • p) i := fun i => by
    rw [← e_FB' h0, ← e_FB' h0, ← e_add, ← e_sub, polePoint, show -((1 + τ - shiftB τ p j + shiftB τ p i) / τ) = -1 / τ + shiftB τ p j / τ - shiftB τ p i / τ - 1 by field_simp; ring, e_sub _ 1, e_one, div_one]
  simp only [seriesOne, integralPoint, dualNodeParam, k1, k2, k3]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
