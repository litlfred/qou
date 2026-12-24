/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseSymmetry.GvolSwap01

set_option autoImplicit false

/-!
# The symmetries of the phase: `gvol_swap23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem gvol_swap23 (y : EdgeSpace) : gvol (swap23 y) = gvol y :=
  gvol_perm (gram_swap23 y) (Equiv.swap 2 3) fun i j => by
    fin_cases i <;> fin_cases j <;> simp [coshes, swap12, swap01, swap23, Equiv.swap_apply_def]

end EdgeSpace

end

end QOU.TaylorWoodward
