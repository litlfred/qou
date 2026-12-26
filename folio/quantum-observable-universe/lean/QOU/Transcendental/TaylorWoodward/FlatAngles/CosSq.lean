/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatAngles.CosMul

set_option autoImplicit false

/-!
# The angles of a flat tetrahedron: `cos_sq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem cos_sq {A B n : ℝ} (hA : 0 < A) (hB : 0 < B) (h : n ^ 2 = A * B) : n / √(A * B) = 1 ∨ n / √(A * B) = -1 := by
  have h1 : (n / √(A * B)) ^ 2 = 1 := by
    rw [div_pow, Real.sq_sqrt (mul_pos hA hB).le, h, div_self (mul_pos hA hB).ne']
  rcases mul_eq_zero.1 (show (n / √(A * B) - 1) * (n / √(A * B) + 1) = 0 by linear_combination h1) with q | q
  · exact Or.inl (by linarith)
  · exact Or.inr (by linarith)

end EdgeSpace

end

end QOU.TaylorWoodward
