/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.BraidedChargeInsertion — the non-adjacent charge pair, carried by a crossing

On the proton `(2,1)` weight space of `(C²)^{⊗3}` (basis `e₁e₁e₂, e₁e₂e₁, e₂e₁e₁`) the static
pair operators `9Q₁₂, 9Q₂₃, 9Q₁₃` sum to `0`, so the all-pairs charge insertion against the
Borromean word `V³ = (σ₁σ₂⁻¹)³` vanishes. In a braided category the non-adjacent pair is carried
next to its partner by a crossing: `Q₁₃^{1±} = σ₁^{±1} Q₂₃ σ₁^{∓1}` and
`Q₁₃^{2±} = σ₂^{∓1} Q₁₂ σ₂^{±1}`. This file computes `tr(Q₁₃^{br} V³)` for all four in closed form,
and the bar-symmetric average of the braided all-pairs insertion.

The matrices are written out here with the same entries as `NucleonWeightSpaceTraces` (`σ₁, σ₂`)
and `NucleonWeightSpaceTwoTerm` (`σ₂⁻¹`, `Q₁₂, Q₂₃` in ninth-units), so the file does not depend
on their build state. Ring-first: every theorem is over a commutative ring `R` with `q : Rˣ` a
unit, and an operator on the three-dimensional weight space is recorded by its nine entries
(`Op3`), multiplied and traced by hand, so no matrix or field structure is used. No numerical
value enters.
-/

namespace QOU.MassTheory.BraidedChargeInsertion

variable {R : Type*} [CommRing R]

/-- An operator on the `(2,1)` weight space, recorded by its nine entries in the basis
`e₁e₁e₂, e₁e₂e₁, e₂e₁e₁`. -/
@[ext] structure Op3 (R : Type*) where
  a00 : R
  a01 : R
  a02 : R
  a10 : R
  a11 : R
  a12 : R
  a20 : R
  a21 : R
  a22 : R

namespace Op3

/-- Composition of operators (row-by-column). -/
def mul (m n : Op3 R) : Op3 R :=
  ⟨m.a00 * n.a00 + m.a01 * n.a10 + m.a02 * n.a20,
   m.a00 * n.a01 + m.a01 * n.a11 + m.a02 * n.a21,
   m.a00 * n.a02 + m.a01 * n.a12 + m.a02 * n.a22,
   m.a10 * n.a00 + m.a11 * n.a10 + m.a12 * n.a20,
   m.a10 * n.a01 + m.a11 * n.a11 + m.a12 * n.a21,
   m.a10 * n.a02 + m.a11 * n.a12 + m.a12 * n.a22,
   m.a20 * n.a00 + m.a21 * n.a10 + m.a22 * n.a20,
   m.a20 * n.a01 + m.a21 * n.a11 + m.a22 * n.a21,
   m.a20 * n.a02 + m.a21 * n.a12 + m.a22 * n.a22⟩

instance : Mul (Op3 R) := ⟨mul⟩

/-- Entrywise sum. -/
def add (m n : Op3 R) : Op3 R :=
  ⟨m.a00 + n.a00, m.a01 + n.a01, m.a02 + n.a02, m.a10 + n.a10, m.a11 + n.a11,
    m.a12 + n.a12, m.a20 + n.a20, m.a21 + n.a21, m.a22 + n.a22⟩

instance : Add (Op3 R) := ⟨add⟩

/-- The zero operator. -/
def zero : Op3 R := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0⟩

instance : Zero (Op3 R) := ⟨zero⟩

@[simp] theorem add_def (m n : Op3 R) : m + n = add m n := rfl
@[simp] theorem zero_def : (0 : Op3 R) = zero := rfl

/-- The trace. -/
def trace (m : Op3 R) : R := m.a00 + m.a11 + m.a22

@[simp] theorem mul_def (m n : Op3 R) : m * n = mul m n := rfl

end Op3

open Op3

