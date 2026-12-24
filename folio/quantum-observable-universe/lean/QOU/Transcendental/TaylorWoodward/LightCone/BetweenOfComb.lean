/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.Definite

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `between_of_comb`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

theorem between_of_comb {x y z : H3} {α β : ℝ} (ha : 0 ≤ α) (hb : 0 ≤ β) (h : coneVec z = α • coneVec x + β • coneVec y) :
    dist x z + dist z y = dist x y := by
  have k1 : Real.cosh (dist x z) = α + β * Real.cosh (dist x y) := by
    rw [← bil_vec, h, bil_add', bil_smul', bil_smul', bil_vec_self, bil_vec]; ring
  have k2 : Real.cosh (dist z y) = α * Real.cosh (dist x y) + β := by
    rw [← bil_vec, h, bil_add, bil_smul, bil_smul, bil_vec_self, bil_vec]; ring
  have k3 : α ^ 2 + β ^ 2 + 2 * α * β * Real.cosh (dist x y) = 1 := by
    rw [← bil_vec_self z, h, bil_add, bil_smul, bil_smul, bil_add', bil_add', bil_smul', bil_smul', bil_smul', bil_smul', bil_vec_self, bil_vec_self,
      bil_vec, bil_vec, dist_comm y x]; ring
  have d0 := Real.sinh_nonneg_iff.2 (dist_nonneg (x := x) (y := y))
  have s1 : Real.sinh (dist x z) = β * Real.sinh (dist x y) := by
    rw [← sq_eq_sq₀ (Real.sinh_nonneg_iff.2 dist_nonneg) (by positivity), mul_pow, Real.sinh_sq, Real.sinh_sq, k1]
    linear_combination k3
  have s2 : Real.sinh (dist z y) = α * Real.sinh (dist x y) := by
    rw [← sq_eq_sq₀ (Real.sinh_nonneg_iff.2 dist_nonneg) (by positivity), mul_pow, Real.sinh_sq, Real.sinh_sq, k2]
    linear_combination k3
  have c : Real.cosh (dist x z + dist z y) = Real.cosh (dist x y) := by
    rw [Real.cosh_add, k1, k2, s1, s2]
    have := Real.sinh_sq (dist x y)
    linear_combination α * β * this + Real.cosh (dist x y) * k3
  have n := add_nonneg (dist_nonneg (x := x) (y := z)) (dist_nonneg (x := z) (y := y))
  exact le_antisymm (H3.le_of_cosh_le n dist_nonneg c.le) (H3.le_of_cosh_le dist_nonneg n c.ge)

end

end QOU.TaylorWoodward
