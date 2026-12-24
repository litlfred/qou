/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerPeriodSwap.ResPhSwap

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poleResidue_shiftBoth`

The state integral for `Im τ < 0`, by exchange of the periods.

Archimedean step: T3 `poleResidue_shiftBoth`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem poleResidue_shiftBoth {ι : Type*} [Fintype ι] [DecidableEq ι] (z : ℂ) (A B : ι → ℂ) (τ c : ℂ) (j : ι) :
    poleResidue z (fun i => A i + c) (fun i => B i + c) τ j = e (-(c * z / τ)) * poleResidue z A B τ j := by
  unfold poleResidue
  simp only [polePoint_shiftBoth, show ∀ x : ℂ, polePoint B τ j - c + (x + c) = polePoint B τ j + x from fun x => by ring]
  rw [show (polePoint B τ j - c) * z / τ = -(c * z / τ) + polePoint B τ j * z / τ by ring, e_add]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
