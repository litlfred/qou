/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.Algebra.Module.Submodule.Ker
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# A gauge field on a plane and one time direction has one transverse mode and one species

Bean `qou-amvo`. The thermal line behind the two-loop term of `1/α` lives on the contact space: a plane
(horizontal directions) and the Reeb direction. Its modes solve `E² = w² (a² + b²)`.

* `transverseEquiv`: let `E` be a unit. The potentials `(e₀, e₁, e₂)` that are orthogonal to the
  momentum `(E, a, b)` for the form `x₀ y₀ − w² (x₁ y₁ + x₂ y₂)` and have `e₀ = 0` form a free module
  of rank one, spanned by `(0, −b, a)`. By `QOU.Observations.PhotonPolarisationCount.physEquiv` this
  module is the space of potentials with the Lorenz condition, modulo gauge.
* `laplacian_one_zero`, `naive_four_zeros`: with `c = cos k` in each plane direction, the lattice
  Laplacian `(2 − 2c₁) + (2 − 2c₂)`, which is the symbol of a Bose field, vanishes at one point only.
  The square of the naive first-order symbol, `(1 − c₁²) + (1 − c₂²)`, vanishes at four.

Every statement is over a commutative ring, ordered where a sign is needed. No measured value.
-/

set_option autoImplicit false

namespace QOU.Core.ContactTransverseMode

section Mode

variable {R : Type*} [CommRing R]

/-- Pairing of a potential with the momentum `(E, a, b)` for the form of weight `w`. -/
def pairing (w E a b : R) : R × R × R →ₗ[R] R :=
  E • LinearMap.fst R R (R × R) - (w ^ 2 * a) • (LinearMap.fst R R R ∘ₗ LinearMap.snd R R (R × R))
    - (w ^ 2 * b) • (LinearMap.snd R R R ∘ₗ LinearMap.snd R R (R × R))

/-- Potentials with the Lorenz condition and no Reeb component. -/
def transverse (w E a b : R) : Submodule R (R × R × R) :=
  LinearMap.ker (pairing w E a b) ⊓ LinearMap.ker (LinearMap.fst R R (R × R))

theorem mem_transverse {w E a b : R} {e : R × R × R} :
    e ∈ transverse w E a b ↔ w ^ 2 * (a * e.2.1 + b * e.2.2) = 0 ∧ e.1 = 0 := by
  simp only [transverse, pairing, Submodule.mem_inf, LinearMap.mem_ker, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.comp_apply, LinearMap.fst_apply, LinearMap.snd_apply,
    smul_eq_mul]
  constructor
  · rintro ⟨h, h0⟩
    refine ⟨?_, h0⟩
    rw [h0] at h; linear_combination -h
  · rintro ⟨h, h0⟩
    refine ⟨?_, h0⟩
    rw [h0]; linear_combination -h

/-- **One transverse mode.** On the shell `E² = w² (a² + b²)` with `E` a unit (`u E = 1`), the
transverse potentials are the multiples of `(0, −b, a)`. -/
def transverseEquiv {w E a b u : R} (hE : u * E = 1) (hs : E ^ 2 = w ^ 2 * (a ^ 2 + b ^ 2)) :
    R ≃ₗ[R] transverse w E a b where
  toFun t := ⟨(0, -(t * b), t * a), mem_transverse.2 ⟨by ring, rfl⟩⟩
  map_add' s t := by
    apply Subtype.ext
    simp only [Submodule.coe_add, Prod.mk_add_mk, add_zero, Prod.mk.injEq, true_and]
    constructor <;> ring
  map_smul' s t := by
    apply Subtype.ext
    simp only [Submodule.coe_smul, Prod.smul_mk, smul_eq_mul, mul_zero, RingHom.id_apply,
      Prod.mk.injEq, true_and]
    constructor <;> ring
  invFun e := (u * w) ^ 2 * (a * e.1.2.2 - b * e.1.2.1)
  left_inv t := by
    have h : (u * w) ^ 2 * (a ^ 2 + b ^ 2) = 1 := by
      linear_combination (-(u ^ 2)) * hs + (u * E + 1) * hE
    simp only
    linear_combination t * h
  right_inv e := by
    obtain ⟨⟨x, y, z⟩, he⟩ := e
    obtain ⟨h1, h2⟩ := mem_transverse.1 he
    have h : (u * w) ^ 2 * (a ^ 2 + b ^ 2) = 1 := by
      linear_combination (-(u ^ 2)) * hs + (u * E + 1) * hE
    simp only at h1 h2
    apply Subtype.ext
    simp only [Prod.mk.injEq]
    refine ⟨h2.symm, ?_, ?_⟩
    · linear_combination y * h - u ^ 2 * a * h1
    · linear_combination z * h - u ^ 2 * b * h1

/-- The rank of the transverse potentials is one. -/
theorem finrank_transverse [StrongRankCondition R] {w E a b u : R} (hE : u * E = 1)
    (hs : E ^ 2 = w ^ 2 * (a ^ 2 + b ^ 2)) : Module.finrank R (transverse w E a b) = 1 := by
  rw [← (transverseEquiv hE hs).finrank_eq, Module.finrank_self]

end Mode

section Species

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **One species.** The Laplacian symbol of a Bose field on the lattice plane vanishes only at the
origin of momentum space. -/
theorem laplacian_one_zero {c₁ c₂ : R} (h₁ : c₁ ≤ 1) (h₂ : c₂ ≤ 1) :
    (2 - 2 * c₁) + (2 - 2 * c₂) = 0 ↔ c₁ = 1 ∧ c₂ = 1 := by
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; ring

/-- **Four species.** The square of the naive first-order symbol vanishes at the four corners. -/
theorem naive_four_zeros {c₁ c₂ : R} (h₁ : c₁ ^ 2 ≤ 1) (h₂ : c₂ ^ 2 ≤ 1) :
    (1 - c₁ ^ 2) + (1 - c₂ ^ 2) = 0 ↔ (c₁ = 1 ∨ c₁ = -1) ∧ (c₂ = 1 ∨ c₂ = -1) := by
  have key : ∀ c : R, c = 1 ∨ c = -1 ↔ c ^ 2 = 1 := fun c => by rw [sq, mul_self_eq_one_iff]
  rw [key, key]
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨h, h'⟩; linarith

end Species

end QOU.Core.ContactTransverseMode
