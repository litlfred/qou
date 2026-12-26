/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreBoundaryValue.NormTermLe

set_option autoImplicit false

/-!
# The value of `∑ g k w ^ k` on the unit circle: `summable_term`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

variable {x : ℂ}

theorem summable_term (hx : ‖x‖ < 1) : Summable fun k => ‖((gc k : ℝ) : ℂ) * x ^ k‖ :=
  Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (norm_term_le x) (summable_geometric_of_lt_one (norm_nonneg x) hx)

end

end MathlibExt.LegendreSum
