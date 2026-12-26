/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.ExistsPoint

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `eq_of_smul_vec`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

theorem eq_of_smul_vec {p q : H3} {r s : ℝ} (hr : 0 < r) (hs : 0 < s) (h : r • coneVec p = s • coneVec q) : p = q := by
  have e : r ^ 2 = s ^ 2 := by
    have := congrArg (fun v => bil (1 / 2) v v) h
    simp only [bil_smul, bil_smul', bil_vec_self] at this
    linarith
  rw [(sq_eq_sq₀ hr.le hs.le).1 e] at h
  exact eq_of_vec (smul_right_injective _ hs.ne' h)

end

end QOU.TaylorWoodward
