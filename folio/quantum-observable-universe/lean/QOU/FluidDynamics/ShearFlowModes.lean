/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# A shear flow does not transport itself

`shear_advection_eq_zero`: if the direction of a velocity field is orthogonal to every wave
vector it carries, its advection is zero mode by mode.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.RoughShear

open Finset

/-- **A shear flow does not transport itself.** In Fourier modes a field `v_k ∈ R³` whose
direction is orthogonal to every wave vector it carries has zero advection:
`∑_{k ∈ F} (v_k · (m - k)) v_{m-k} = 0`. -/
theorem shear_advection_eq_zero {R ι : Type*} [CommRing R] [Fintype ι] (F : Finset (ι → R))
    (a : (ι → R) → R) (e : ι → R) (he : ∀ k ∈ F, ∑ i, e i * k i = 0) (m : ι → R)
    (hm : ∑ i, e i * m i = 0) (i : ι) :
    ∑ k ∈ F, (∑ j, a k * e j * (m j - k j)) * (a (m - k) * e i) = 0 := by
  refine sum_eq_zero fun k hk => ?_
  have : ∑ j, a k * e j * (m j - k j) = a k * (∑ j, e j * m j - ∑ j, e j * k j) := by
    rw [← sum_sub_distrib, mul_sum]; exact sum_congr rfl fun j _ => by ring
  rw [this, hm, he k hk]; ring

end QOU.FluidDynamics.RoughShear
