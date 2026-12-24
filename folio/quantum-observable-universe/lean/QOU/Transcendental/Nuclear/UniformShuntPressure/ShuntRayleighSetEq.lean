import QOU.Transcendental.Nuclear.UniformShuntPressure
import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Core.UniformShuntPressure

/-!
# `UniformShuntPressure`, step 2 of 4: `shuntRayleighSet_eq`

Split from `QOU.Transcendental.Nuclear.UniformShuntPressure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 shuntRayleighSet_eq
-/

set_option linter.unusedSectionVars false


namespace QOU.Nuclear.UniformShuntPressure

open QOU.Nuclear.PressureRadiusGrowth
variable {V : Type*} [Fintype V] [DecidableEq V]


theorem shuntRayleighSet_eq (w : V → V → ℝ) (c : ℝ) (S : Finset V) :
    shuntRayleighSet w c S = (fun r => r + c) '' rayleighSet w S := by
  ext r
  constructor
  · rintro ⟨x, hS, hx, rfl⟩
    exact ⟨energy w x / norm2 x, ⟨x, hS, hx, rfl⟩, (shunt_quotient w c hx).symm⟩
  · rintro ⟨s, ⟨x, hS, hx, rfl⟩, rfl⟩
    exact ⟨x, hS, hx, (shunt_quotient w c hx).symm⟩


end QOU.Nuclear.UniformShuntPressure
