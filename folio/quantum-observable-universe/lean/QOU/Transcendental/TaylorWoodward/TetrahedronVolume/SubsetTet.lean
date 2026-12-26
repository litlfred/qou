/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.Step

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `subset_tet`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

theorem subset_tet (p : Fin 4 → H3) : coneSet p openOrthant ⊆ tet p := by
  rintro q ⟨s, hs, e⟩ S ⟨hS, hp⟩
  have hs : ∀ i, 0 < s i := hs
  obtain ⟨q1, m1, r1, h1, e1⟩ := step hS (hp 0) (hp 1) (hs 0) (hs 1)
  obtain ⟨q2, m2, r2, h2, e2⟩ := step hS m1 (hp 2) h1 (hs 2)
  obtain ⟨q3, m3, r3, h3, e3⟩ := step hS m2 (hp 3) h2 (hs 3)
  have : q3 = q := by
    refine eq_of_smul_vec h3 q.pos ?_
    rw [← ray_eq, ← e, comb_eq, Fin.sum_univ_four, e3, e2, e1]
  rwa [← this]

end

end QOU.TaylorWoodward
