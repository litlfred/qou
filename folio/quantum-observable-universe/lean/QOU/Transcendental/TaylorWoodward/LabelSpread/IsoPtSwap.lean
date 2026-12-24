/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpread.StDown

set_option autoImplicit false

/-!
# From isosceles labels to all labels: `IsoPt.swap`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- isosceles points -/
def IsoPt (p : EdgeSpace) : Prop := p ∈ tetDom ∧ p.2.2.2.1 = p.2.2.1 ∧ p.2.2.2.2.2 = p.2.2.2.2.1

theorem IsoPt.swap (h : IsoPt p) : IsoPt (EdgeSpace.swap23 p) := ⟨swap23_mem h.1, h.2.2, h.2.1⟩

end Lab

end

end QOU.TaylorWoodward
