/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The weights of a photon cannot absorb a local choice of charge phase

Ref: [leitner2026] `def:photon`.

One proton among neutrons on three strands: a state is a triple `(w₀, w₁, w₂)`, the amplitudes for the proton to
sit on each strand. The crossings are `σᵢ = q − eᵢ`, with the bonds `eᵢ` of the paper, and `p` is the inverse of `q`. The photon is
`γ(φ) = 1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀ σ₁⁻¹`.

A local choice of charge phase multiplies the three amplitudes by units `t₀, t₁, t₂`. For a field that charges feel, such a
choice has to be made up for by a change of the field.

* `cross_inv`: `p − eᵢ` is the inverse of the crossing.
* `photon_top`: on the state `(q², q, 1)` of isospin 3/2 the photon is the number `top φ`, its value on three protons.
* `eigen_top`: if `φ₀ + p φ₀₁` and `φ₁ + q φ₀₁` are not zero divisors, only the multiples of that state have this value.
* `no_local_phase`: then a photon seen with phases `t` is a photon with other weights `φ'`, with the same value on three protons,
  only if the three phases are equal.

Over any commutative ring. No measured value.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.PhotonLocalPhase

variable {R : Type*} [CommRing R]

/-- The amplitudes of the proton on three strands. -/
abbrev State (R : Type*) := R × R × R

/-- The bond of strands 0 and 1. -/
def bond₀ (q p : R) (w : State R) : State R := (p * w.1 - w.2.1, q * w.2.1 - w.1, 0)

/-- The bond of strands 1 and 2. -/
def bond₁ (q p : R) (w : State R) : State R := (0, p * w.2.1 - w.2.2, q * w.2.2 - w.2.1)

/-- The photon with weights `φ₀, φ₁, φ₀₁`. -/
def photon (q p a b c : R) (w : State R) : State R :=
  w + a • (q • w - bond₀ q p w) + b • (q • w - bond₁ q p w)
    + c • (q • (p • w - bond₁ q p w) - bond₀ q p (p • w - bond₁ q p w))

/-- The value of the photon on three protons. -/
def top (q a b c : R) : R := 1 + a * q + b * q + c

/-- `p − e₁` inverts the crossing `q − e₁`. -/
theorem cross_inv {q p : R} (hp : q * p = 1) (w : State R) :
    q • (p • w - bond₁ q p w) - bond₁ q p (p • w - bond₁ q p w) = w := by
  obtain ⟨x, y, z⟩ := w
  ext <;> simp only [bond₁, Prod.smul_mk, Prod.mk_sub_mk, smul_eq_mul]
  · linear_combination x * hp
  · ring
  · ring

/-- The state of isospin 3/2 with one proton. -/
theorem photon_top {q p : R} (hp : q * p = 1) (a b c : R) :
    photon q p a b c (q ^ 2, q, 1) = top q a b c • (q ^ 2, q, 1) := by
  ext <;> simp only [photon, top, bond₀, bond₁, Prod.smul_mk, Prod.mk_sub_mk, Prod.mk_add_mk, smul_eq_mul]
  · linear_combination (c * q ^ 2 - c * p * q - a * q - c) * hp
  · linear_combination (c * q - b) * hp
  · linear_combination c * hp

/-- **Only the state of isospin 3/2 has the value of three protons.** -/
theorem eigen_top {q p a b c : R} (hp : q * p = 1) (hA : ∀ x, (a + p * c) * x = 0 → x = 0)
    (hB : ∀ x, (b + q * c) * x = 0 → x = 0) {w : State R}
    (h : photon q p a b c w = top q a b c • w) : w.1 = q * w.2.1 ∧ w.2.1 = q * w.2.2 := by
  obtain ⟨x, y, z⟩ := w
  simp only [photon, top, bond₀, bond₁, Prod.smul_mk, Prod.mk_sub_mk, Prod.mk_add_mk, smul_eq_mul,
    Prod.mk.injEq] at h
  obtain ⟨-, h₁, h₂⟩ := h
  have hz : y - q * z = 0 := hB _ (by linear_combination h₂ + (-c*z) * hp)
  have hy : x - q * y = 0 := hA _ (by linear_combination h₁ + b * p * hz + (b*z - c*y) * hp)
  exact ⟨by linear_combination hy, by linear_combination hz⟩

/-- **The weights cannot absorb a local phase.** -/
theorem no_local_phase {q p a b c a' b' c' : R} (hp : q * p = 1)
    (hA : ∀ x, (a + p * c) * x = 0 → x = 0) (hB : ∀ x, (b + q * c) * x = 0 → x = 0)
    (htop : top q a b c = top q a' b' c') (t₀ t₁ t₂ : Rˣ)
    (h : ∀ w : State R, photon q p a b c (t₀ * w.1, t₁ * w.2.1, t₂ * w.2.2) =
      (t₀ * (photon q p a' b' c' w).1, t₁ * (photon q p a' b' c' w).2.1,
        t₂ * (photon q p a' b' c' w).2.2)) : t₀ = t₁ ∧ t₁ = t₂ := by
  have e := h (q ^ 2, q, 1)
  rw [photon_top hp, ← htop] at e
  have k := eigen_top hp hA hB (w := (t₀ * q ^ 2, t₁ * q, t₂ * 1))
    (e.trans (by ext <;> simp only [Prod.smul_mk, smul_eq_mul] <;> ring))
  obtain ⟨k₀, k₁⟩ := k
  simp only at k₀ k₁
  exact ⟨Units.ext (by linear_combination p ^ 2 * k₀ - (t₀ - t₁) * (q * p + 1) * hp),
    Units.ext (by linear_combination p * k₁ - (t₁ - t₂) * hp)⟩

end QOU.Electromagnetism.PhotonLocalPhase
