/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatSigns.CosPsi

set_option autoImplicit false

/-!
# The sign of the oscillation: `rec_domF`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint EdgeSpace

noncomputable section

variable {p q r σ : ℝ}

theorem rec_domF {h : ℝ} (hh : 0 < h) {x : ℕ} {M : ℕ × ℕ × ℕ × ℕ × ℕ} (A : Lab.Adm (x, M)) (h0 : Lab.pos h (x, M) ∈ faceDom)
    (h4 : Lab.pos h (x + 4, M) ∈ faceDom) :
    Rec h (Lab.pos h (x + 2, M)) (Lab.labValue h (x + 4, M)) (Lab.labValue h (x + 2, M)) (Lab.labValue h (x, M)) := by
  obtain ⟨f, a, b, c, d⟩ := M
  have t : ∀ {x a b : ℕ}, 0 < triDet (len h x) (len h a) (len h b) → x ≤ a + b ∧ a ≤ x + b ∧ b ≤ x + a := fun H => by
    have t1 := triangle_of_triDet (len_pos hh _) (len_pos hh _) (len_pos hh _) H
    exact ⟨len_lt hh t1.1, len_lt hh t1.2.1, len_lt hh t1.2.2⟩
  have l1 := t h0.2.1
  have l2 := t h0.2.2
  have l3 := t h4.2.1
  have l4 := t h4.2.2
  exact Lab.rec_first hh A l1.2.1 l1.2.2 l3.1 l2.2.1 l2.2.2 l4.1

end

end QOU.TaylorWoodward
