/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.TetrahedronFold
import QOU.Transcendental.TaylorWoodward.FlatFaces
import QOU.Transcendental.TaylorWoodward.PhaseFlat

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron

The phase tends to `π` times the sum of the lengths of the edges with exterior angle `π`.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem Faces4.dom (F : Faces4 y) : y ∈ faceDom := ⟨F.x0, F.t3, F.t2⟩

end EdgeSpace

end

end QOU.TaylorWoodward
