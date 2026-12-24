/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.Faces4First03

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `Faces4.first13`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem Faces4.first13 (F : Faces4 y) : EdgeSpace.first13 y ∈ faceDom :=
  ⟨F.d0, by have := F.t2; simp only [EdgeSpace.first13, EdgeSpace.swap02, swap23, triDet] at *; linarith,
    by have := F.t0; simp only [EdgeSpace.first13, EdgeSpace.swap02, swap23, triDet] at *; linarith⟩

end EdgeSpace

end

end QOU.TaylorWoodward
