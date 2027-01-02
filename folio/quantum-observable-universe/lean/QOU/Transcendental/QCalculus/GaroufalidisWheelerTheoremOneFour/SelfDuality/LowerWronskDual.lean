/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDuality.InverseWronskUnit

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerWronsk_dual`

The self-duality of the equation (Proposition 3.1), and the exchange of the periods.

Archimedean step: T3 `lowerWronsk_dual`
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

/-- **Self-duality** -/
theorem lowerWronsk_dual {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) :
    lowerWronsk z p τ = transp (Ring.inverse (inverseWronsk z p τ) * inverseRat z p τ) * scale fun j => dualitySign ℂ j / nodeWeight (b τ p) 0 := by
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have h1 := inverse_eq_of_mul_eq_one (wronskCont_inv hi hr.pd (hE.pd.en hi hr.pd))
  rw [inverseWronsk, h1, mul_assoc, show ratMatrix z (inverseParam τ p) (-τ) = inverseRat z p τ from rfl, Ring.inverse_mul_cancel _ (show IsUnit (inverseRat z p τ) from inverseRat_unit h hr), mul_one, transp_mul, transp_scale, mul_assoc, scale_mul, lowerWronsk]
  congr 1
  refine congrArg scale (funext fun j => ?_)
  rw [div_mul_eq_div_div, div_right_comm, div_eq_inv_mul (dualitySign ℂ j / _)]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
