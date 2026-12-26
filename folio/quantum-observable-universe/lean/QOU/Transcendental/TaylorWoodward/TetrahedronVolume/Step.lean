/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.TetSubset

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `step`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

/-- one step inside a convex set -/
theorem step {S : Set H3} (hS : GeodConvex S) {x y : H3} (hx : x ∈ S) (hy : y ∈ S) {α β : ℝ} (ha : 0 < α) (hb : 0 < β) :
    ∃ q ∈ S, ∃ r : ℝ, 0 < r ∧ r • coneVec q = α • coneVec x + β • coneVec y := by
  have c := Real.cosh_pos (dist x y)
  have f : form (α • coneVec x + β • coneVec y) = α ^ 2 + β ^ 2 + 2 * α * β * Real.cosh (dist x y) := by
    rw [← bil_self (h := 1 / 2) (by norm_num), bil_add, bil_smul, bil_smul, bil_add', bil_add', bil_smul', bil_smul', bil_smul', bil_smul', bil_vec_self, bil_vec_self,
      bil_vec, bil_vec, dist_comm y x]; ring
  obtain ⟨q, r, hr, e⟩ := exists_point (v := α • coneVec x + β • coneVec y)
    (add_pos (mul_pos ha (vec_zero_pos x)) (mul_pos hb (vec_zero_pos y))) (by rw [f]; positivity)
  refine ⟨q, hS x hx y hy q (between_of_comb (α := α / r) (β := β / r) (by positivity) (by positivity) ?_), r, hr, e⟩
  have := congrArg (fun v => r⁻¹ • v) e
  simp only [smul_smul, smul_add, inv_mul_cancel₀ hr.ne', one_smul] at this
  rw [this, div_eq_inv_mul, div_eq_inv_mul]

end

end QOU.TaylorWoodward
