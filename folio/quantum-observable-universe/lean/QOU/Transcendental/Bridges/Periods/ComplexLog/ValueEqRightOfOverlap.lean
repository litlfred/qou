import QOU.Transcendental.Bridges.Periods.ComplexLog.LogImEqValueRight
import QOU.Core.ArgAtlas
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `ComplexLog`, step 5 of 7: `value_eq_right_of_overlap`

Split from `QOU.Transcendental.Bridges.Periods.ComplexLog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 value_eq_right_of_overlap
-/


namespace QOU.Transcendental.Bridges.Periods.ComplexLog

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep QOU.Core.ArgAtlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation
open QOU.Transcendental.Bridges.Periods.Arctan QOU.Transcendental.Bridges.Periods.Pi
open Filter Complex


/-- On an overlap with the right patch where the winding is `0`, patch `p` has
the same real value as the right patch (the stages are equal). -/
theorem value_eq_right_of_overlap (p : ArgPatch) (z : ℚ × ℚ) (hp : p.dom z)
    (hz : 0 < z.1) (hw : ArgPatch.winding p ArgPatch.right = 0) :
    value (argStep p z) = value (argStep ArgPatch.right z) := by
  refine value_eq_of_agree _ _ ?_
  have : (argStep p z).realStage = (argStep ArgPatch.right z).realStage := funext fun n => by
    rw [argStep_overlap p ArgPatch.right z hp hz n, argJump, hw]
    ring
  rw [this]
  exact QOU.Core.Atlas.Agree.refl _


end QOU.Transcendental.Bridges.Periods.ComplexLog
