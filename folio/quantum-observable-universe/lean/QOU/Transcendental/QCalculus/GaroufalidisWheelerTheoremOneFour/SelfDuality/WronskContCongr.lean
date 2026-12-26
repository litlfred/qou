/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDuality.PrefactorCongr

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `wronskCont_congr`

The self-duality of the equation (Proposition 3.1), and the exchange of the periods.

Archimedean step: T3 `wronskCont_congr`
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

theorem wronskCont_congr {z τ : ℂ} {p p' : Param n} (ha : a p = a p') (hb : b τ p = b τ p') : wronskCont z p τ = wronskCont z p' τ := by
  unfold wronskCont; rw [ha, hb]; simp only [prefactor_congr ha hb]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
