/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ShiftedParameters.EFAPrime
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `th_ne_zero`

The parameters of the theorem in the coordinates of the state integral.

Archimedean step: T3 `th_ne_zero`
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

theorem th_ne_zero {τ x : ℂ} (h : 0 < τ.im) (hx : ∀ m k : ℤ, x ≠ m + k * τ) : th x τ ≠ 0 := by
  rw [triple h, ← e_add]
  refine mul_ne_zero (mul_ne_zero ?_ ?_) ?_
  · exact qPoch_ne_zero h fun k m hk => hx m (-1 - k) (by push_cast; linear_combination hk)
  · exact qPoch_ne_zero h fun k m hk => hx (-m) k (by push_cast; linear_combination -hk)
  · refine qPoch_ne_zero h fun k m hk => ?_
    have := congrArg im hk
    simp at this
    have h1 : 0 < τ.im + k * τ.im := by positivity
    linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
