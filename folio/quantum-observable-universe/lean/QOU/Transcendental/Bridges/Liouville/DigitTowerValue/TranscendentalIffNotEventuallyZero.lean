import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.IsAlgebraicIffEventuallyZero
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 10 of 14: `transcendental_iff_not_eventuallyZero`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 transcendental_iff_not_eventuallyZero
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

theorem transcendental_iff_not_eventuallyZero (d : ℕ → Bool) :
    Transcendental ℚ (liouvilleValue d) ↔ ¬ EventuallyZero d := by
  rw [Transcendental, isAlgebraic_iff_eventuallyZero]
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
