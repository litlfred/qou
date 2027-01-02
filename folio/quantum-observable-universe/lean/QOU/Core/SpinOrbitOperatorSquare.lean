/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.NoncommRing

/-!
# The spin–orbit operator squares to `L² − σ·L` (bean `qou-zf1b`)

Operator-level companion to `QOU.Core.SpinOrbitSignBookkeeping`, which works with the
eigenvalue `κ` as a scalar. Here `κ` is derived from operators, in an arbitrary (noncommutative)
ring `R` with a central `i`, `i² = −1`:

* `σ₁, σ₂, σ₃` satisfy the Pauli relations `σ_a² = 1`, `σ_a σ_b = i σ_c` (cyclic),
  `σ_b σ_a = −i σ_c`;
* `L₁, L₂, L₃` satisfy `[L_a, L_b] = i L_c` (cyclic);
* every `σ_a` commutes with every `L_b`.

`spinOrbit_sq`: `(σ·L)² = L² − σ·L`.

`spinOrbit_K_sq`: for `K = σ·L + 1` and `2J_a = 2L_a + σ_a` (stated without fractions),
`(2K)² = (2J)² + 1`. On total angular momentum `j`, `(2J)² = 4j(j+1)`, so `κ² = (j + ½)²` and
`κ = ±(j + ½)`. This is the operator origin of the `κ` used in
`QOU.Core.DiracCoulombLevelReduction`; no hypothesis about the Coulomb operator enters.

What stays an input is the level formula `N = n_r + √(κ² − α²)`, which needs the radial Dirac
operator (H1 / H1′ in `DiracCoulombLevelReduction`). No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Core.SpinOrbitOperatorSquare

variable {R : Type*} [Ring R]

theorem spinOrbit_sq (i s₁ s₂ s₃ l₁ l₂ l₃ : R)
    (hc₁ : ∀ x : R, i * x = x * i)
    (h11 : s₁ * s₁ = 1) (h22 : s₂ * s₂ = 1) (h33 : s₃ * s₃ = 1)
    (h12 : s₁ * s₂ = i * s₃) (h21 : s₂ * s₁ = -(i * s₃))
    (h23 : s₂ * s₃ = i * s₁) (h32 : s₃ * s₂ = -(i * s₁))
    (h31 : s₃ * s₁ = i * s₂) (h13 : s₁ * s₃ = -(i * s₂))
    (hl12 : l₁ * l₂ - l₂ * l₁ = i * l₃) (hl23 : l₂ * l₃ - l₃ * l₂ = i * l₁)
    (hl31 : l₃ * l₁ - l₁ * l₃ = i * l₂)
    (hii : i * i = -1)
    (c11 : l₁ * s₁ = s₁ * l₁) (c12 : l₁ * s₂ = s₂ * l₁) (c13 : l₁ * s₃ = s₃ * l₁)
    (c21 : l₂ * s₁ = s₁ * l₂) (c22 : l₂ * s₂ = s₂ * l₂) (c23 : l₂ * s₃ = s₃ * l₂)
    (c31 : l₃ * s₁ = s₁ * l₃) (c32 : l₃ * s₂ = s₂ * l₃) (c33 : l₃ * s₃ = s₃ * l₃) :
    (s₁ * l₁ + s₂ * l₂ + s₃ * l₃) * (s₁ * l₁ + s₂ * l₂ + s₃ * l₃)
      = l₁ * l₁ + l₂ * l₂ + l₃ * l₃ - (s₁ * l₁ + s₂ * l₂ + s₃ * l₃) := by
  have e : ∀ a b c d : R, b * c = c * b → a * b * (c * d) = a * c * (b * d) := by
    intro a b c d h
    rw [mul_assoc, ← mul_assoc b, h, mul_assoc, ← mul_assoc]
  have E : (s₁ * l₁ + s₂ * l₂ + s₃ * l₃) * (s₁ * l₁ + s₂ * l₂ + s₃ * l₃)
      = (s₁ * s₁) * (l₁ * l₁) + (s₂ * s₂) * (l₂ * l₂) + (s₃ * s₃) * (l₃ * l₃)
        + ((s₁ * s₂) * (l₁ * l₂) + (s₂ * s₁) * (l₂ * l₁))
        + ((s₂ * s₃) * (l₂ * l₃) + (s₃ * s₂) * (l₃ * l₂))
        + ((s₃ * s₁) * (l₃ * l₁) + (s₁ * s₃) * (l₁ * l₃)) := by
    simp only [add_mul, mul_add]
    rw [e s₁ l₁ s₁ l₁ c11, e s₁ l₁ s₂ l₂ c12, e s₁ l₁ s₃ l₃ c13,
      e s₂ l₂ s₁ l₁ c21, e s₂ l₂ s₂ l₂ c22, e s₂ l₂ s₃ l₃ c23,
      e s₃ l₃ s₁ l₁ c31, e s₃ l₃ s₂ l₂ c32, e s₃ l₃ s₃ l₃ c33]
    abel
  have P : ∀ (a x y z : R), x - y = i * z →
      (i * a) * x + (-(i * a)) * y = -(a * z) := by
    intro a x y z h
    have : (i * a) * x + (-(i * a)) * y = i * a * (x - y) := by noncomm_ring
    rw [this, h, ← mul_assoc, mul_assoc i a i, ← hc₁ a, ← mul_assoc, hii]
    noncomm_ring
  rw [E, h11, h22, h33, h12, h21, h23, h32, h31, h13, P s₃ _ _ _ hl12, P s₁ _ _ _ hl23,
    P s₂ _ _ _ hl31]
  noncomm_ring

