/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDuality.Kp0Ne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerWronsk_inv`

The self-duality of the equation (Proposition 3.1), and the exchange of the periods.

Archimedean step: T3 `lowerWronsk_inv`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

theorem lowerWronsk_inv {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) :
    lowerWronsk z p τ * (scale (fun j => nodeWeight (b τ p) 0 * dualitySign ℂ j) * transp (inverseWronsk z p τ) * Ring.inverse (ratMatrix z p τ)) = 1 := by
  have hk : nodeWeight (b τ p) 0 ≠ 0 := kp0_ne h hr
  rw [lowerWronsk_dual h hr hE, mul_assoc, ← mul_assoc (scale _), ← mul_assoc (scale _), scale_mul,
    show (fun j : Fin (n + 1) => dualitySign ℂ j / nodeWeight (b τ p) 0 * (nodeWeight (b τ p) 0 * dualitySign ℂ j)) = fun _ => 1 from funext fun j => by
      rw [← mul_assoc, div_mul_cancel₀ _ hk, dualitySign_mul],
    scale_one, one_mul, transp_mul, ← inverse_transp (inverseWronsk_unit h hr hE), show transp (inverseRat z p τ) = ratMatrix z p τ from inverseRat_transp h hr, ← mul_assoc, Ring.inverse_mul_cancel_right _ _ (isUnit_transp (inverseWronsk_unit h hr hE)),
    Ring.mul_inverse_cancel _ (by rw [← show transp (inverseRat z p τ) = ratMatrix z p τ from inverseRat_transp h hr]; exact isUnit_transp (inverseRat_unit h hr))]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
