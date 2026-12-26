/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InversionCocycle.EIntMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `RegularStrip.tz`

The cocycle of `S` and its inverse as matrices of shifts of the scalar functions.

Archimedean step: T3 `RegularStrip.tz`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem RegularStrip.tz {z τ : ℂ} {p : Param n} (h : RegularStrip z p τ) : ArgOff (a p) (b τ p) (e τ) (e z) := by
  refine ⟨fun m hm => ?_, fun m hm => ?_⟩
  · rw [← e_int_mul, ← e_add] at hm
    obtain ⟨k, hk⟩ := e_eq_one hm
    exact h.zl k (-m) (by push_cast; linear_combination hk)
  · have k1 : e z * ∏ i, e τ * a p i / b τ p i = e (z + secondForm τ p + (n + 1) * (1 + τ)) := by
      have : ((n : ℂ) + 1) * (1 + τ) = ∑ _i : Fin (n + 1), (1 + τ) := by rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; rfl
      rw [secondForm, this, add_assoc, ← Finset.sum_add_distrib, e_add, e_sum]; congr 1
      refine Finset.prod_congr rfl fun i _ => ?_
      rw [← e_shiftA, ← e_shiftB, ← e_add, ← e_sub, show shiftA p i - shiftB τ p i + (1 + τ) = τ + shiftA p i - shiftB τ p i + 1 by ring, e_add _ 1, e_one, mul_one]
    rw [k1, ← e_int_mul, ← e_add] at hm
    obtain ⟨k, hk⟩ := e_eq_one hm
    exact h.s (k - (n + 1)) (-m - (n + 1)) (by push_cast; linear_combination hk)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
