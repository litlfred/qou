import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.LiouvilleWithOfNotEventuallyZero
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 9 of 14: `isAlgebraic_iff_eventuallyZero`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 isAlgebraic_iff_eventuallyZero
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- **The dichotomy.** The value is algebraic over `ℚ` iff the digits are
eventually zero. -/
theorem isAlgebraic_iff_eventuallyZero (d : ℕ → Bool) :
    IsAlgebraic ℚ (liouvilleValue d) ↔ EventuallyZero d := by
  constructor
  · intro ha
    by_contra h
    exact transcendental_of_not_eventuallyZero h ha
  · intro h
    obtain ⟨q, hq⟩ := exists_rat_eq_of_eventuallyZero h
    rw [hq]
    exact isAlgebraic_algebraMap (R := ℚ) q
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
