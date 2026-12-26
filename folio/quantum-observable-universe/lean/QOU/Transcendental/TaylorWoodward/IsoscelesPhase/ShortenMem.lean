/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.Shorten

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `shorten_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem shorten_mem {x t : ℝ} {q : ℝ × ℝ × ℝ} (h : toEdge (x, q) ∈ tetDom) (t0 : 0 < t) (tx : t ≤ x) :
    toEdge (t, q) ∈ tetDom := by
  obtain ⟨a, b⟩ := shorten h t0.le tx
  have P := pos_of_mem h
  exact (mem_iff (y := (t, q)) ⟨⟨t0, P.1.2⟩, b⟩).2 a

end IsoSpace

end

end QOU.TaylorWoodward
