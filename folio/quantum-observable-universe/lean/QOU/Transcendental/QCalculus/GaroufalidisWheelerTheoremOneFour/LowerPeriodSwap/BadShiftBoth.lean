/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerPeriodSwap.ResidueSumShiftBoth

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `bad_shiftBoth`

The state integral for `Im τ < 0`, by exchange of the periods.

Archimedean step: T3 `bad_shiftBoth`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem bad_shiftBoth {ι : Type*} [Fintype ι] [LinearOrder ι] (c : ℂ) {p : StateParam ι} (h : p ∈ planeUnion planeMap planeConst) : shiftBoth c p ∈ planeUnion planeMap planeConst := by
  obtain ⟨k, hk⟩ := h
  refine ⟨k, (planeMap_eq_iff k _).2 ?_⟩
  have hk := (planeMap_eq_iff k _).1 hk
  rw [show (shiftBoth c p).2 = p.2 from rfl, ← hk]
  rcases k with ⟨(q | _ | _), m, k⟩ | ⟨q, m, k⟩ <;> simp [linForm, planeForm, shiftBoth, Finset.sum_add_distrib]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
