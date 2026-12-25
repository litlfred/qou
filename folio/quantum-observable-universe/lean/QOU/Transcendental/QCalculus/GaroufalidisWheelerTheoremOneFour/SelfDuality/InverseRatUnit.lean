/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDuality.InverseRatTransp

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `inverseRat_unit`

The self-duality of the equation (Proposition 3.1), and the exchange of the periods.

Archimedean step: T3 `inverseRat_unit`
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

theorem inverseRat_unit {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) : IsUnit (prodMatrix (a (inverseParam τ p)) (b (-τ) (inverseParam τ p)) (e (-τ)) (e z)) := by
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  exact (normWronsk_mul_dualWronsk (GenericParam_of hi hr.pd.nr) hr.pd.tz).2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
