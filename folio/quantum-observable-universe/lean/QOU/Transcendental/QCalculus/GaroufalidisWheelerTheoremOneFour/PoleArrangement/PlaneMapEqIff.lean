/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.PlaneMapApply

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `planeMap_eq_iff`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `planeMap_eq_iff`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem planeMap_eq_iff (k : PlaneIdx ι) (p : StateParam ι) : planeMap k p = planeConst k ↔ linForm (planeForm k) p.1 = planeM k + planeN k * p.2 := by
  rw [planeMap_apply, planeConst, sub_eq_iff_eq_add]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
