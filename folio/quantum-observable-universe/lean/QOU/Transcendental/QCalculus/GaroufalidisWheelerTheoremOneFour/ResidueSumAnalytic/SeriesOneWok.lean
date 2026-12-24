/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.SeriesTauWok

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `seriesOne_wok`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `seriesOne_wok`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem seriesOne_wok {p : StateParam ι} (hp : 0 < p.2.im) (h1 : GenericLower p.1.2.2 p.2) (j : ι) : SeriesOK (seriesOne p j) := by
  refine ⟨e_ne_zero _, norm_e_lt (dual_im hp), fun i l hl => ?_⟩
  simp only [seriesOne] at hl; rw [← e_nat_mul, ← e_add] at hl
  refine polePoint_e' hp.ne' h1 i j l ?_
  rw [show (polePoint p.1.2.2 p.2 j + p.1.2.2 i + l) / p.2 = -(-((polePoint p.1.2.2 p.2 j + p.1.2.2 i) / p.2) + l * (-1 / p.2)) by ring, e_neg, hl, inv_one]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
