/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.Faces4First13

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `Faces4.first23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem Faces4.first23 (F : Faces4 y) : EdgeSpace.first23 y ∈ faceDom := by
  have h1 := F.t1
  have h0 := F.t0
  refine ⟨F.f0, ?_, ?_⟩ <;> simp only [EdgeSpace.first23, EdgeSpace.swap02, EdgeSpace.swap12, swap23, triDet] at * <;> linarith

end EdgeSpace

end

end QOU.TaylorWoodward
