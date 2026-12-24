/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableMean.ExtendsAtEventually

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ExtendsAt.of_ana`

Removal of singularities by the mean over a circle.

Archimedean step: T3 `ExtendsAt.of_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem ExtendsAt.of_ana {S : E → ℂ} {Bad : Set E} {x : E} (h : MultiAnalytic S x) : ExtendsAt S Bad x := ⟨S, h, Eventually.of_forall fun _ _ => rfl⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
