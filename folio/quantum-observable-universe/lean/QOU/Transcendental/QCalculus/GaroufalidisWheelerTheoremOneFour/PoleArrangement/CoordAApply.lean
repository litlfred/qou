/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.CoordZApply

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `coordA_apply`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `coordA_apply`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

@[simp] theorem coordA_apply (i : ι) (x : LineParam ι) : coordA i x = x.2.1 i := rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
