/-
  Copyright (c) 2026 litlfred. All rights reserved.
  Audit: docs/audits/2026-12-18-muon-g2-six-step.md

  The tree-level magnetic response of the electron.

  The electron word `e = σ₀σ₁σ₀` and the chiral vertex `V = σ₀σ₁⁻¹` of the photon
  `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` satisfy `σ₁⁻¹ (e V) σ₁ = e` from the braid relation
  alone. Hence for EVERY trace (any `R`-linear map with `tr (x y) = tr (y x)`), the `φ₀₁`
  response of the electron equals its bare trace: `tr (e V) = tr e`. In the notation of
  `computations/probes/muon_g2_2026_12_18/attackA1/PREREGISTRATION.md` (D2) this is
  `ρ(e) = 1`, i.e. `g_e = 2` at tree level under D3,
  for every `q` and every trace. Nothing here uses the Hecke relation, an order, ℝ, a
  division or a matrix.

  Ring-first: `[CommRing R] [Ring A] [Algebra R A]`; `σ₁` is a unit of `A`.

-/
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Group.Units.Basic

set_option autoImplicit false

namespace QOU.StandardModel.LeptonGFactorTree

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- From the braid relation: `σ₁⁻¹ (σ₀σ₁σ₀) = σ₀σ₁`. -/
theorem inv_mul_electron (s0 : A) (s1 : Aˣ)
    (braid : s0 * (s1 : A) * s0 = (s1 : A) * s0 * (s1 : A)) :
    ((s1⁻¹ : Aˣ) : A) * (s0 * (s1 : A) * s0) = s0 * (s1 : A) := by
  rw [braid, ← mul_assoc, ← mul_assoc, Units.inv_mul, one_mul]

/-- **The magnetic vertex conjugates the electron to itself:** `σ₁⁻¹ (e V) σ₁ = e`. -/
theorem electron_vertex_conj (s0 : A) (s1 : Aˣ)
    (braid : s0 * (s1 : A) * s0 = (s1 : A) * s0 * (s1 : A)) :
    ((s1⁻¹ : Aˣ) : A) * ((s0 * (s1 : A) * s0) * (s0 * ((s1⁻¹ : Aˣ) : A))) * (s1 : A)
      = s0 * (s1 : A) * s0 := by
  have h := inv_mul_electron s0 s1 braid
  calc ((s1⁻¹ : Aˣ) : A) * ((s0 * (s1 : A) * s0) * (s0 * ((s1⁻¹ : Aˣ) : A))) * (s1 : A)
      = (((s1⁻¹ : Aˣ) : A) * (s0 * (s1 : A) * s0)) * s0 * (((s1⁻¹ : Aˣ) : A) * (s1 : A)) := by
        simp only [mul_assoc]
    _ = s0 * (s1 : A) * s0 := by rw [h, Units.inv_mul, mul_one]

/-- A trace is invariant under conjugation by a unit. -/
theorem trace_conj_unit (tr : A →ₗ[R] R) (hcyc : ∀ x y : A, tr (x * y) = tr (y * x))
    (u : Aˣ) (x : A) : tr (((u⁻¹ : Aˣ) : A) * x * (u : A)) = tr x := by
  rw [mul_assoc, hcyc, mul_assoc, Units.mul_inv, mul_one]

/-- **Tree-level electron response (D2: `ρ(e) = 1`).** For every trace, the coefficient of
`φ₀₁` in `tr (e · γ(φ))`, which is `tr (e V)`, equals the bare trace `tr e`. -/
theorem electron_magnetic_response_eq_trace (tr : A →ₗ[R] R)
    (hcyc : ∀ x y : A, tr (x * y) = tr (y * x)) (s0 : A) (s1 : Aˣ)
    (braid : s0 * (s1 : A) * s0 = (s1 : A) * s0 * (s1 : A)) :
    tr ((s0 * (s1 : A) * s0) * (s0 * ((s1⁻¹ : Aˣ) : A))) = tr (s0 * (s1 : A) * s0) := by
  rw [← trace_conj_unit tr hcyc s1, electron_vertex_conj s0 s1 braid]

end QOU.StandardModel.LeptonGFactorTree
