/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.RingTheory.TwoSidedIdeal.Lattice
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.DualNumber

/-!
# The congruence Noether ladder: idealizers of a two-sided ideal

Hattori–Takesue (Physica D 49 (1991) 295–322; `hattori-takesue1991`) and Boykett
(`boykett2003`) treat conservation laws of a discrete evolution that hold only modulo a
congruence. This file states the algebra behind that, for an arbitrary (not necessarily
commutative) ring `A`, an element `T ∈ A` (the evolution) and a two-sided ideal `I`
(the congruence at level `L`).

* `idealizer I T = {J ∈ A : T J − J T ∈ I}` is a subring of `A`. So conserved quantities
  modulo `I` are closed under sums, products and commutators (`commutator_mem`).
* It contains `I` (`le_idealizer`): elements of `I` are trivially conserved.
* `mem_idealizer_iff_commute`: `J` is conserved modulo `I` exactly when its class commutes
  with the class of `T` in `A ⧸ I`. So `idealizer I T / I` is the centraliser of `[T]` in
  the quotient ring, the algebra of emergent invariants at level `I`.
* `idealizer_mono`: if `I ≤ I'` then `idealizer I T ≤ idealizer I' T`. A conservation law
  at a finer level is one at every coarser level, which gives the maps across a ladder
  `I_{L−1} ≤ I_L`.
* `idealizer_bot`: at `I = ⊥` the idealizer is the commutant of `T`, the exact
  conservation laws.
* `dual_commutator`: in first-order (dual-number) pairs `a + ε b` with `ε² = 0`, the
  commutator of `t₀ + ε t₁` and `j₀ + ε j₁` is `[t₀, j₀] + ε ([t₀, j₁] + [t₁, j₀])`.
  Conservation modulo `ε` is `[t₀, j₀] = 0`; exact conservation adds the first-order
  Noether condition `[t₀, j₁] + [t₁, j₀] = 0`.
* `dualNumber_mul_eq`, `dualNumber_commute_iff`: these pairs are Mathlib's
  `DualNumber A = A[ε]`, and two dual numbers commute exactly under the two conditions above.

Bean `qou-l6k7`. No `Module`, `Submodule` or `classical`; the quotient is the ring
congruence of the two-sided ideal.
-/

namespace QOU.Core.IdealizerNoetherLadder

variable {A : Type*} [Ring A]

/-- The idealizer of the evolution `T` modulo the two-sided ideal `I`: elements `J` with
`T J − J T ∈ I`, the quantities conserved modulo the congruence `I`. -/
def idealizer (I : TwoSidedIdeal A) (T : A) : Subring A where
  carrier := {J | T * J - J * T ∈ I}
  one_mem' := by simp [I.zero_mem]
  zero_mem' := by simp [I.zero_mem]
  add_mem' {a b} ha hb := by
    have : T * (a + b) - (a + b) * T = (T * a - a * T) + (T * b - b * T) := by noncomm_ring
    simp only [Set.mem_setOf_eq] at *
    rw [this]
    exact I.add_mem ha hb
  neg_mem' {a} ha := by
    have : T * -a - -a * T = -(T * a - a * T) := by noncomm_ring
    simp only [Set.mem_setOf_eq] at *
    rw [this]
    exact I.neg_mem ha
  mul_mem' {a b} ha hb := by
    have : T * (a * b) - a * b * T = (T * a - a * T) * b + a * (T * b - b * T) := by
      noncomm_ring
    simp only [Set.mem_setOf_eq] at *
    rw [this]
    exact I.add_mem (I.mul_mem_right _ _ ha) (I.mul_mem_left _ _ hb)

theorem mem_idealizer {I : TwoSidedIdeal A} {T J : A} :
    J ∈ idealizer I T ↔ T * J - J * T ∈ I := Iff.rfl

/-- Conserved quantities modulo `I` are closed under commutators. -/
theorem commutator_mem {I : TwoSidedIdeal A} {T J K : A} (hJ : J ∈ idealizer I T)
    (hK : K ∈ idealizer I T) : J * K - K * J ∈ idealizer I T :=
  (idealizer I T).sub_mem ((idealizer I T).mul_mem hJ hK) ((idealizer I T).mul_mem hK hJ)

/-- Elements of the congruence ideal are trivially conserved. -/
theorem le_idealizer (I : TwoSidedIdeal A) (T : A) {J : A} (hJ : J ∈ I) :
    J ∈ idealizer I T :=
  I.sub_mem (I.mul_mem_left _ _ hJ) (I.mul_mem_right _ _ hJ)

