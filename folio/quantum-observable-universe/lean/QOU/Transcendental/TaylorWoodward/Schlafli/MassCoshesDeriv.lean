/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.Moment₂Symm

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `mass_coshes_deriv`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

theorem mass_coshes_deriv (y : EdgeSpace) :
    HasDerivAt (fun t => mass (coshes (shift y t))) (-2 * Real.sinh y.1 * moment₂ (coshes y) 0 1) 0 := by
  have d := mass_deriv (C := fun t => coshes (shift y t)) (C' := fun t => dcoshes (y.1 + t)) (fun t => coshes_unital _)
    (coshes_deriv y) (dcoshes_continuous y.1) 0
  refine d.congr_deriv ?_
  dsimp only
  rw [dcoshes_sum, moment₂_symm _ 1 0, shift_zero, add_zero]
  ring

end EdgeSpace

end

end QOU.TaylorWoodward
