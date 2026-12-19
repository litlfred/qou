/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.LinearCombination

/-!
# Finite cellular automata, and where the Hecke interference vanishes

Bean `qou-fr1t` (the finite-ring specialisation of the cellular-automaton reading), the part that
needs no module structure:

* `perm_pow_eq_one`: on a finite configuration space every invertible update rule has finite order,
  so every orbit is finite.
* `hecke_interference_eq_zero_iff`: over a domain, for a unit `q` the Hecke interference
  `h = q − q⁻¹` vanishes exactly at `q = 1` and `q = −1`; at those points the quadratic relation
  `σ² = h σ + 1` becomes the involution relation `σ² = 1` (`hecke_quad_at_zero_interference`). Away from `q = ±1` the interference term stays.

What this does not do: the `GL_d(R)` action itself (a basis-free module statement, kept out of
this ring-level file), identify any particular update rule with a braid generator, or derive the
't Hooft cogwheel picture; those readings stay in the prose.
-/

set_option autoImplicit false

namespace QOU.Core.FiniteAutomatonHeckeInterference

variable {R : Type*} [CommRing R]

/-- A permutation of a finite set has finite order: some positive power is the identity. Applied to
the configuration space of a cellular automaton over a finite ring, every invertible update rule
returns every configuration to itself. -/
theorem perm_pow_eq_one {S : Type*} [Finite S] (σ : Equiv.Perm S) :
    ∃ n : ℕ, 0 < n ∧ σ ^ n = 1 :=
  ⟨orderOf σ, orderOf_pos _, pow_orderOf_eq_one _⟩

/-- Over a domain, for a unit `q`, the Hecke interference `q − q⁻¹` vanishes iff `q = ±1`. -/
theorem hecke_interference_eq_zero_iff [IsDomain R] (q : Rˣ) :
    (q : R) - ((q⁻¹ : Rˣ) : R) = 0 ↔ (q : R) = 1 ∨ (q : R) = -1 := by
  have hinv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  constructor
  · intro h
    have h1 : ((q : R) - 1) * ((q : R) + 1) = 0 := by linear_combination (q : R) * h + hinv
    rcases mul_eq_zero.1 h1 with h2 | h2
    · left; linear_combination h2
    · right; linear_combination h2
  · rintro (h | h)
    · linear_combination (1 + ((q⁻¹ : Rˣ) : R)) * h - hinv
    · linear_combination (1 - ((q⁻¹ : Rˣ) : R)) * h + hinv

/-- With `h = 0` the Hecke quadratic relation `σ² = h σ + 1` is the involution relation `σ² = 1`,
in any ring `A`. -/
theorem hecke_quad_at_zero_interference {A : Type*} [Ring A] (σ : A) (h : A) (h0 : h = 0)
    (hquad : σ * σ = h * σ + 1) : σ * σ = 1 := by
  rw [hquad, h0, zero_mul, zero_add]

end QOU.Core.FiniteAutomatonHeckeInterference
