/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.IsOpenOpenOrthant

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `isClosed_nonneg`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

theorem isClosed_nonneg : IsClosed {s : Fin 4 → ℝ | ∀ i, 0 ≤ s i} := by
  have : {s : Fin 4 → ℝ | ∀ i, 0 ≤ s i} = ⋂ i, {s | 0 ≤ s i} := by ext; simp
  rw [this]; exact isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)

end

end QOU.TaylorWoodward
