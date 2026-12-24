/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.OffBad

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `seriesTau_wok`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `seriesTau_wok`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem seriesTau_wok {p : StateParam ι} (hp : 0 < p.2.im) (h1 : GenericLower p.1.2.2 p.2) (j : ι) : SeriesOK (seriesTau p j) := by
  refine ⟨e_ne_zero _, norm_e_lt hp, fun i l => ?_⟩
  simp only [seriesTau]; rw [← e_nat_mul, ← e_add]; exact polePoint_e hp.ne' h1 i j l

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
