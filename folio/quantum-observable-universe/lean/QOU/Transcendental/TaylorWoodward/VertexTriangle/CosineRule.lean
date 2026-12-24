/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.ThMem

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `cosine_rule`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

namespace EdgeSpace

/-- the rule of cosines at the edge `01`, for the vertex `1` -/
theorem cosine_rule {y : EdgeSpace} (h : y ∈ tetDom) :
    Real.cos (faceAngle y.2.2.2.1 y.2.2.2.2.2 y.2.1) =
      Real.cos (faceAngle y.1 y.2.2.2.1 y.2.2.1) * Real.cos (faceAngle y.1 y.2.2.2.2.2 y.2.2.2.2.1) -
        Real.sin (faceAngle y.1 y.2.2.2.1 y.2.2.1) * Real.sin (faceAngle y.1 y.2.2.2.2.2 y.2.2.2.2.1) * Real.cos (edgeAngle y) := by
  have d := tetDom_subset h
  have D := dd_pos d
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, -⟩ := h
  rw [cos_th d, edgeCos, cos_faceAngle e4 e6 (by rwa [triDet_comm]), cos_faceAngle e1 e4 t1, cos_faceAngle e1 e6 t2,
    sin_faceAngle e1 e4 t1, sin_faceAngle e1 e6 t2]
  have r : √(faceProd y) = √(triDet y.1 y.2.2.1 y.2.2.2.1) * √(triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2) := Real.sqrt_mul t1.le _
  have r1 := (Real.sqrt_pos.2 t1).ne'
  have r2 := (Real.sqrt_pos.2 t2).ne'
  have s1 := (Real.sinh_pos_iff.2 e1).ne'
  have s4 := (Real.sinh_pos_iff.2 e4).ne'
  have s6 := (Real.sinh_pos_iff.2 e6).ne'
  rw [r]
  have q := Real.cosh_sq y.1
  have e : ∀ {A B C S N X Y : ℝ}, S ≠ 0 → S ^ 2 * A = B * C - N → A / (X * Y) = B / (S * X) * (C / (S * Y)) - N / (S ^ 2 * (X * Y)) := by
    intro A B C S N X Y hS e
    have : A = (B * C - N) / S ^ 2 := by rw [← e]; field_simp
    rw [this]
    simp only [div_eq_mul_inv, mul_inv]; ring
  have k := e (X := Real.sinh y.2.2.2.1) (Y := Real.sinh y.2.2.2.2.2)
    (A := Real.cosh y.2.2.2.1 * Real.cosh y.2.2.2.2.2 - Real.cosh y.2.1)
    (B := Real.cosh y.1 * Real.cosh y.2.2.2.1 - Real.cosh y.2.2.1)
    (C := Real.cosh y.1 * Real.cosh y.2.2.2.2.2 - Real.cosh y.2.2.2.2.1) (N := angleTop 0 y) s1 (by
      unfold angleTop angleNum
      rw [Real.cosh_zero, Real.sinh_sq]; ring)
  rw [k]
  congr 1
  field_simp

end EdgeSpace

end

end QOU.TaylorWoodward