/-- `σ₁` on `(2,1)`. -/
def s1 (q : Rˣ) : Op3 R := ⟨q, 0, 0, 0, 0, 1, 0, 1, (q : R) - ↑q⁻¹⟩
/-- `σ₁⁻¹` on `(2,1)`. -/
def s1i (q : Rˣ) : Op3 R := ⟨↑q⁻¹, 0, 0, 0, -((q : R) - ↑q⁻¹), 1, 0, 1, 0⟩
/-- `σ₂` on `(2,1)`. -/
def s2 (q : Rˣ) : Op3 R := ⟨0, 1, 0, 1, (q : R) - ↑q⁻¹, 0, 0, 0, q⟩
/-- `σ₂⁻¹` on `(2,1)`. -/
def s2i (q : Rˣ) : Op3 R := ⟨-((q : R) - ↑q⁻¹), 1, 0, 1, 0, 0, 0, 0, ↑q⁻¹⟩
/-- `9Q₁₂` on `(2,1)`. -/
def q12 : Op3 R := ⟨4, 0, 0, 0, -2, 0, 0, 0, -2⟩
/-- `9Q₂₃` on `(2,1)`. -/
def q23 : Op3 R := ⟨-2, 0, 0, 0, -2, 0, 0, 0, 4⟩
/-- `9Q₁₃` (static) on `(2,1)`. -/
def q13 : Op3 R := ⟨-2, 0, 0, 0, 4, 0, 0, 0, -2⟩
/-- `V³ = (σ₁σ₂⁻¹)³`. -/
def v3 (q : Rˣ) : Op3 R :=
  (s1 q * s2i q) * (s1 q * s2i q) * (s1 q * s2i q)

/-- The static all-pairs sum vanishes on `(2,1)`. -/
theorem static_allPairs : (q12 + q23 + q13 : Op3 R) = 0 := by
  ext <;> simp [q12, q23, q13, add, zero] <;> norm_num

theorem trace_q13_1p (q : Rˣ) :
    trace ((s1 q * q23 * s1i q) * v3 q) =
      2 * ((q : R) - 1) ^ 3 * ((q : R) + 1) ^ 3 * ((q : R) ^ 6 + 2) * (↑q⁻¹ : R) ^ 6 := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  simp [q23, v3, s1, s1i, s2i, trace, mul]
  grind

theorem trace_q13_1m (q : Rˣ) :
    trace ((s1i q * q23 * s1 q) * v3 q) =
      2 * ((q : R) - 1) ^ 3 * ((q : R) + 1) ^ 3 * ((q : R) ^ 6 - 3 * (q : R) ^ 4 - 1)
        * (↑q⁻¹ : R) ^ 6 := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  simp [q23, v3, s1, s1i, s2i, trace, mul]
  grind

theorem trace_q13_2p (q : Rˣ) :
    trace ((s2i q * q12 * s2 q) * v3 q) =
      2 * ((q : R) - 1) ^ 3 * ((q : R) + 1) ^ 3 * ((q : R) ^ 6 + 3 * (q : R) ^ 2 - 1)
        * (↑q⁻¹ : R) ^ 6 := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  simp [q12, v3, s1, s2, s2i, trace, mul]
  grind

theorem trace_q13_2m (q : Rˣ) :
    trace ((s2 q * q12 * s2i q) * v3 q) =
      -2 * ((q : R) - 1) ^ 3 * ((q : R) + 1) ^ 3 * (2 * (q : R) ^ 6 + 1) * (↑q⁻¹ : R) ^ 6 := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  simp [q12, v3, s1, s2, s2i, trace, mul]
  grind

theorem trace_qAdj (q : Rˣ) :
    trace ((q12 + q23) * v3 q) =
      -2 * ((q : R) - 1) ^ 4 * ((q : R) + 1) ^ 4 * ((q : R) ^ 4 + (q : R) ^ 2 + 1)
        * (↑q⁻¹ : R) ^ 6 := by
  have h : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  simp [q12, q23, v3, s1, s2i, trace, mul, add]
  grind

/-- **Bar-symmetric braided all-pairs insertion.** Four times the averaged insertion
`4(Q₁₂ + Q₂₃) + Σ Q₁₃^{br}` traced against `V³` is `−6 (q−1)⁴ (q+1)⁴ (q²+1)² q⁻⁶`: it vanishes to
fourth order in `q − 1`, where each single braided form vanishes only to third order. -/
theorem trace_braidedAllPairs_avg (q : Rˣ) :
    4 * trace ((q12 + q23) * v3 q) + trace ((s1 q * q23 * s1i q) * v3 q)
      + trace ((s1i q * q23 * s1 q) * v3 q) + trace ((s2i q * q12 * s2 q) * v3 q)
      + trace ((s2 q * q12 * s2i q) * v3 q) =
      -6 * ((q : R) - 1) ^ 4 * ((q : R) + 1) ^ 4 * ((q : R) ^ 2 + 1) ^ 2 * (↑q⁻¹ : R) ^ 6 := by
  rw [trace_qAdj q, trace_q13_1p q, trace_q13_1m q, trace_q13_2p q, trace_q13_2m q]
  ring

end QOU.MassTheory.BraidedChargeInsertion
