/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseSymmetry
import QOU.Transcendental.TaylorWoodward.PhaseFlat
import QOU.Transcendental.TaylorWoodward.AllTetrahedra

set_option autoImplicit false

/-!
# The phase of a tetrahedron

`phase y = ∑ l θ - 2 gvol y`, the sum over the six edges of the length times the exterior angle, minus twice the
volume. By Schläfli's formula its derivative in an edge is the exterior angle there, it is invariant under the
symmetries of the tetrahedron, and it has the limit `π (f + a + c)` at a flat tetrahedron: it is the function in
the asymptotics (`phase_isPhase`).
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- the phase has the properties used in the asymptotics -/
theorem phase_isPhase : IsPhase phase where
  deriv := fun _ h => phase_deriv h
  s12 := fun y _ => by rw [phase, phase, angleSum_swap12, gvol_swap12]
  s01 := fun y _ => by rw [phase, phase, angleSum_swap01, gvol_swap01]
  s23 := fun y _ => by rw [phase, phase, angleSum_swap23, gvol_swap23]
  flat := fun _ _ _ hf ha hc h1 h2 h3 => phase_flat hf ha hc h1 h2 h3

end EdgeSpace

end

end QOU.TaylorWoodward
