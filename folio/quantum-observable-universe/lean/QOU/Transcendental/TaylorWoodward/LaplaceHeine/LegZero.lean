/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LaplaceHeine.ConvRe

set_option autoImplicit false

/-!
# The Laplace–Heine asymptotics of the Legendre polynomials: `leg_zero`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

theorem leg_zero (θ : ℝ) : legSum θ 0 = 1 := by simp [legSum, gc_zero]

end

end MathlibExt.LegendreSum
