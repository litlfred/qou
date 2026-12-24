/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseDerivative
import QOU.Transcendental.TaylorWoodward.OrthantGaussianSymmetry
import QOU.Transcendental.TaylorWoodward.AllTetrahedra

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-! ### Flat tetrahedra -/

theorem th_bdd (y : EdgeSpace) : |edgeAngle y| ≤ Real.pi := by
  unfold edgeAngle; rw [abs_of_nonneg (Real.arccos_nonneg _)]; exact Real.arccos_le_pi _

end EdgeSpace

end

end QOU.TaylorWoodward
