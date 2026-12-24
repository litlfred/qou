/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints.EdgesMem

set_option autoImplicit false

/-!
# Tetrahedra with given edge lengths: `point_of_frame`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics EdgeSpace

noncomputable section

/-! ### Existence -/

theorem point_of_frame {α β γ δ : ℝ} (hα : 0 < α) (h : α ^ 2 - β ^ 2 - γ ^ 2 - δ ^ 2 = 1) : ∃ q : H3, coneVec q = frame α β γ δ := by
  have f : form (frame α β γ δ) = 1 := by rw [← bil_self (h := 1 / 2) (by norm_num), bil_frame]; linarith
  have b : |β| < |α| := sq_lt_sq.1 (by nlinarith [sq_nonneg γ, sq_nonneg δ])
  rw [abs_of_pos hα] at b
  have v0 : 0 < frame α β γ δ 0 := by
    show 0 < α + β
    linarith [(abs_lt.1 b).1]
  obtain ⟨q, r, hr, e⟩ := exists_point v0 (by rw [f]; norm_num)
  have : r ^ 2 = 1 := by
    have := congrArg (fun v => bil (1 / 2) v v) e
    simp only [bil_smul, bil_smul', bil_vec_self] at this
    rw [bil_self (by norm_num), f] at this; linarith
  have r1 : r = 1 := by nlinarith
  rw [r1, one_smul] at e
  exact ⟨q, e⟩

end

end QOU.TaylorWoodward
