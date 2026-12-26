/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFormulas.RegularStripNotBad

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateIntegral_eq_residueSum`

The two scalar functions whose shifts give the cocycle of `S` and its inverse.

Archimedean step: T3 `stateIntegral_eq_residueSum`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem stateIntegral_eq_residueSum {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) : stateIntegral (integralPoint z p τ) = residueSum (integralPoint z p τ) := by
  rw [stateIntegral_of_im (show (integralPoint z p τ).2.im ≠ 0 from h.ne'), splitIntegral, if_pos (show 0 < (integralPoint z p τ).2.im from h)]
  exact upperIntegral_eq (p := integralPoint z p τ) h hr.not_bad

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
