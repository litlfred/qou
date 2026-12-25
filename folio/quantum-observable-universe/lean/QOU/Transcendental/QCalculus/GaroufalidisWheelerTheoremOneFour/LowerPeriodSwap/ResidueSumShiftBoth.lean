/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerPeriodSwap.PoleResidueShiftBoth

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `residueSum_shiftBoth`

The state integral for `Im τ < 0`, by exchange of the periods.

Archimedean step: T3 `residueSum_shiftBoth`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem residueSum_shiftBoth {ι : Type*} [Fintype ι] [LinearOrder ι] (c : ℂ) (p : StateParam ι) : residueSum (shiftBoth c p) = e (-(c * p.1.1 / p.2)) * residueSum p := by
  unfold residueSum
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  have h1 : seriesTau (shiftBoth c p) j = seriesTau p j := by
    simp only [seriesTau, shiftBoth, polePoint_shiftBoth, show ∀ x : ℂ, polePoint p.1.2.2 p.2 j - c + (x + c) = polePoint p.1.2.2 p.2 j + x from fun x => by ring]
  have h2 : seriesOne (shiftBoth c p) j = seriesOne p j := by
    simp only [seriesOne, shiftBoth, polePoint_shiftBoth, add_sub_add_right_eq_sub, show ∀ x : ℂ, polePoint p.1.2.2 p.2 j - c + (x + c) = polePoint p.1.2.2 p.2 j + x from fun x => by ring]
  rw [h1, h2]
  simp only [shiftBoth]
  rw [poleResidue_shiftBoth]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
