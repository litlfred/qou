/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseSymmetry.Th23

set_option autoImplicit false

/-!
# The symmetries of the phase: `gvol_perm`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem gvol_perm {z : EdgeSpace} (g : gram z = gram y) (σ : Equiv.Perm (Fin 4)) (h : ∀ i j, coshes z i j = coshes y (σ i) (σ j)) :
    gvol z = gvol y := by
  unfold gvol
  rw [g, show coshes z = fun i j => coshes y (σ i) (σ j) from funext fun i => funext fun j => h i j, mass_perm]

end EdgeSpace

end

end QOU.TaylorWoodward
