/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.LowerMonodromyModularLow
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `pochShift_ne`

The constants of the solutions for `|q| > 1` as quotients of theta functions and q-Pochhammer symbols.

Archimedean step: T3 `pochShift_ne`
-/

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf jacobiTheta_inv)

variable {n : ℕ}

/-- `(q x; q)_∞` and `(x⁻¹; q)_∞` at `x = e(y)` -/
noncomputable def pochShift (y σ : ℂ) : ℂ := qPochInf (e σ * e y) (e σ)

noncomputable def pochInv (y σ : ℂ) : ℂ := qPochInf (e y)⁻¹ (e σ)

set_option linter.unusedSectionVars false

variable {σ : ℂ} (h : 0 < σ.im)

include h

theorem pochShift_ne {y : ℂ} (hy : ¬ InLattice y σ) : pochShift y σ ≠ 0 := by
  unfold pochShift; rw [← e_add]
  exact qPoch_ne_zero h fun k m hk => hy ⟨m, -1 - k, by push_cast; linear_combination hk⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
