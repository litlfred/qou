/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.CosineRule

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `link`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

namespace EdgeSpace

/-- **The spherical triangle at the vertex `1`.** -/
theorem link {y : EdgeSpace} (h : y ∈ tetDom) :
    Triangle (faceAngle y.1 y.2.2.2.1 y.2.2.1) (faceAngle y.1 y.2.2.2.2.2 y.2.2.2.2.1) (faceAngle y.2.2.2.1 y.2.2.2.2.2 y.2.1)
      (edgeAngle y) (edgeAngle (swap02 y)) (edgeAngle (swap02 (swap23 y))) := by
  have h2 := swap02_mem h
  have h3 := swap02_mem (swap23_mem h)
  have m1 := th_mem (tetDom_subset h)
  have m2 := th_mem (tetDom_subset h2)
  have m3 := th_mem (tetDom_subset h3)
  have c1 := cosine_rule h
  have c2 := cosine_rule h2
  have c3 := cosine_rule h3
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, -⟩ := h
  have a1 := faceAngle_mem e1 e4 t1
  have a2 := faceAngle_mem e1 e6 t2
  have a3 := faceAngle_mem e4 e6 (by rwa [triDet_comm])
  have sym : ∀ x b a, faceAngle b x a = faceAngle x b a := fun x b a => by
    unfold faceAngle; rw [mul_comm (Real.cosh b), mul_comm (Real.sinh b)]
  refine ⟨a1.1, a1.2, a2.1, a2.2, a3.1, a3.2, m1.1, m1.2, m2.1, m2.2, m3.1, m3.2, c1, ?_, ?_⟩
  · simpa only [swap02, sym y.1 y.2.2.2.1] using c2
  · simp only [swap02, swap23] at c3 ⊢
    rw [sym y.1 y.2.2.2.2.2, sym y.2.2.2.1 y.2.2.2.2.2] at c3
    exact c3

end EdgeSpace

end

end QOU.TaylorWoodward