/-- `J` is conserved modulo `I` iff its class commutes with the class of `T` in `A ⧸ I`. -/
theorem mem_idealizer_iff_commute (I : TwoSidedIdeal A) (T J : A) :
    J ∈ idealizer I T ↔
      ((T : I.ringCon.Quotient) * (J : I.ringCon.Quotient) =
        (J : I.ringCon.Quotient) * (T : I.ringCon.Quotient)) := by
  rw [mem_idealizer, ← RingCon.coe_mul, ← RingCon.coe_mul, RingCon.eq, TwoSidedIdeal.rel_iff]

/-- Monotonicity along the ladder: a conservation law modulo a finer congruence is one
modulo every coarser congruence. -/
theorem idealizer_mono {I I' : TwoSidedIdeal A} (h : I ≤ I') (T : A) :
    idealizer I T ≤ idealizer I' T := fun _ hJ => h hJ

/-- At the zero ideal the idealizer is the commutant: exact conservation laws. -/
theorem mem_idealizer_bot (T J : A) : J ∈ idealizer ⊥ T ↔ T * J = J * T := by
  rw [mem_idealizer, TwoSidedIdeal.mem_bot, sub_eq_zero]

/-- First-order (dual-number) multiplication on pairs: `(a + ε b)(c + ε d) = ac + ε(ad + bc)`
with `ε² = 0` and `ε` central. -/
def dualMul (x y : A × A) : A × A := (x.1 * y.1, x.1 * y.2 + x.2 * y.1)

/-- The commutator of dual numbers splits into the order-zero commutator and the
first-order Noether term. -/
theorem dual_commutator (t j : A × A) :
    (dualMul t j).1 - (dualMul j t).1 = t.1 * j.1 - j.1 * t.1 ∧
      (dualMul t j).2 - (dualMul j t).2 =
        (t.1 * j.2 - j.2 * t.1) + (t.2 * j.1 - j.1 * t.2) := by
  refine ⟨rfl, ?_⟩
  simp only [dualMul]
  noncomm_ring

/-- Exact conservation of `j₀ + ε j₁` under `t₀ + ε t₁` is order-zero conservation
`[t₀, j₀] = 0` together with the first-order Noether condition
`[t₀, j₁] + [t₁, j₀] = 0`. -/
theorem dual_commute_iff (t j : A × A) :
    dualMul t j = dualMul j t ↔
      (t.1 * j.1 - j.1 * t.1 = 0 ∧
        (t.1 * j.2 - j.2 * t.1) + (t.2 * j.1 - j.1 * t.2) = 0) := by
  obtain ⟨h1, h2⟩ := dual_commutator t j
  rw [← h1, ← h2, sub_eq_zero, sub_eq_zero, Prod.ext_iff]

/-! ## The pairs are Mathlib's dual numbers -/

/-- `dualMul` is multiplication in Mathlib's `DualNumber A = A[ε]`, read off in the
components `(fst, snd)`. -/
theorem dualNumber_mul_eq (x y : DualNumber A) :
    (TrivSqZeroExt.fst (x * y), TrivSqZeroExt.snd (x * y)) =
      dualMul (TrivSqZeroExt.fst x, TrivSqZeroExt.snd x) (TrivSqZeroExt.fst y, TrivSqZeroExt.snd y) := by
  simp [dualMul, TrivSqZeroExt.fst_mul]

/-- **First-order Noether condition in `A[ε]`.** Two dual numbers commute iff their
order-zero parts commute and `[t₀, j₁] + [t₁, j₀] = 0`. -/
theorem dualNumber_commute_iff (t j : DualNumber A) :
    Commute t j ↔
      (TrivSqZeroExt.fst t * TrivSqZeroExt.fst j - TrivSqZeroExt.fst j * TrivSqZeroExt.fst t = 0 ∧
        (TrivSqZeroExt.fst t * TrivSqZeroExt.snd j - TrivSqZeroExt.snd j * TrivSqZeroExt.fst t) +
          (TrivSqZeroExt.snd t * TrivSqZeroExt.fst j - TrivSqZeroExt.fst j * TrivSqZeroExt.snd t) = 0) := by
  have h := dual_commute_iff (TrivSqZeroExt.fst t, TrivSqZeroExt.snd t)
    (TrivSqZeroExt.fst j, TrivSqZeroExt.snd j)
  rw [← dualNumber_mul_eq, ← dualNumber_mul_eq] at h
  rw [← h, Commute, SemiconjBy, Prod.mk.injEq, TrivSqZeroExt.ext_iff]

end QOU.Core.IdealizerNoetherLadder
