/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal.BranchUnique

/-!
# The exact two-loop potential is strictly increasing

`Φ(u) = u - r log(1 + u/r)` is strictly increasing for `u > 0`. It follows from
`qcdTwoLoop_branch_unique` with `y = 1 + u/r`.

Archimedean step: T3 `twoLoopPotential_lt`
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel

/-- The two-loop potential is strictly increasing on the positive inverse couplings. -/
theorem twoLoopPotential_lt {r : ℝ} (hr : 0 < r) (u v : ℝ) (hu : 0 < u) (huv : u < v) :
    qcdTwoLoopPotential r u < qcdTwoLoopPotential r v := by
  have h0 : ∀ w : ℝ, qcdTwoLoopPotential r w
      = r * ((1 + w / r) - Real.log (1 + w / r)) - r := by
    intro w
    rw [qcdTwoLoopPotential]
    field_simp
    ring
  have h1 : 1 + u / r < 1 + v / r := by
    have := div_lt_div_of_pos_right huv hr
    linarith
  have hu1 : (1 : ℝ) ≤ 1 + u / r := by
    have := div_pos hu hr
    linarith
  have h2 := qcdTwoLoop_branch_unique (Set.mem_Ici.mpr hu1) (Set.mem_Ici.mpr (hu1.trans h1.le)) h1
  have h3 := mul_lt_mul_of_pos_left h2 hr
  rw [h0, h0]
  exact sub_lt_sub_right h3 r

end QOU.Transcendental.StandardModel
