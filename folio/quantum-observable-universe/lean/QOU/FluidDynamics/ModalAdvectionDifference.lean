/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.FluidDynamics.ModalEstimates

/-!
# The difference of two advections in the Fourier model

`advection F c v` has the modes `∑_{k ∈ F} c m k · v_k · v_{m-k}`. With `|c m k| ≤ |w_k|` it is
bounded by the majorant of `|Dv| · |v|`, and the difference of two advections splits into two
such terms. Over an ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ModalEstimates

open Finset

variable {ι K : Type*} [AddCommGroup ι] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The bilinear advection with kernel `c`. -/
def bil (F : Finset ι) (c : ι → ι → K) (u v : ι → K) (m : ι) : K :=
  ∑ k ∈ F, c m k * u k * v (m - k)

theorem abs_bil_le {F : Finset ι} {c : ι → ι → K} {w : ι → K} (hc : ∀ m k, |c m k| ≤ |w k|)
    (u v : ι → K) (m : ι) : |bil F c u v m| ≤ majorant F (fun k => w k * u k) v m := by
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun k _ => ?_)
  rw [abs_mul, abs_mul, abs_mul]
  have := hc m k
  gcongr

theorem bil_sub (F : Finset ι) (c : ι → ι → K) (u v : ι → K) (m : ι) :
    bil F c u u m - bil F c v v m
      = bil F c u (fun k => u k - v k) m + bil F c (fun k => u k - v k) v m := by
  simp only [bil, ← sum_sub_distrib, ← sum_add_distrib]
  exact sum_congr rfl fun k _ => by ring

end QOU.FluidDynamics.ModalEstimates
