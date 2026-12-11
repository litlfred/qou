/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Algebra.Algebra.Subalgebra.Basic

/-!
# The bond cubic: a commuting product of Hecke generators

Two commuting elements with Hecke quadratics, `(a − q)(a + q⁻¹) = 0` and `(b − q⁻¹)(b + q) = 0`
(`a = σ₁`, `b = σ₃⁻¹`), have product `x = ab` with

    (x − 1)(x + q²)(x + q⁻²) = 0.

The eigenvalues multiply: `{q, −q⁻¹} · {q⁻¹, −q} = {1, −q², −q⁻²}`. No inverse of `δ = q + q⁻¹`
is used, so the identity also holds where `δ = 0`. Conjugating by a unit (`σ₂`) keeps it, so the
photon-pair-chain bond word `σ₂σ₃⁻¹σ₁σ₂⁻¹ = σ₂(σ₁σ₃⁻¹)σ₂⁻¹` satisfies the same cubic, in every
representation. This is the closed form `Bᵐ = P₁ + (−q²)ᵐP₊ + (−q⁻²)ᵐP₋` used by the q-ILP
enumerator (`computations/probes/q_ilp/q_ilp_bond_minpoly.py` checks it in all five Temperley–Lieb
blocks of `TL₉`).

-- Ref: [leitner2026] computations/probes/q_ilp/q_ilp_box_spectral.py (the m-direction closed form).
-/

set_option autoImplicit false

namespace QOU.Core.BondCubic

/-- **The cubic, commutative form.** -/
theorem cubic_of_quadratics {R : Type*} [CommRing R] (a b q r : R) (hqr : q * r = 1)
    (ha : (a - q) * (a + r) = 0) (hb : (b - r) * (b + q) = 0) :
    (a * b - 1) * (a * b + q ^ 2) * (a * b + r ^ 2) = 0 := by
  linear_combination
    (b ^ 2 * (a * b + b * q - b * r + q ^ 2 + r ^ 2 - 1)) * ha +
    (a * b * q ^ 2 - a * b * q * r + a * b * r ^ 2 + a * q ^ 2 * r - a * q * r ^ 2 - a * q + a * r +
      b * q ^ 2 * r - b * q * r ^ 2 + 2 * q ^ 2 * r ^ 2 - q * r) * hb +
    (q * r * (2 * a * b + a * q - a * r - b * q + b * r + 2 * q * r)) * hqr

section Algebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The cubic for commuting elements of an algebra** (`σ₁` and `σ₃⁻¹` commute). -/
theorem cubic_of_commute (a b : A) (q r : R) (hqr : q * r = 1) (hab : Commute a b)
    (ha : (a - algebraMap R A q) * (a + algebraMap R A r) = 0)
    (hb : (b - algebraMap R A r) * (b + algebraMap R A q) = 0) :
    (a * b - 1) * (a * b + algebraMap R A (q ^ 2)) * (a * b + algebraMap R A (r ^ 2)) = 0 := by
  let S := Algebra.adjoin R ({a, b} : Set A)
  have hcomm : ∀ x ∈ ({a, b} : Set A), ∀ y ∈ ({a, b} : Set A), x * y = y * x := by
    intro x hx y hy
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
    · rfl
    · exact hab.eq
    · exact hab.eq.symm
    · rfl
  -- v4.35 port: `Algebra.adjoinCommRingOfComm` was removed; rebuild it from
  -- `Algebra.isMulCommutative_adjoin`.
  have hS : IsMulCommutative S :=
    Algebra.isMulCommutative_adjoin R fun x hx y hy _ => hcomm x hx y hy
  letI : CommRing S := { (inferInstance : Ring S) with mul_comm := hS.is_comm.comm }
  let a' : S := ⟨a, Algebra.subset_adjoin (Set.mem_insert a _)⟩
  let b' : S := ⟨b, Algebra.subset_adjoin (Set.mem_insert_of_mem a rfl)⟩
  have ha' : (a' - algebraMap R S q) * (a' + algebraMap R S r) = 0 := Subtype.ext ha
  have hb' : (b' - algebraMap R S r) * (b' + algebraMap R S q) = 0 := Subtype.ext hb
  have hqr' : algebraMap R S q * algebraMap R S r = 1 := by rw [← map_mul, hqr, map_one]
  have h := cubic_of_quadratics a' b' (algebraMap R S q) (algebraMap R S r) hqr' ha' hb'
  have := congrArg Subtype.val h
  simpa [map_pow] using this

/-- **Conjugation keeps the cubic.** If `y` satisfies it, so does `u y u⁻¹`. -/
theorem cubic_conj (u : Aˣ) (y : A) (s t : A) (hs : Commute (u : A) s ∧ Commute (u : A) t)
    (hy : (y - 1) * (y + s) * (y + t) = 0) :
    ((u : A) * y * ↑u⁻¹ - 1) * ((u : A) * y * ↑u⁻¹ + s) * ((u : A) * y * ↑u⁻¹ + t) = 0 := by
  have key : ∀ c : A, Commute (u : A) c → (u : A) * y * ↑u⁻¹ + c = (u : A) * (y + c) * ↑u⁻¹ := by
    intro c hc
    rw [mul_add, add_mul, hc.eq, mul_assoc c, Units.mul_inv, mul_one]
  have k1 : (u : A) * y * ↑u⁻¹ - 1 = (u : A) * (y - 1) * ↑u⁻¹ := by
    rw [mul_sub, sub_mul, mul_one, Units.mul_inv]
  rw [k1, key s hs.1, key t hs.2]
  have e : ∀ x z : A, (u : A) * x * ↑u⁻¹ * ((u : A) * z * ↑u⁻¹) = (u : A) * (x * z) * ↑u⁻¹ := by
    intro x z
    simp only [mul_assoc, Units.inv_mul_cancel_left]
  rw [e, e, hy, mul_zero, zero_mul]

end Algebra

end QOU.Core.BondCubic
