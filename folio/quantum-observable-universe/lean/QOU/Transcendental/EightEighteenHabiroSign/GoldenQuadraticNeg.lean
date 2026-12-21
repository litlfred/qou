import QOU.Transcendental.EightEighteenHabiroSign
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Data.Real.Sqrt

/-!
# `EightEighteenHabiroSign`, step 2 of 4: `golden_quadratic_neg`

Split from `QOU.Transcendental.EightEighteenHabiroSign` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 golden_quadratic_neg
-/


namespace QOU.Knot.EightEighteen

open Real


/-- `x² − 3x + 1 < 0` on the open interval between its roots `(3 ∓ √5)/2`. -/
theorem golden_quadratic_neg {x : ℝ} (h1 : (3 - Real.sqrt 5) / 2 < x)
    (h2 : x < (3 + Real.sqrt 5) / 2) : x ^ 2 - 3 * x + 1 < 0 := by
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have : x ^ 2 - 3 * x + 1 = (x - (3 - Real.sqrt 5) / 2) * (x - (3 + Real.sqrt 5) / 2) := by
    ring_nf; rw [h5]; ring
  rw [this]
  exact mul_neg_of_pos_of_neg (by linarith) (by linarith)


end QOU.Knot.EightEighteen
