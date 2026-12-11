import QCalculus.HabiroTailFactor
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# `HabiroTailAction`, step 1 of 12: `sqrt5_nonneg`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T3 sqrt5_nonneg
-/

namespace QOU.QBeta.HabiroTailAction

open Real

/-! ## Golden ratio and its algebra -/

/-- The golden ratio `φ = (1 + √5)/2`. -/
noncomputable def phi : ℝ := (1 + Real.sqrt 5) / 2

lemma sqrt5_nonneg : (0 : ℝ) ≤ Real.sqrt 5 := Real.sqrt_nonneg 5

end QOU.QBeta.HabiroTailAction
