/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.Faces4Swap12

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `Faces4.swap02`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem Faces4.swap02 (F : Faces4 y) : EdgeSpace.swap02 y ∈ faceDom :=
  ⟨F.b0, by have := F.t3; simp only [EdgeSpace.swap02, triDet] at *; linarith, by have := F.t0; simp only [EdgeSpace.swap02, triDet] at *; linarith⟩

end EdgeSpace

end

end QOU.TaylorWoodward
