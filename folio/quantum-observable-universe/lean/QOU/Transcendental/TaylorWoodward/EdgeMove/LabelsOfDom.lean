/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeMove.TriangleOfTriDet

set_option autoImplicit false

/-!
# Moving the first label: `labels_of_dom`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

/-- the triangle inequalities of the labels at a point of the domain -/
theorem labels_of_dom {h : ℝ} (hh : 0 < h) {x f a b c d : ℕ} (H : pos h (x, f, a, b, c, d) ∈ edgeDom) :
    (x ≤ a + b ∧ a ≤ x + b ∧ b ≤ x + a) ∧ (x ≤ c + d ∧ c ≤ x + d ∧ d ≤ x + c) := by
  have t1 := triangle_of_triDet (len_pos hh _) (len_pos hh _) (len_pos hh _) H.2.1
  have t2 := triangle_of_triDet (len_pos hh _) (len_pos hh _) (len_pos hh _) H.2.2.1
  exact ⟨⟨len_lt hh t1.1, len_lt hh t1.2.1, len_lt hh t1.2.2⟩, ⟨len_lt hh t2.1, len_lt hh t2.2.1, len_lt hh t2.2.2⟩⟩

end Lab

end

end QOU.TaylorWoodward
