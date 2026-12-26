/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Levels.EDivNeOneOfLatLevel

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `integrand_add_tau`

The level of a point, the sum of its coordinates in the real basis `1`, `τ`.

Archimedean step: T3 `integrand_add_tau`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem integrand_add_tau {z τ y : ℂ} {A B : ι → ℂ} (h : τ.im ≠ 0) (hA' : ∀ i, 0 < latLevel τ (y + A i))
    (hB : ∀ i, ¬ LatCone τ (y + B i - 1)) (hB' : ∀ i, e (y + B i) ≠ 1) :
    integrand z A B τ (y + τ) = e z * (∏ i, (1 - e (y + A i)) / (1 - e (y + B i))) * integrand z A B τ y := by
  have hs : τ ∈ slitPlane := Or.inr h
  have hτ0 := slitPlane_ne_zero hs
  unfold integrand
  rw [show (y + τ) * z / τ = y * z / τ + z by field_simp, e_add]
  have : ∀ i, faddeevPhi (y + τ + A i) τ * faddeevRecip (y + τ + B i) τ =
      (1 - e (y + A i)) / (1 - e (y + B i)) * (faddeevPhi (y + A i) τ * faddeevRecip (y + B i) τ) := fun i => by
    rw [show y + τ + A i = y + A i + τ by ring, show y + τ + B i = y + B i + τ by ring, faddeevPhi_add_tau hs (not_cone_neg h (hA' i)),
      faddeevRecip_add_tau hs (hB i)]
    have := sub_ne_zero.2 (hB' i).symm
    field_simp
  rw [Finset.prod_congr rfl fun i _ => this i, Finset.prod_mul_distrib]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
