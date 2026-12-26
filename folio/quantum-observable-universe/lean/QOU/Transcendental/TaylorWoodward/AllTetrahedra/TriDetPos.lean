/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.JacobiOpposite

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `triDet_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace EdgeSpace

theorem triDet_pos {x a b : ℝ} (hx : 0 < x) (ha : 0 < a) (hb : 0 < b) (h1 : x < a + b) (h2 : a < x + b) (h3 : b < x + a) :
    0 < triDet x a b := by
  rw [triDet_eq]
  have s1 : 0 < Real.sinh ((x + a - b) / 2) := Real.sinh_pos_iff.2 (by linarith)
  have s2 : 0 < Real.sinh ((x + b - a) / 2) := Real.sinh_pos_iff.2 (by linarith)
  have s3 : 0 < Real.sinh ((a + b - x) / 2) := Real.sinh_pos_iff.2 (by linarith)
  have s4 : 0 < Real.sinh ((x + a + b) / 2) := Real.sinh_pos_iff.2 (by linarith)
  positivity

end EdgeSpace

end

end QOU.TaylorWoodward
