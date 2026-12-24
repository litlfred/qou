/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.CoordBApply

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `planeMap_apply`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `planeMap_apply`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

noncomputable def linForm : LinForm ι → LineParam ι →L[ℂ] ℂ
  | .inl (.inl q) => coordB q.1.1 - coordB q.1.2
  | .inl (.inr false) => coordZ
  | .inl (.inr true) => coordZ + ∑ i, (coordA i - coordB i)
  | .inr q => coordA q.1 - coordB q.2

/-- the linear part of a hyperplane -/
noncomputable def planeMap (k : PlaneIdx ι) : StateParam ι →L[ℂ] ℂ :=
  (linForm (planeForm k)).comp (ContinuousLinearMap.fst ℂ _ _) - (planeN k : ℂ) • ContinuousLinearMap.snd ℂ _ _

def planeConst (k : PlaneIdx ι) : ℂ := planeM k

theorem planeMap_apply (k : PlaneIdx ι) (p : StateParam ι) : planeMap k p = linForm (planeForm k) p.1 - planeN k * p.2 := rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
