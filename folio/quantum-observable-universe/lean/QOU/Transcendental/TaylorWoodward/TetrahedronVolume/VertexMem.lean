/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.ClosedConvex

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `vertex_mem`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

theorem vertex_mem (p : Fin 4 → H3) (a : Fin 4) : p a ∈ coneSet p closedOrthant := by
  refine mem_closed.2 ⟨Pi.single a 1, ⟨fun i => ?_, fun h => ?_⟩, ?_⟩
  · by_cases h : i = a
    · subst h; simp
    · simp [h]
  · have := congrFun h a; simp at this
  · rw [comb_eq, Finset.sum_eq_single a]
    · simp
    · intro b _ h; simp [h]
    · simp

end

end QOU.TaylorWoodward