/-- With `K = σ·L + 1` and `2J_a = 2L_a + σ_a` (no fractions), `(2K)² = (2J)² + 1`.
On total spin `j` this is `(2κ)² = (2j+1)²`, i.e. `κ = ±(j + 1/2)`. -/
theorem spinOrbit_K_sq (i s₁ s₂ s₃ l₁ l₂ l₃ : R)
    (hc₁ : ∀ x : R, i * x = x * i)
    (h11 : s₁ * s₁ = 1) (h22 : s₂ * s₂ = 1) (h33 : s₃ * s₃ = 1)
    (h12 : s₁ * s₂ = i * s₃) (h21 : s₂ * s₁ = -(i * s₃))
    (h23 : s₂ * s₃ = i * s₁) (h32 : s₃ * s₂ = -(i * s₁))
    (h31 : s₃ * s₁ = i * s₂) (h13 : s₁ * s₃ = -(i * s₂))
    (hl12 : l₁ * l₂ - l₂ * l₁ = i * l₃) (hl23 : l₂ * l₃ - l₃ * l₂ = i * l₁)
    (hl31 : l₃ * l₁ - l₁ * l₃ = i * l₂)
    (hii : i * i = -1)
    (c11 : l₁ * s₁ = s₁ * l₁) (c12 : l₁ * s₂ = s₂ * l₁) (c13 : l₁ * s₃ = s₃ * l₁)
    (c21 : l₂ * s₁ = s₁ * l₂) (c22 : l₂ * s₂ = s₂ * l₂) (c23 : l₂ * s₃ = s₃ * l₂)
    (c31 : l₃ * s₁ = s₁ * l₃) (c32 : l₃ * s₂ = s₂ * l₃) (c33 : l₃ * s₃ = s₃ * l₃) :
    let K := s₁ * l₁ + s₂ * l₂ + s₃ * l₃ + 1
    (K + K) * (K + K)
      = (l₁ + l₁ + s₁) * (l₁ + l₁ + s₁) + (l₂ + l₂ + s₂) * (l₂ + l₂ + s₂)
        + (l₃ + l₃ + s₃) * (l₃ + l₃ + s₃) + 1 := by
  intro K
  have h := spinOrbit_sq i s₁ s₂ s₃ l₁ l₂ l₃ hc₁ h11 h22 h33 h12 h21 h23 h32 h31 h13
    hl12 hl23 hl31 hii c11 c12 c13 c21 c22 c23 c31 c32 c33
  have hK : K * K = l₁ * l₁ + l₂ * l₂ + l₃ * l₃ + (s₁ * l₁ + s₂ * l₂ + s₃ * l₃) + 1 := by
    show (s₁ * l₁ + s₂ * l₂ + s₃ * l₃ + 1) * (s₁ * l₁ + s₂ * l₂ + s₃ * l₃ + 1) = _
    have : ∀ X : R, (X + 1) * (X + 1) = X * X + X + X + 1 := by
      intro X; simp only [add_mul, mul_add, one_mul, mul_one]; abel
    rw [this, h]
    abel
  have r : ∀ (l s : R), l * s = s * l → s * s = 1 →
      (l + l + s) * (l + l + s) = (l * l + l * l + s * l + s * l) + (l * l + l * l + s * l + s * l) + 1 := by
    intro l s hls hss
    simp only [add_mul, mul_add, hls, hss]
    abel
  have e : (K + K) * (K + K) = K * K + K * K + K * K + K * K := by
    simp only [add_mul, mul_add]; abel
  rw [e, hK, r l₁ s₁ c11 h11, r l₂ s₂ c22 h22, r l₃ s₃ c33 h33]
  abel


end QOU.Core.SpinOrbitOperatorSquare
