/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.CombOfBetween

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `exists_point`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

theorem exists_point {v : Fin 4 → ℝ} (h0 : 0 < v 0) (hf : 0 < form v) : ∃ q : H3, ∃ r : ℝ, 0 < r ∧ r • coneVec q = v := by
  have s := Real.sqrt_pos.2 hf
  have sq : √(form v) ^ 2 = form v := Real.sq_sqrt hf.le
  refine ⟨⟨⟨v 2 / v 0, v 3 / v 0⟩, √(form v) / v 0, div_pos s h0⟩, √(form v), s, ?_⟩
  funext i
  have e1 : v 0 * v 1 = √(form v) ^ 2 + v 2 ^ 2 + v 3 ^ 2 := by rw [sq, form]; ring
  fin_cases i <;> simp [coneVec, halfRay, H3.coords, Complex.sq_norm, Complex.normSq_apply] <;> field_simp
  linarith

end

end QOU.TaylorWoodward
