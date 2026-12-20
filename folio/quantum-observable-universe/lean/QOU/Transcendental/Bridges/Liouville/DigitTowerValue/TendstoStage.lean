import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 2 of 14: `tendsto_stage`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 tendsto_stage
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- The stages converge to the value in Mathlib's sense. -/
theorem tendsto_stage (d : ℕ → Bool) :
    Tendsto (fun n => ((stage r d n : ℚ) : ℝ)) atTop (nhds (liouvilleValue d)) :=
  tendsto_realise (liouvilleStep d)
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
