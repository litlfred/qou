/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FirstPrefactorIdentity.PrefactorSucc

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `prod_a_ne`

The first identity between the prefactors and the residues.

Archimedean step: T3 `prod_a_ne`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

theorem prod_a_ne {τ : ℂ} (h : 0 < τ.im) {p : Param n} (hp : OffResonant p τ) : (∏ i, qPochInf (a p i) (e τ)) ≠ 0 :=
  Finset.prod_ne_zero_iff.2 fun i _ => qPoch_ne_zero h fun k m hk => hp.al i m (-k) (by push_cast; linear_combination hk)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
