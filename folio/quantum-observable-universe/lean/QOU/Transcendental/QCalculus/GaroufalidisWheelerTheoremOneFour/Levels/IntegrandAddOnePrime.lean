/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Levels.IntegrandAddOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `integrand_add_one'`

The level of a point, the sum of its coordinates in the real basis `1`, `τ`.

Archimedean step: T3 `integrand_add_one'`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- the same, written with `e(-y/τ)`, which is what stays bounded at the lower end of a line -/
theorem integrand_add_one' {z τ y : ℂ} {A B : ι → ℂ} (h : τ.im ≠ 0) (hA' : ∀ i, 0 < latLevel τ (y + A i))
    (hB : ∀ i, ¬ LatCone τ (y + B i - τ)) (hB' : ∀ i, e ((y + B i) / τ) ≠ 1) :
    integrand z A B τ (y + 1) = e ((z + ∑ i, (A i - B i)) / τ) *
      (∏ i, (1 - e (-((y + A i) / τ))) / (1 - e (-((y + B i) / τ)))) * integrand z A B τ y := by
  rw [integrand_add_one h hA' hB hB', add_div, e_add]
  have hesum : e ((∑ i, (A i - B i)) / τ) = ∏ i, e ((A i - B i) / τ) := by
    unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [Finset.sum_div, Finset.mul_sum, exp_sum]
  rw [hesum, mul_assoc (e (z / τ)) (∏ i, e ((A i - B i) / τ)), ← Finset.prod_mul_distrib]
  congr 2
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [e_neg, e_neg, show (A i - B i) / τ = (y + A i) / τ - (y + B i) / τ by ring, e_sub]
  have h1 := e_ne_zero ((y + A i) / τ)
  have h2 := e_ne_zero ((y + B i) / τ)
  have h3 := sub_ne_zero.2 (hB' i).symm
  have h4 : 1 - (e ((y + B i) / τ))⁻¹ ≠ 0 := by
    rw [sub_ne_zero, ne_comm, inv_ne_one]; exact hB' i
  have h5 := sub_ne_zero.2 (hB' i)
  field_simp
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
