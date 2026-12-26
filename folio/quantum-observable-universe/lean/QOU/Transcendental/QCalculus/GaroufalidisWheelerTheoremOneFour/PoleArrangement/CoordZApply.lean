/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineAnalytic.ConvexDiffCountable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesContinuation.QhContAna
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableArrangement.LimExtAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `coordZ_apply`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `coordZ_apply`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- coordinates -/
noncomputable def coordZ : LineParam ι →L[ℂ] ℂ := ContinuousLinearMap.fst ℂ _ _

noncomputable def coordA (i : ι) : LineParam ι →L[ℂ] ℂ :=
  (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : ι => ℂ) i).comp ((ContinuousLinearMap.fst ℂ _ _).comp (ContinuousLinearMap.snd ℂ _ _))

noncomputable def coordB (i : ι) : LineParam ι →L[ℂ] ℂ :=
  (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : ι => ℂ) i).comp ((ContinuousLinearMap.snd ℂ _ _).comp (ContinuousLinearMap.snd ℂ _ _))

@[simp] theorem coordZ_apply (x : LineParam ι) : coordZ x = x.1 := rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
