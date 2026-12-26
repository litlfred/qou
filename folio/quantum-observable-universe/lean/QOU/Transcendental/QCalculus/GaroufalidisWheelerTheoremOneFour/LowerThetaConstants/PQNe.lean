/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerThetaConstants.PochInvNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `pQ_ne`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `pQ_ne`
-/

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf jacobiTheta_inv)

variable {n : ℕ}

set_option linter.unusedSectionVars false

variable {σ : ℂ} (h : 0 < σ.im)

include h

theorem pQ_ne : qPochInf (e σ) (e σ) ≠ 0 := by
  refine qPoch_ne_zero h fun k m hk => ?_
  have := congrArg Complex.im hk
  have h2 : σ.im * (1 + k) = 0 := by simp at this; linarith
  rcases mul_eq_zero.1 h2 with h3 | h3
  · exact h.ne' h3
  · have : (0:ℝ) ≤ k := k.cast_nonneg
    linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
