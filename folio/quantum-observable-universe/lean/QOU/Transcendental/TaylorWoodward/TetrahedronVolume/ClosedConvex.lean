/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.MemClosed

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `closed_convex`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

theorem closed_convex (p : Fin 4 → H3) : GeodConvex (coneSet p closedOrthant) := by
  intro x hx y hy z hz
  obtain ⟨s, ⟨s1, s2⟩, es⟩ := mem_closed.1 hx
  obtain ⟨t, ⟨t1, t2⟩, et⟩ := mem_closed.1 hy
  obtain ⟨α, β, ha, hb, hab, e⟩ := comb_of_between hz
  refine mem_closed.2 ⟨α • s + β • t, ⟨fun i => add_nonneg (mul_nonneg ha (s1 i)) (mul_nonneg hb (t1 i)), fun h => ?_⟩, ?_⟩
  · have k : ∀ i, α * s i = 0 ∧ β * t i = 0 := fun i => by
      have := congrFun h i
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at this
      have a := mul_nonneg ha (s1 i)
      have b := mul_nonneg hb (t1 i)
      exact ⟨by linarith, by linarith⟩
    rcases ha.eq_or_lt with a | a
    · have b : 0 < β := by linarith
      exact t2 (funext fun i => (mul_eq_zero.1 (k i).2).resolve_left b.ne')
    · exact s2 (funext fun i => (mul_eq_zero.1 (k i).1).resolve_left a.ne')
  · rw [map_add, map_smul, map_smul, es, et, e]

end

end QOU.TaylorWoodward
