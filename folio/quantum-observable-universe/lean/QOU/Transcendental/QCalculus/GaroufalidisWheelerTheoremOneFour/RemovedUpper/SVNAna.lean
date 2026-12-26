/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedUpper.HbaseN

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `SVN_ana`

The state integral times this product, over the upper half plane.

Archimedean step: T3 `SVN_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the state integral times `poleKiller N`, over the upper half plane -/
noncomputable def upperIntegralN (N : ℕ) (p : StateParam ι) : ℂ := limExt (fun p => residueSum p * poleKiller N p) (planeUnion planeMap planeConst) p

theorem SVN_ana (N : ℕ) {p : StateParam ι} (hp : p ∈ UpperPart ι) (h : p ∉ planeUnion planeMap planeConst) : MultiAnalytic (fun p => residueSum p * poleKiller N p) p :=
  (residueSum_ana hp h).mul (.of_analyticAt (an_poleKiller N (by intro h0; have hp : 0 < p.2.im := hp; rw [h0] at hp; simp at hp)))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
