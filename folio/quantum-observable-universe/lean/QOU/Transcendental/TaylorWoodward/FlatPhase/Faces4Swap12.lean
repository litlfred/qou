/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.IsOpenFaces4

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `Faces4.swap12`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem Faces4.swap12 (F : Faces4 y) : EdgeSpace.swap12 y ∈ faceDom :=
  ⟨F.a0, by have := F.t3; simp only [EdgeSpace.swap12, triDet] at *; linarith, by have := F.t1; simp only [EdgeSpace.swap12, triDet] at *; linarith⟩

end EdgeSpace

end

end QOU.TaylorWoodward
