/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Integrand.AnalyticAtFaddeevRecip

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `integrand_reflect`

The integrand of the state integral, with the reciprocals continued.

Archimedean step: T3 `integrand_reflect`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- the reflected form of the integrand: the right factor for the lower end of the contour -/
theorem integrand_reflect {z τ y : ℂ} {A B : ι → ℂ} (h : τ ∈ slitPlane) :
    integrand z A B τ y = e (∑ i, (A i - B i) * (A i + B i - 1 - τ) / (2 * τ)) *
      (∏ i, faddeevPhi (1 + τ - (y + B i)) τ * faddeevRecip (1 + τ - (y + A i)) τ) * e (y * (z + ∑ i, (A i - B i)) / τ) := by
  have hτ0 := slitPlane_ne_zero h
  have hesum : ∀ f : ι → ℂ, e (∑ i, f i) = ∏ i, e (f i) := fun f => by
    unfold QOU.QCalculus.GaroufalidisWheelerSlash.e; rw [Finset.mul_sum, exp_sum]
  have key : ∀ i, faddeevPhi (y + A i) τ * faddeevRecip (y + B i) τ = faddeevPhi (1 + τ - (y + B i)) τ * faddeevRecip (1 + τ - (y + A i)) τ *
      (e ((A i - B i) * (A i + B i - 1 - τ) / (2 * τ)) * e (y * (A i - B i) / τ)) := fun i => by
    unfold faddeevRecip
    rw [show 1 + τ - (1 + τ - (y + A i)) = y + A i by ring]
    have : e (-((y + B i - (1 + τ) / 2) ^ 2 / (2 * τ))) = e (-((1 + τ - (y + A i) - (1 + τ) / 2) ^ 2 / (2 * τ))) *
        (e ((A i - B i) * (A i + B i - 1 - τ) / (2 * τ)) * e (y * (A i - B i) / τ)) := by
      rw [← e_add, ← e_add]; congr 1; field_simp; ring
    rw [this]; ring
  unfold integrand
  rw [Finset.prod_congr rfl fun i _ => key i, Finset.prod_mul_distrib, Finset.prod_mul_distrib (f := fun i => e _), ← hesum, ← hesum,
    mul_add y z, add_div, e_add, Finset.mul_sum, Finset.sum_div]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
