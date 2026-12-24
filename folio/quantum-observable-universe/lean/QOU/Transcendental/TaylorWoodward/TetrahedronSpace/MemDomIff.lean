/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.TriDetCommPrime

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `mem_dom_iff`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

/-- **The domain**: positive edges, positive faces, positive Gram determinant -/
def tetDom : Set EdgeSpace := {y | (0 < y.1 ∧ 0 < y.2.1 ∧ 0 < y.2.2.1 ∧ 0 < y.2.2.2.1 ∧ 0 < y.2.2.2.2.1 ∧ 0 < y.2.2.2.2.2) ∧
  (0 < triDet y.1 y.2.2.1 y.2.2.2.1 ∧ 0 < triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2 ∧
    0 < triDet y.2.1 y.2.2.1 y.2.2.2.2.1 ∧ 0 < triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2) ∧ 0 < gram y}

variable {y : EdgeSpace}

theorem mem_dom_iff (hx : 0 < y.1) (h1 : 0 < triDet y.1 y.2.2.1 y.2.2.2.1) (h2 : 0 < triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2) :
    y ∈ edgeDom ↔ 0 < gram y := by
  have s : 0 < Real.sinh y.1 ^ 2 := pow_pos (Real.sinh_pos_iff.2 hx) 2
  have j := jacobi y
  constructor
  · intro h
    have := h.2.2.2
    exact pos_of_mul_pos_right (by linarith : 0 < Real.sinh y.1 ^ 2 * gram y) s.le
  · intro h
    exact ⟨hx, h1, h2, by have := mul_pos s h; linarith⟩

end EdgeSpace

end

end QOU.TaylorWoodward
