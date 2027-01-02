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
    (∀ (F : Finset (Fin 3 → ℝ)) (a : (Fin 3 → ℝ) → ℝ) (e : Fin 3 → ℝ),
      (∀ k ∈ F, ∑ i, e i * k i = 0) → ∀ m : Fin 3 → ℝ, ∑ i, e i * m i = 0 → ∀ i,
      ∑ k ∈ F, (∑ j, a k * e j * (m j - k j)) * (a (m - k) * e i) = 0) ∧
    2 ≤ dimH {x : Fin 3 → ℝ | ¬ ContinuousAt jump x} ∧
    ∀ w t a : ℝ, Filter.Tendsto (fun ν : ℝ => Real.exp (-(ν * w ^ 2 * t)) * a) (nhds 0) (nhds a) :=
  ⟨fun F a e he m hm i => shear_advection_eq_zero F a e he m hm i, two_le_dimH,
    viscous_mode_tendsto⟩

end QOU.FluidDynamics.RoughShear
