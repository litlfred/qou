/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.Faces4Swap02

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `Faces4.first03`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem Faces4.first03 (F : Faces4 y) : EdgeSpace.first03 y ∈ faceDom :=
  ⟨F.c0, by have := F.t2; simp only [EdgeSpace.first03, EdgeSpace.swap12, swap23, triDet] at *; linarith,
    by have := F.t1; simp only [EdgeSpace.first03, EdgeSpace.swap12, swap23, triDet] at *; linarith⟩

end EdgeSpace

end

end QOU.TaylorWoodward
