/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.FluidDynamics.ShearFlowModes
import QOU.Transcendental.FluidDynamics.RoughShear.TwoLeDimH
import QOU.Transcendental.FluidDynamics.RoughShear.ViscousModeTendsto

/-!
# The rough shear flow, in one statement

Archimedean step: T3 `rough_shear_flow` (the steps of this folder together)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.RoughShear

open Finset

/-- **A shear flow with a jump**: shear flows have no advection, the jump flow is discontinuous on
a set of dimension at least `2`, and each mode of the viscous flow tends to its initial value as
the viscosity vanishes. -/
theorem rough_shear_flow :
    (∀ (F : Finset (Fin 3 → ℝ)) (a : (Fin 3 → ℝ) → ℂ) (e : Fin 3 → ℝ),
      (∀ k ∈ F, ∑ i, e i * k i = 0) → ∀ m : Fin 3 → ℝ, ∑ i, e i * m i = 0 → ∀ i,
      ∑ k ∈ F, (∑ j, a k * (e j : ℂ) * ((m j : ℂ) - (k j : ℂ))) * (a (m - k) * (e i : ℂ)) = 0) ∧
    2 ≤ dimH {x : Fin 3 → ℝ | ¬ ContinuousAt jump x} ∧
    ∀ w t a : ℝ, Filter.Tendsto (fun ν : ℝ => Real.exp (-(ν * w ^ 2 * t)) * a) (nhds 0) (nhds a) :=
  ⟨fun F a e he m hm i => sum_eq_zero fun k hk => by
    have h0 : ∑ j, (e j : ℂ) * ((m j : ℂ) - (k j : ℂ)) = 0 := by
      have h : ∑ j, e j * (m j - k j) = 0 := by
        simp only [mul_sub, sum_sub_distrib, hm, he k hk, sub_zero]
      exact_mod_cast congrArg (fun r : ℝ => (r : ℂ)) h
    have h1 : ∑ j, a k * (e j : ℂ) * ((m j : ℂ) - (k j : ℂ)) = 0 := by
      simp only [mul_assoc, ← mul_sum, h0, mul_zero]
    rw [h1, zero_mul], two_le_dimH, viscous_mode_tendsto⟩

end QOU.FluidDynamics.RoughShear
