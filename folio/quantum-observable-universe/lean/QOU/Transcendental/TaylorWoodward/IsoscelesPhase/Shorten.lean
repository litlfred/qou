/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.PosOfMem

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `shorten`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

/-- the edge `01` can be shortened -/
theorem shorten {x t : ℝ} {q : ℝ × ℝ × ℝ} (h : toEdge (x, q) ∈ tetDom) (t0 : 0 ≤ t) (tx : t ≤ x) :
    ((t, q) : IsoSpace) ∈ isoDom ∧ 0 < 2 * Real.cosh q.2.1 ^ 2 - 1 - Real.cosh t := by
  have P := pos_of_mem h
  have d := ((mem_iff P).1 h).2
  have c : Real.cosh t ≤ Real.cosh x := Real.cosh_le_cosh.2 (by rwa [abs_of_nonneg t0, abs_of_nonneg (t0.trans tx)])
  have c1 := Real.one_le_cosh t
  have F := (Real.one_le_cosh q.1)
  have q2 : iN 0 ((t, q) : IsoSpace) ^ 2 < iD ((t, q) : IsoSpace) := by
    simp only [iN, iD, Real.cosh_zero] at d ⊢
    have key : (Real.cosh x + 1) * ((Real.cosh x + 1) * (Real.cosh q.1 ^ 2 - 1) - 4 * Real.cosh q.2.1 * Real.cosh q.2.2 * Real.cosh q.1 +
        2 * (Real.cosh q.2.1 ^ 2 + Real.cosh q.2.2 ^ 2)) < 0 := by nlinarith
    have neg := neg_of_mul_neg_right key (by linarith : (0 : ℝ) ≤ Real.cosh x + 1)
    have : (Real.cosh t + 1) * ((Real.cosh t + 1) * (Real.cosh q.1 ^ 2 - 1) - 4 * Real.cosh q.2.1 * Real.cosh q.2.2 * Real.cosh q.1 +
        2 * (Real.cosh q.2.1 ^ 2 + Real.cosh q.2.2 ^ 2)) < 0 := by
      refine mul_neg_of_pos_of_neg (by linarith) (lt_of_le_of_lt ?_ neg)
      have : (Real.cosh t + 1) * (Real.cosh q.1 ^ 2 - 1) ≤ (Real.cosh x + 1) * (Real.cosh q.1 ^ 2 - 1) :=
        mul_le_mul_of_nonneg_right (by linarith) (by nlinarith)
      linarith
    nlinarith
  exact ⟨⟨(sq_nonneg _).trans_lt q2, q2⟩, by have := P.2; dsimp only at this; linarith⟩

end IsoSpace

end

end QOU.TaylorWoodward
