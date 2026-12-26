/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InversionCocycle.PrefactorShift

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prefactor_shift'`

The cocycle of `S` and its inverse as matrices of shifts of the scalar functions.

Archimedean step: T3 `prefactor_shift'`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem prefactor_shift' {τ : ℂ} (h : 0 < τ.im) (j : Fin (n + 1)) (z : ℂ) (p : Param n) (m : ℤ) (k : ℕ) :
    prefactor j (z + m - k * τ) p τ = ((e τ / b τ p j) ^ k)⁻¹ * prefactor j z p τ := by
  have h1 := prefactor_shift h j (z + m - k * τ) p (-m) k
  rw [show z + m - k * τ + ((-m : ℤ) : ℂ) + k * τ = z by push_cast; ring] at h1
  rw [h1, inv_mul_cancel_left₀ (pow_ne_zero _ (div_ne_zero (e_ne_zero _) (b_ne τ p j)))]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
