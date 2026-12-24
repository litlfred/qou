/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreBoundaryValue.FsSq

set_option autoImplicit false

/-!
# The value of `∑ g k w ^ k` on the unit circle: `continuousOn_fs`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

variable {x : ℂ}

theorem continuousOn_fs {f : ℂ → ℂ} (hf : ∀ x, f x = ∑' k, ((gc k : ℝ) : ℂ) * x ^ k) {ρ : ℝ} (hρ : ρ < 1) : ContinuousOn f {x | ‖x‖ ≤ ρ} := by
  rw [show f = _ from funext hf]
  by_cases h0 : 0 ≤ ρ
  · refine continuousOn_tsum (u := fun k => ρ ^ k) (fun k => by fun_prop) (summable_geometric_of_lt_one h0 hρ) ?_
    intro k x hx
    exact (norm_term_le x k).trans (pow_le_pow_left₀ (norm_nonneg x) hx k)
  · intro x hx; exact absurd ((norm_nonneg x).trans hx) h0

end

end MathlibExt.LegendreSum
