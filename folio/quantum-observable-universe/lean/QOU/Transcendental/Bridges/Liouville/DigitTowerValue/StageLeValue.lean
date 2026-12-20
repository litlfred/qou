import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.RealStageEq
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.ExistsRatEqOfEventuallyZero
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `DigitTowerValue`, step 4 of 14: `stage_le_value`

Split from `QOU.Transcendental.Bridges.Liouville.DigitTowerValue` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 stage_le_value
-/

namespace QOU.Transcendental.Bridges.Liouville.DigitTowerValue
open QOU.Core.DigitTower QOU.Core.ArchimedeanStep QOU.Core.LawvereCut
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- The value lies above every stage. -/
theorem stage_le_value (d : ℕ → Bool) (M : ℕ) : ((stage r d M : ℚ) : ℝ) ≤ liouvilleValue d := by
  have h := (realise_spec (liouvilleStep d).realCut (liouvilleStep d).located).1
  have hr0 : (0 : ℚ) ≤ r := (r_pos (b := (10 : ℚ)) (by norm_num) (by norm_num)).le
  exact h _ ⟨M, fun m hm => stage_mono hr0 d hm⟩
end QOU.Transcendental.Bridges.Liouville.DigitTowerValue
