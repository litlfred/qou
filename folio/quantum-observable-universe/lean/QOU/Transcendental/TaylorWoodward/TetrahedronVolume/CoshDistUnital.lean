/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.IsClosedNonneg

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `coshDist_unital`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

/-- the matrix `cosh (dist (p i) (p j))` -/
def coshDist (p : Fin 4 → H3) (i j : Fin 4) : ℝ := Real.cosh (dist (p i) (p j))

theorem coshDist_unital (p : Fin 4 → H3) : Unital (coshDist p) :=
  ⟨fun i j => by rw [coshDist, coshDist, dist_comm], fun i => by rw [coshDist, dist_self, Real.cosh_zero], fun _ _ => (Real.cosh_pos _).le⟩

end

end QOU.TaylorWoodward
