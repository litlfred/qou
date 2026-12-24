/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LaplaceHeine.LegZero

set_option autoImplicit false

/-!
# The Laplace–Heine asymptotics of the Legendre polynomials: `leg_one`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

theorem leg_one (θ : ℝ) : legSum θ 1 = Real.cos θ := by
  have g1 : (gc 1 : ℝ) = 1 / 2 := by have := gc_rec (R := ℝ) 0; rw [gc_zero] at this; norm_num at this; linarith
  simp [legSum, gc_zero, g1, Finset.Nat.antidiagonal_succ]; ring

end

end MathlibExt.LegendreSum
