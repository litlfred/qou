/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.BetweenOfComb

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `comb_aux`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

/-- the combination with the coefficients given by the law of sines -/
theorem comb_aux {x y z : H3} {α β : ℝ} (sd : 0 < Real.sinh (dist x y)) (h : dist x z + dist z y = dist x y)
    (q1 : α * Real.sinh (dist x y) = Real.sinh (dist z y)) (q2 : β * Real.sinh (dist x y) = Real.sinh (dist x z)) :
    coneVec z = α • coneVec x + β • coneVec y := by
  have e := Real.sinh_add (dist x z) (dist z y)
  have ca := Real.sinh_sub (dist x y) (dist x z)
  have cb := Real.sinh_sub (dist x y) (dist z y)
  rw [h] at e
  rw [show dist x y - dist x z = dist z y by linarith] at ca
  rw [show dist x y - dist z y = dist x z by linarith] at cb
  obtain ⟨W, hW⟩ : ∃ W, W = coneVec z + ((-α) • coneVec x + (-β) • coneVec y) := ⟨_, rfl⟩
  have wx : bil (1 / 2) W (coneVec x) = 0 := by
    rw [hW, bil_add, bil_add, bil_smul, bil_smul, bil_vec_self, bil_vec, bil_vec, dist_comm z x, dist_comm y x]
    refine (mul_eq_zero.1 ?_).resolve_left sd.ne'
    linear_combination -ca - q1 - Real.cosh (dist x y) * q2
  have wy : bil (1 / 2) W (coneVec y) = 0 := by
    rw [hW, bil_add, bil_add, bil_smul, bil_smul, bil_vec_self, bil_vec, bil_vec]
    refine (mul_eq_zero.1 ?_).resolve_left sd.ne'
    linear_combination -cb - Real.cosh (dist x y) * q1 - q2
  have wz : bil (1 / 2) W (coneVec z) = 0 := by
    rw [hW, bil_add, bil_add, bil_smul, bil_smul, bil_vec_self, bil_vec, bil_vec, dist_comm y z]
    refine (mul_eq_zero.1 ?_).resolve_left sd.ne'
    linear_combination e - Real.cosh (dist x z) * q1 - Real.cosh (dist z y) * q2
  have ww : bil (1 / 2) W W = 0 := by
    refine (congrArg (bil (1 / 2) W) hW).trans ?_
    rw [bil_add', bil_add', bil_smul', bil_smul', wx, wy, wz]; ring
  have := definite wx ww
  rw [hW, neg_smul, neg_smul, ← neg_add, ← sub_eq_add_neg, sub_eq_zero] at this
  exact this

end

end QOU.TaylorWoodward
