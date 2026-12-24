/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.CombAux

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `comb_of_between`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

theorem comb_of_between {x y z : H3} (h : dist x z + dist z y = dist x y) :
    ∃ α β : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 < α + β ∧ coneVec z = α • coneVec x + β • coneVec y := by
  have n1 := dist_nonneg (x := x) (y := z)
  have n2 := dist_nonneg (x := z) (y := y)
  rcases (dist_nonneg (x := x) (y := y)).eq_or_lt with d | d
  · have : dist x z = 0 := le_antisymm (by linarith) n1
    refine ⟨1, 0, zero_le_one, le_rfl, by norm_num, ?_⟩
    rw [dist_eq_zero.1 this, one_smul, zero_smul, add_zero]
  · have sd := Real.sinh_pos_iff.2 d
    have na := Real.sinh_nonneg_iff.2 n1
    have nb := Real.sinh_nonneg_iff.2 n2
    refine ⟨_, _, div_nonneg nb sd.le, div_nonneg na sd.le, ?_, comb_aux sd h (div_mul_cancel₀ _ sd.ne') (div_mul_cancel₀ _ sd.ne')⟩
    rw [← add_div]
    refine div_pos ?_ sd
    rcases n1.eq_or_lt with q | q
    · have : 0 < dist z y := by linarith
      linarith [Real.sinh_pos_iff.2 this]
    · linarith [Real.sinh_pos_iff.2 q]

end

end QOU.TaylorWoodward
