/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.TriDetPos

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `mem_of_faces`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace EdgeSpace

/-- membership from the two faces at `23` and the Gram determinant -/
theorem mem_of_faces {x : ℝ} {q : ℝ × ℝ × ℝ × ℝ × ℝ} (hx : 0 < x) (h : Faces q) (g : 0 < gram (x, q)) : ((x, q) : EdgeSpace) ∈ tetDom := by
  obtain ⟨f, a, b, c, d⟩ := q
  obtain ⟨⟨h1, h2, h3, h4, h5⟩, ⟨h6, h7, h8⟩, ⟨h9, h10, h11⟩⟩ := h
  dsimp only at *
  have t1 := triDet_pos h1 h2 h4 h6 h7 h8
  have t2 := triDet_pos h1 h3 h5 h9 h10 h11
  have m : ((f, x, d, b, c, a) : EdgeSpace) ∈ tetDom := by
    refine mem_tetDom ⟨h1, hx, h5, h3, h4, h2⟩ ((mem_dom_iff h1 (by rwa [triDet_comm']) (by rwa [triDet_comm'])).2 ?_)
    have : gram ((f, x, d, b, c, a) : EdgeSpace) = gram (x, f, a, b, c, d) := by unfold gram; ring
    rw [this]; exact g
  exact swap23_mem (swap02_mem (swap23_mem (swap12_mem m)))

end EdgeSpace

end

end QOU.TaylorWoodward
