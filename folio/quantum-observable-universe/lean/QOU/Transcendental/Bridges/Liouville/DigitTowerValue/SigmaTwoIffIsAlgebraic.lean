import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.IsAlgebraicIffExistsRat
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 12 of 14: `sigmaTwo_iff_isAlgebraic`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 sigmaTwo_iff_isAlgebraic
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-! ## Σ₂ and Π₁ statements -/

/-- **Σ₂ statements are algebraic.** `∃ j, ∀ m, R j m` iff the candidate-search
number of `R` is algebraic (equivalently rational); otherwise it is a Liouville
number. -/
theorem sigmaTwo_iff_isAlgebraic (R : ℕ → ℕ → Bool) :
    (∃ j, ∀ m, R j m = true) ↔ IsAlgebraic ℚ (liouvilleValue (sigmaTwoDigit R)) := by
  rw [isAlgebraic_iff_eventuallyZero, sigmaTwo_iff_eventuallyZero]
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
