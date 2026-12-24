/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Integrand.FaddeevPhiZero

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `inv_faddeevPhi`

The integrand of the state integral, with the reciprocals continued.

Archimedean step: T3 `inv_faddeevPhi`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- the integrand -/
noncomputable def rawIntegrand (z : ℂ) (A B : ι → ℂ) (τ y : ℂ) : ℂ := (∏ i, faddeevPhi (y + A i) τ * (faddeevPhi (y + B i) τ)⁻¹) * e (y * z / τ)

/-- `1/Φ` is `Φ` at the reflected point, up to a Gaussian; so it is analytic off the zeros of `Φ`. -/
noncomputable def faddeevRecip (y τ : ℂ) : ℂ :=
  faddeevPhi (1 + τ - y) τ * (faddeevPhi ((1 + τ) / 2) τ ^ 2)⁻¹ * e (-((y - (1 + τ) / 2) ^ 2 / (2 * τ)))

theorem inv_faddeevPhi {y τ : ℂ} (h : τ ∈ slitPlane) (h1 : ¬ LatCone τ (-y)) (h2 : ¬ LatCone τ (-(1 + τ - y))) :
    (faddeevPhi y τ)⁻¹ = faddeevRecip y τ := by
  have hn := faddeevPhi_ne_zero h h1 h2
  have hG := pow_ne_zero 2 (faddeevPhi_strip_ne_zero h (half_in h).1 (half_in h).2)
  have := inversion h h1 h2
  unfold faddeevRecip
  rw [e_neg, inv_eq_iff_eq_inv, mul_inv, mul_inv, inv_inv, inv_inv, eq_comm, mul_assoc, ← this]
  have h3 : faddeevPhi (1 + τ - y) τ ≠ 0 := by
    intro h0; rw [h0, mul_zero] at this; exact mul_ne_zero hG (e_ne_zero _) this.symm
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
