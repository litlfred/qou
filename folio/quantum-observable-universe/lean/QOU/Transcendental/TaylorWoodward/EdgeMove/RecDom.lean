/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeMove.LabelsOfDom

set_option autoImplicit false

/-!
# Moving the first label: `rec_dom`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

/-- the recurrence at points of the domain -/
theorem rec_dom {h : ℝ} (hh : 0 < h) {x : ℕ} {M : ℕ × ℕ × ℕ × ℕ × ℕ} (A : Adm (x, M)) (h0 : pos h (x, M) ∈ edgeDom)
    (h4 : pos h (x + 4, M) ∈ edgeDom) :
    Rec h (pos h (x + 2, M)) (labValue h (x + 4, M)) (labValue h (x + 2, M)) (labValue h (x, M)) := by
  obtain ⟨f, a, b, c, d⟩ := M
  have l0 := labels_of_dom hh h0
  have l4 := labels_of_dom hh h4
  exact rec_first hh A l0.1.2.1 l0.1.2.2 l4.1.1 l0.2.2.1 l0.2.2.2 l4.2.1

end Lab

end

end QOU.TaylorWoodward
