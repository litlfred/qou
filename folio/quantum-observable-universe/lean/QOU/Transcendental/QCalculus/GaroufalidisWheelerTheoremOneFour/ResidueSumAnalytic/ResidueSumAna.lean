/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.AnSeriesOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `residueSum_ana`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `residueSum_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem residueSum_ana {p : StateParam ι} (hp : p ∈ UpperPart ι) (h : p ∉ planeUnion planeMap planeConst) : MultiAnalytic residueSum p := by
  have hp : 0 < p.2.im := hp
  have hτ0 : p.2 ≠ 0 := by intro h0; rw [h0] at hp; simp at hp
  exact MultiAnalytic.sum _ fun j _ => (MultiAnalytic.of_analyticAt (poleResidue_an hp (off_bad h).1 (off_bad h).2.2.2 j)).mul
    (((qhCont_ana (seriesTau_ok hp h j).1 (seriesTau_ok hp h j).2).comp (φ := fun p => seriesTau p j) (an_seriesTau p j) rfl).mul
      ((qhCont_ana (seriesOne_ok hp h j).1 (seriesOne_ok hp h j).2).comp (φ := fun p => seriesOne p j) (an_seriesOne hτ0 j) rfl))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
