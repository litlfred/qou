/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Core.GaroufalidisWheeler.LowerHalfPlane
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleRelation.ContOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_shiftPoint`

Continuation of the cocycle of every matrix with lower left entry `c ≥ 0`, by induction on `c`.

Archimedean step: T3 `an_shiftPoint`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT entries_det jfac_mul actT_mul)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant)

open scoped MatrixGroups

variable {n : ℕ}

/-- the shift of `τ` -/
def shiftPoint (k : ℤ) (x : PointSpace n) : PointSpace n := (x.1, x.2.1, x.2.2 + k)

theorem an_shiftPoint (k : ℤ) (x : PointSpace n) : AnalyticAt ℂ (shiftPoint k) x :=
  (an_z x).prod ((analyticAt_fst.comp analyticAt_snd).prod ((an_t x).add analyticAt_const))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
