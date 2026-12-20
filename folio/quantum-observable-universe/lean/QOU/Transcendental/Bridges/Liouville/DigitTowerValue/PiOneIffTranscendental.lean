import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.SigmaTwoIffIsAlgebraic
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 13 of 14: `piOne_iff_transcendental`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 piOne_iff_transcendental
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- **Π₁ statements are transcendental.** `∀ m, P m` iff the Π₁ number of `P`
is transcendental; if some check fails it is rational. -/
theorem piOne_iff_transcendental (P : ℕ → Bool) :
    (∀ m, P m = true) ↔ Transcendental ℚ (liouvilleValue (piOneDigit P)) := by
  rw [transcendental_iff_not_eventuallyZero, piOne_iff_not_eventuallyZero]

end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
