/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTaylor.SubLeOfDeriv

set_option autoImplicit false

/-!
# Taylor bounds with a small step: `dist_le_of_mem`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

theorem dist_le_of_mem {s t x : ℝ} (hx : x ∈ uIcc s (s + t)) : |x - s| ≤ |t| := by
  have := abs_sub_left_of_mem_uIcc hx; simpa using this

end

end QOU.TaylorWoodward.TurningPoint
