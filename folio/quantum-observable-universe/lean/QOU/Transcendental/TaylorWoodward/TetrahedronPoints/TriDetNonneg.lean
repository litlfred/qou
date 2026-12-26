/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints.DistPosPrime

set_option autoImplicit false

/-!
# Tetrahedra with given edge lengths: `triDet_nonneg`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics EdgeSpace

noncomputable section

theorem triDet_nonneg {x a b : ℝ} (h1 : x ≤ a + b) (h2 : a ≤ x + b) (h3 : b ≤ x + a) : 0 ≤ triDet x a b := by
  rw [triDet_eq]
  have s1 : 0 ≤ Real.sinh ((x + a - b) / 2) := Real.sinh_nonneg_iff.2 (by linarith)
  have s2 : 0 ≤ Real.sinh ((x + b - a) / 2) := Real.sinh_nonneg_iff.2 (by linarith)
  have s3 : 0 ≤ Real.sinh ((a + b - x) / 2) := Real.sinh_nonneg_iff.2 (by linarith)
  have s4 : 0 ≤ Real.sinh ((x + a + b) / 2) := Real.sinh_nonneg_iff.2 (by linarith)
  positivity

end

end QOU.TaylorWoodward
