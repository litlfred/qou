import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.TranscendentalOfNotEventuallyZero
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 8 of 14: `liouvilleWith_of_not_eventuallyZero`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 liouvilleWith_of_not_eventuallyZero
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- Infinitely many digits: irrationality exponent `∞` (`LiouvilleWith p` for
every real `p`). -/
theorem liouvilleWith_of_not_eventuallyZero {d : ℕ → Bool} (h : ¬ EventuallyZero d) (p : ℝ) :
    LiouvilleWith p (liouvilleValue d) :=
  (liouville_of_not_eventuallyZero h).liouvilleWith p
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
