/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.VolConeSet

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `isOpen_openOrthant`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

theorem isOpen_openOrthant : IsOpen openOrthant := by
  have : openOrthant = ⋂ i, {s | 0 < s i} := by ext; simp [openOrthant]
  rw [this]; exact isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (continuous_apply i)

end

end QOU.TaylorWoodward
