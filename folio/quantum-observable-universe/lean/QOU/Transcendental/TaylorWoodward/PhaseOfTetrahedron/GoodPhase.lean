/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseOfTetrahedron.PhaseIsPhase

set_option autoImplicit false

/-!
# The phase of a tetrahedron: `good_phase`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

/-- the asymptotics at every nondegenerate tetrahedron -/
theorem good_phase {p : EdgeSpace} (hp : p ∈ EdgeSpace.tetDom) : Lab.Good EdgeSpace.phase univ p :=
  Lab.good_univ EdgeSpace.phase_isPhase hp

end

end QOU.TaylorWoodward
