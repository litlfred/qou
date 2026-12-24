/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseSymmetry.GvolSwap12

set_option autoImplicit false

/-!
# The symmetries of the phase: `gvol_swap01`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem gvol_swap01 (y : EdgeSpace) : gvol (swap01 y) = gvol y :=
  gvol_perm (gram_swap01 y) (Equiv.swap 0 1) fun i j => by
    fin_cases i <;> fin_cases j <;> simp [coshes, swap12, swap01, swap23, Equiv.swap_apply_def]

end EdgeSpace

end

end QOU.TaylorWoodward
