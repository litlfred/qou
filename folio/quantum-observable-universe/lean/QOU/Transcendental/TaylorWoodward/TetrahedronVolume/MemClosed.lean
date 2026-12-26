/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.CombEq

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `mem_closed`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

theorem mem_closed {q : H3} : q ∈ coneSet p closedOrthant ↔ ∃ s ∈ closedOrthant, comb (fun i => coneVec (p i)) s = coneVec q := by
  have t := q.pos
  constructor
  · rintro ⟨s, ⟨h1, h2⟩, e⟩
    refine ⟨q.t⁻¹ • s, ⟨fun i => mul_nonneg (inv_pos.2 t).le (h1 i), smul_ne_zero (inv_pos.2 t).ne' h2⟩, ?_⟩
    rw [map_smul, e]; rfl
  · rintro ⟨s, ⟨h1, h2⟩, e⟩
    refine ⟨q.t • s, ⟨fun i => mul_nonneg t.le (h1 i), smul_ne_zero t.ne' h2⟩, ?_⟩
    rw [map_smul, e, ray_eq]

end

end QOU.TaylorWoodward
