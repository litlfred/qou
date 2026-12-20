import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.TranscendentalIffNotEventuallyZero
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 11 of 14: `isAlgebraic_iff_exists_rat`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 isAlgebraic_iff_exists_rat
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- For these numbers, algebraic is the same as rational. -/
theorem isAlgebraic_iff_exists_rat (d : ℕ → Bool) :
    IsAlgebraic ℚ (liouvilleValue d) ↔ ∃ q : ℚ, liouvilleValue d = q := by
  constructor
  · intro ha
    exact exists_rat_eq_of_eventuallyZero ((isAlgebraic_iff_eventuallyZero d).1 ha)
  · rintro ⟨q, hq⟩
    rw [hq]
    exact isAlgebraic_algebraMap (R := ℚ) q
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
