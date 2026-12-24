import QOU.Transcendental.MassTheory.SchwingerMeasureShape.EfoldJacobianTwo
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `SchwingerMeasureShape`, step 3 of 3: `unit_total_gives_eighth`

Split from `QOU.Transcendental.MassTheory.SchwingerMeasureShape` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 unit_total_gives_eighth
-/


namespace QOU.Archimedean.SchwingerMeasureShape


/-- With the unit total (`c = 1`, one per-mode unit `a₀`) and the ½ split,
the per-channel measure is `1/(8π)` — the working coefficient. -/
theorem unit_total_gives_eighth :
    (1 : ℝ) * (1 / (4 * Real.pi)) * (1 / 2) = 1 / (8 * Real.pi) := by
  have h := Real.pi_ne_zero
  field_simp
  ring


end QOU.Archimedean.SchwingerMeasureShape
