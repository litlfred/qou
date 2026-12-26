/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.MemBallIff

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `univ12`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace} {r : ℝ}

theorem univ12 (H : IsPhase Φ) {p : EdgeSpace} (hp : p ∈ tetDom) (G : Good Φ univ p) : Good Φ univ (EdgeSpace.swap12 p) :=
  G.swap12 H hp fun _ _ => mem_univ _

end Lab

end

end QOU.TaylorWoodward
