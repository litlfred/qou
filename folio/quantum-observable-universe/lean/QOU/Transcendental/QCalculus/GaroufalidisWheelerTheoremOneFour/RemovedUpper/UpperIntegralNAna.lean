/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedUpper.SVNAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `upperIntegralN_ana`

The state integral times this product, over the upper half plane.

Archimedean step: T3 `upperIntegralN_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem upperIntegralN_ana [Nonempty ι] (N : ℕ) {p : StateParam ι} (hp : p ∈ UpperPart ι) (h : ∀ k, planeMap k p = planeConst k → ¬ TruePoleN N k) : MultiAnalytic (upperIntegralN N) p :=
  (limExt_ana (arrN N) (fun _ => SVN_ana N) (hbaseN N) planeMap_ne).1 p hp h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
