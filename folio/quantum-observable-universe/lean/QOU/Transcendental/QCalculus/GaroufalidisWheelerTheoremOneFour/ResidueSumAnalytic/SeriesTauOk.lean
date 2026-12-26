/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.SeriesOneWok

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `seriesTau_ok`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `seriesTau_ok`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem seriesTau_ok {p : StateParam ι} (hp : 0 < p.2.im) (h : p ∉ planeUnion planeMap planeConst) (j : ι) : SeriesOK (seriesTau p j) ∧ ArgOK (seriesTau p j) := by
  obtain ⟨h1, h2, -, -⟩ := off_bad h
  refine ⟨⟨e_ne_zero _, norm_e_lt hp, fun i l => ?_⟩, fun n hn => ?_⟩
  · simp only [seriesTau]; rw [← e_nat_mul, ← e_add]; exact polePoint_e hp.ne' h1 i j l
  · simp only [seriesTau] at hn; rw [← e_nat_mul, ← e_add] at hn
    obtain ⟨m, hm⟩ := e_eq_one hn
    exact h2 m (-n) (by push_cast; linear_combination hm)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
