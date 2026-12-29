/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.AngleRate

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `quadratic`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem quadratic (x n₀ n₁ n₂ : ℝ) : HasDerivAt (fun t => n₀ + n₁ * Real.cosh (x + t) + n₂ * Real.cosh (x + t) ^ 2)
    (Real.sinh x * (n₁ + 2 * n₂ * Real.cosh x)) 0 := by
  have c : HasDerivAt (fun t => Real.cosh (x + t)) (Real.sinh x) 0 := by
    have h := (Real.hasDerivAt_cosh (x + 0)).comp 0 ((hasDerivAt_id (0 : ℝ)).const_add x)
    rw [mul_one, add_zero] at h
    exact h
  refine (((c.const_mul n₁).const_add n₀).add ((c.pow 2).const_mul n₂)).congr_deriv ?_
  simp; ring

end EdgeSpace

end

end QOU.TaylorWoodward
