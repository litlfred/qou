/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDuality.LowerWronskDual

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `kp0_ne`

The self-duality of the equation (Proposition 3.1), and the exchange of the periods.

Archimedean step: T3 `kp0_ne`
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

theorem kp0_ne {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) : nodeWeight (Fin.cons (e τ) fun i => e (p.2 i)) 0 ≠ 0 := by
  show nodeWeight (b τ p) 0 ≠ 0
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have := nodeWeight_ne (GenericParam_of hi hr.pd.nr) (0 : Fin (n + 1))
  rwa [show nodeWeight (b (-τ) (inverseParam τ p)) 0 = nodeWeight (b τ p) 0 from nodeWeight_inverseParam τ p 0] at this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
