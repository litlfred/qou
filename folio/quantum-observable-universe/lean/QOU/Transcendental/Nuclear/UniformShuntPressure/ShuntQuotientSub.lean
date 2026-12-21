import QOU.Transcendental.Nuclear.UniformShuntPressure.Lam0Shunt
import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Core.UniformShuntPressure

/-!
# `UniformShuntPressure`, step 4 of 4: `shunt_quotient_sub`

Split from `QOU.Transcendental.Nuclear.UniformShuntPressure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 shunt_quotient_sub
-/

set_option linter.unusedSectionVars false


namespace QOU.Nuclear.UniformShuntPressure

open QOU.Nuclear.PressureRadiusGrowth
variable {V : Type*} [Fintype V] [DecidableEq V]


/-- Differences of Rayleigh quotients do not see the shunt. -/
theorem shunt_quotient_sub (w : V → V → ℝ) (c : ℝ) {x y : V → ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    shuntEnergy w c x / norm2 x - shuntEnergy w c y / norm2 y =
      energy w x / norm2 x - energy w y / norm2 y := by
  rw [shunt_quotient w c hx, shunt_quotient w c hy]
  ring


end QOU.Nuclear.UniformShuntPressure
