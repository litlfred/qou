/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.Univ12

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `univ23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace} {r : ℝ}

theorem univ23 (H : IsPhase Φ) {p : EdgeSpace} (hp : p ∈ tetDom) (G : Good Φ univ p) : Good Φ univ (EdgeSpace.swap23 p) :=
  G.swap23 H hp fun _ _ => mem_univ _

end Lab

end

end QOU.TaylorWoodward
