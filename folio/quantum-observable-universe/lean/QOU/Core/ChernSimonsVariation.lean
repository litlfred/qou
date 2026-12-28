/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The variation of the Chern–Simons form

A connection in dimension three has three components `A i` with values in an algebra, and their
derivatives `D i j = ∂ᵢ Aⱼ`. A trace is a linear form `τ` with `τ (x y) = τ (y x)`. The density of
`τ (A ∧ dA + 2/3 A ∧ A ∧ A)` changes along a direction `B` by twice the pairing of `B` with the
curvature, plus the divergence of a flux. So for a flat connection only the divergence is left.
This holds over every commutative ring, without fractions. -/

set_option autoImplicit false

namespace QOU.Core.ChernSimonsVariation

variable {R 𝔸 : Type*} [CommRing R] [Ring 𝔸] [Algebra R 𝔸] (τ : 𝔸 →ₗ[R] R)

/-- The curvature `∂ᵢ Aⱼ - ∂ⱼ Aᵢ + [Aᵢ, Aⱼ]`. -/
def curvature (A : Fin 3 → 𝔸) (D : Fin 3 → Fin 3 → 𝔸) (i j : Fin 3) : 𝔸 :=
  D i j - D j i + (A i * A j - A j * A i)

/-- The density of the Chern–Simons form `τ (A ∧ dA + 2/3 A ∧ A ∧ A)`. The factor `2/3` of the
triple product cancels the three cyclic orders. -/
def density (A : Fin 3 → 𝔸) (D : Fin 3 → Fin 3 → 𝔸) : R :=
  τ (A 0 * (D 1 2 - D 2 1)) + τ (A 1 * (D 2 0 - D 0 2)) + τ (A 2 * (D 0 1 - D 1 0)) +
    2 * τ (A 0 * (A 1 * A 2 - A 2 * A 1))

/-- The derivative of the density in the direction `B`, where `E i j = ∂ᵢ Bⱼ`. -/
def variation (A B : Fin 3 → 𝔸) (D E : Fin 3 → Fin 3 → 𝔸) : R :=
  τ (B 0 * (D 1 2 - D 2 1) + A 0 * (E 1 2 - E 2 1)) +
    τ (B 1 * (D 2 0 - D 0 2) + A 1 * (E 2 0 - E 0 2)) +
    τ (B 2 * (D 0 1 - D 1 0) + A 2 * (E 0 1 - E 1 0)) +
    2 * τ (B 0 * (A 1 * A 2 - A 2 * A 1) +
      A 0 * (B 1 * A 2 + A 1 * B 2 - (B 2 * A 1 + A 2 * B 1)))

/-- The flux, the vector field of the two-form `-τ (A ∧ B)`. -/
def flux (A B : Fin 3 → 𝔸) : Fin 3 → R :=
  ![τ (A 2 * B 1 - A 1 * B 2), τ (A 0 * B 2 - A 2 * B 0), τ (A 1 * B 0 - A 0 * B 1)]

/-- The divergence of the flux. -/
def fluxDiv (A B : Fin 3 → 𝔸) (D E : Fin 3 → Fin 3 → 𝔸) : R :=
  τ (D 0 2 * B 1 + A 2 * E 0 1 - (D 0 1 * B 2 + A 1 * E 0 2)) +
    τ (D 1 0 * B 2 + A 0 * E 1 2 - (D 1 2 * B 0 + A 2 * E 1 0)) +
    τ (D 2 1 * B 0 + A 1 * E 2 0 - (D 2 0 * B 1 + A 0 * E 2 1))

variable {τ}

/-- **The variation of the Chern–Simons form** is twice the pairing with the curvature, plus a
divergence. -/
theorem variation_eq (hτ : ∀ x y, τ (x * y) = τ (y * x)) (A B : Fin 3 → 𝔸)
    (D E : Fin 3 → Fin 3 → 𝔸) : variation τ A B D E =
      2 * (τ (B 0 * curvature A D 1 2) + τ (B 1 * curvature A D 2 0) +
        τ (B 2 * curvature A D 0 1)) + fluxDiv τ A B D E := by
  simp only [variation, curvature, fluxDiv, map_add, map_sub, mul_add, mul_sub]
  have h1 := hτ (A 0) (B 1 * A 2)
  have h2 := hτ (A 0 * A 1) (B 2)
  have h3 := hτ (A 0) (B 2 * A 1)
  have h4 := hτ (A 0 * A 2) (B 1)
  simp only [mul_assoc] at h1 h2 h3 h4
  linear_combination 2 * h1 + 2 * h2 - 2 * h3 - 2 * h4 - hτ (D 0 2) (B 1) + hτ (D 0 1) (B 2) -
    hτ (D 1 0) (B 2) + hτ (D 1 2) (B 0) - hτ (D 2 1) (B 0) + hτ (D 2 0) (B 1)

/-- For a flat connection the variation is a divergence. -/
theorem variation_eq_fluxDiv (hτ : ∀ x y, τ (x * y) = τ (y * x)) {A : Fin 3 → 𝔸}
    {D : Fin 3 → Fin 3 → 𝔸} (hA : ∀ i j, curvature A D i j = 0) (B : Fin 3 → 𝔸)
    (E : Fin 3 → Fin 3 → 𝔸) : variation τ A B D E = fluxDiv τ A B D E := by
  rw [variation_eq hτ, hA, hA, hA]
  simp

end QOU.Core.ChernSimonsVariation
