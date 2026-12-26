/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedUpper.UpperIntegralNAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `upperIntegralN_eq`

The state integral times this product, over the upper half plane.

Archimedean step: T3 `upperIntegralN_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem upperIntegralN_eq [Nonempty ι] (N : ℕ) {p : StateParam ι} (hp : p ∈ UpperPart ι) (h : ∀ k, planeMap k p = planeConst k → ¬ TruePole k) : upperIntegralN N p = upperIntegral p * poleKiller N p := by
  have hp' : 0 < p.2.im := hp
  refine (limExt_ana (arrN N) (fun _ => SVN_ana N) (hbaseN N) planeMap_ne).2.2 p hp (fun p => upperIntegral p * poleKiller N p) ?_ ?_
  · exact ((upperIntegral_ana hp h).mul (.of_analyticAt (an_poleKiller N (by intro h0; rw [h0] at hp'; simp at hp')))).continuousAt
  · have hc : ContinuousAt (fun p : StateParam ι => p.2.im) p := by fun_prop
    filter_upwards [hc.eventually (lt_mem_nhds hp')] with q hq hb
    rw [upperIntegral_eq hq hb]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
