/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.QuarkMassConditionalConjectures
import Mathlib.Data.Matrix.Mul

/-!
# The `q`-Clebsch `-q^{±4}[3]_q` is the `q`-traceless `B − L` weight

`conj:heavy-quark-yukawa-boundary-locks` takes the Georgi–Jarlskog Clebsch to be
`g = -q^{±4}[3]_q`. Classically the Clebsch `-3` is the lepton entry of the traceless
`B − L` generator `diag(1, 1, 1, -3)` of `su(4)` on the fundamental
(`HeavyQuarkGeorgiJarlskogClebsch.georgi_jarlskog_BL_trace_zero`).

For `U_q(sl₄)` the trace that kills the adjoint is the quantum trace. On the
fundamental it weights the four weight vectors by `q^{2ρ} = (q³, q, q⁻¹, q⁻³)`.
Fix the three quark entries at `1` and put the lepton entry `λ` at an end of the
weight chain. Then `q`-tracelessness forces `λ = -q^{4}[3]_q` (lepton at the
`q⁻³` end) or `λ = -q^{-4}[3]_q` (lepton at the `q³` end). These are the two signs
of the exponent that the conjecture allows. A lepton in a middle slot gives a different
Laurent polynomial with the same classical value `-3` (`middle_slot_value`).

This derives the value of `g` from the hypothesis that the Clebsch is the
`q`-traceless `B − L` weight. It does not prove the boundary locks themselves.

Everything is over a generic `[CommRing R]` with `q * qinv = 1`; no division.
-/

set_option autoImplicit false

namespace QOU.StandardModel.QTracelessBLClebsch

open QOU.StandardModel.QuarkMassConditionalConjectures

variable {R : Type*} [CommRing R]

/-- Quantum trace of `diag(a₁, a₂, a₃, a₄)` on the fundamental of `U_q(sl₄)`:
`q³a₁ + q a₂ + q⁻¹a₃ + q⁻³a₄`. -/
def qTrace4 (q qinv a₁ a₂ a₃ a₄ : R) : R :=
  q ^ 3 * a₁ + q * a₂ + qinv * a₃ + qinv ^ 3 * a₄

/-- The quantum trace of `diag(1, 1, 1, λ)` is `q⁻³ (λ + q⁴[3]_q)`. -/
theorem qTrace4_lepton_last (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv 1 1 1 lam = qinv ^ 3 * (lam + q ^ 4 * qThree q qinv) := by
  unfold qTrace4 qThree
  linear_combination
    (-((q ^ 3 + q) * (1 + q * qinv + (q * qinv) ^ 2)
      + qinv * (1 + q * qinv + (q * qinv) ^ 2 + (q * qinv) ^ 3))) * h

/-- The quantum trace of `diag(λ, 1, 1, 1)` is `q³ (λ + q⁻⁴[3]_q)`. -/
theorem qTrace4_lepton_first (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv lam 1 1 1 = q ^ 3 * (lam + qinv ^ 4 * qThree q qinv) := by
  unfold qTrace4 qThree
  linear_combination
    (-((qinv ^ 3 + qinv) * (1 + q * qinv + (q * qinv) ^ 2)
      + q * (1 + q * qinv + (q * qinv) ^ 2 + (q * qinv) ^ 3))) * h

private theorem cube_unit (q qinv : R) (h : q * qinv = 1) : q ^ 3 * qinv ^ 3 = 1 := by
  calc q ^ 3 * qinv ^ 3 = (q * qinv) ^ 3 := by ring
    _ = 1 := by rw [h]; ring

/-- Lepton at the `q⁻³` end: `diag(1, 1, 1, λ)` is `q`-traceless exactly when
`λ = -q⁴[3]_q`. -/
theorem lepton_last_iff (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv 1 1 1 lam = 0 ↔ lam = -(q ^ 4 * qThree q qinv) := by
  rw [qTrace4_lepton_last q qinv lam h]
  constructor
  · intro ht
    have : lam + q ^ 4 * qThree q qinv = 0 := by
      calc lam + q ^ 4 * qThree q qinv
          = q ^ 3 * (qinv ^ 3 * (lam + q ^ 4 * qThree q qinv)) := by
            rw [← mul_assoc, cube_unit q qinv h, one_mul]
        _ = 0 := by rw [ht, mul_zero]
    linear_combination this
  · intro hl
    rw [hl]; ring

/-- Lepton at the `q³` end: `diag(λ, 1, 1, 1)` is `q`-traceless exactly when
`λ = -q⁻⁴[3]_q`. -/
theorem lepton_first_iff (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv lam 1 1 1 = 0 ↔ lam = -(qinv ^ 4 * qThree q qinv) := by
  rw [qTrace4_lepton_first q qinv lam h]
  constructor
  · intro ht
    have : lam + qinv ^ 4 * qThree q qinv = 0 := by
      calc lam + qinv ^ 4 * qThree q qinv
          = qinv ^ 3 * (q ^ 3 * (lam + qinv ^ 4 * qThree q qinv)) := by
            rw [← mul_assoc, mul_comm (qinv ^ 3), cube_unit q qinv h, one_mul]
        _ = 0 := by rw [ht, mul_zero]
    linear_combination this
  · intro hl
    rw [hl]; ring

/-- The two end slots give exactly the two values the conjecture allows for `g`
(field `clebsch_eq` of `HeavyQuarkYukawaBoundaryLocks`). -/
theorem end_slot_values_are_qClebsch (q qinv lam : R) (h : q * qinv = 1) :
    (qTrace4 q qinv 1 1 1 lam = 0 ∨ qTrace4 q qinv lam 1 1 1 = 0) ↔
      (lam = -(q ^ 4 * qThree q qinv) ∨ lam = -(qinv ^ 4 * qThree q qinv)) := by
  rw [lepton_last_iff q qinv lam h, lepton_first_iff q qinv lam h]

/-- Lepton in the second slot: the quantum trace is `q (λ + q² + q⁻² + q⁻⁴)`, so
`q`-tracelessness gives `λ = -(q² + q⁻² + q⁻⁴)`. As a Laurent polynomial this differs
from both `-q^{±4}[3]_q`; all three agree at `q = 1`, where each is `-3`. -/
theorem middle_slot_value (q qinv lam : R) (h : q * qinv = 1) :
    qTrace4 q qinv 1 lam 1 1 = q * (lam + q ^ 2 + qinv ^ 2 + qinv ^ 4) := by
  unfold qTrace4
  linear_combination (-(qinv + qinv ^ 3)) * h

/-- At `q = 1` both end values are the classical Georgi–Jarlskog Clebsch `-3`. -/
theorem end_values_at_one :
    -((1 : ℤ) ^ 4 * qThree (1 : ℤ) 1) = -3 := by
  norm_num [qThree]

/-! ## Why an end slot: the colour commutant

On the fundamental of `U_q(sl₄)` the Chevalley generator `E_i` acts as the matrix
unit `e_{i,i+1}` and `F_i` as `e_{i+1,i}` (up to nonzero scalars, which do not affect
commutation with a diagonal operator). A diagonal operator `diag(a)` commutes with
`e_{i,j}` exactly when `a_i = a_j` (`diagonal_comm_unit_iff`).

Hypothesis (H): colour is the Hopf subalgebra `U_q(sl₃)` generated by the Chevalley
generators of a connected two-node subdiagram of `A₃`, that is nodes `{1, 2}` or
`{2, 3}`. A `B − L` charge must commute with colour. Under (H) a diagonal charge is
`diag(c, c, c, λ)` or `diag(λ, c, c, c)` (`colour_commutant_nodes12`,
`colour_commutant_nodes23`), so the lepton sits at an end slot. Conversely the three
colour slots are consecutive, the vertex set of a connected `A₂`, exactly when the
lepton slot is an end (`complement_consecutive_iff_end`). A middle lepton slot needs a
colour `sl₃` whose simple roots are not simple roots of `sl₄`.

With quark entries normalised to `1`, (H) and `q`-tracelessness force
`g = -q^{±4}[3]_q` (`qClebsch_of_colour_commutant`). -/

/-- The matrix unit `e_{i,j}` on the four-dimensional fundamental. -/
def unit4 (i j : Fin 4) : Matrix (Fin 4) (Fin 4) R :=
  Matrix.of fun x y => if x = i ∧ y = j then 1 else 0

/-- A diagonal operator commutes with `e_{i,j}` exactly when its `i` and `j` entries agree. -/
theorem diagonal_comm_unit_iff (a : Fin 4 → R) (i j : Fin 4) :
    Matrix.diagonal a * unit4 i j = unit4 i j * Matrix.diagonal a ↔ a i = a j := by
  constructor
  · intro hc
    have := congrFun (congrFun hc i) j
    simpa [Matrix.diagonal_mul, Matrix.mul_diagonal, unit4] using this
  · intro h
    ext x y
    simp only [Matrix.diagonal_mul, Matrix.mul_diagonal, unit4, Matrix.of_apply]
    by_cases hx : x = i <;> by_cases hy : y = j
    · subst hx; subst hy; simp [h]
    all_goals simp [hx, hy]

/-- Commuting with the colour generators `E₁, E₂, F₁, F₂` (nodes `{1, 2}`) forces the
first three diagonal entries to agree. -/
theorem colour_commutant_nodes12 (a : Fin 4 → R) :
    (Matrix.diagonal a * unit4 0 1 = unit4 0 1 * Matrix.diagonal a ∧
      Matrix.diagonal a * unit4 1 2 = unit4 1 2 * Matrix.diagonal a ∧
      Matrix.diagonal a * unit4 1 0 = unit4 1 0 * Matrix.diagonal a ∧
      Matrix.diagonal a * unit4 2 1 = unit4 2 1 * Matrix.diagonal a) ↔
      (a 0 = a 1 ∧ a 1 = a 2) := by
  simp only [diagonal_comm_unit_iff]
  constructor
  · rintro ⟨h1, h2, -, -⟩; exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, h2, h1.symm, h2.symm⟩

/-- Commuting with the colour generators of nodes `{2, 3}` forces the last three
diagonal entries to agree. -/
theorem colour_commutant_nodes23 (a : Fin 4 → R) :
    (Matrix.diagonal a * unit4 1 2 = unit4 1 2 * Matrix.diagonal a ∧
      Matrix.diagonal a * unit4 2 3 = unit4 2 3 * Matrix.diagonal a ∧
      Matrix.diagonal a * unit4 2 1 = unit4 2 1 * Matrix.diagonal a ∧
      Matrix.diagonal a * unit4 3 2 = unit4 3 2 * Matrix.diagonal a) ↔
      (a 1 = a 2 ∧ a 2 = a 3) := by
  simp only [diagonal_comm_unit_iff]
  constructor
  · rintro ⟨h1, h2, -, -⟩; exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, h2, h1.symm, h2.symm⟩

/-- The three slots other than `k` are consecutive (the vertex set of a connected `A₂`
inside `A₃`) exactly when `k` is an end slot. -/
theorem complement_consecutive_iff_end (k : Fin 4) :
    (∃ i : Fin 2, ∀ x : Fin 4,
        x ≠ k ↔ (x.val = i.val ∨ x.val = i.val + 1 ∨ x.val = i.val + 2)) ↔
      (k = 0 ∨ k = 3) := by
  revert k; decide

/-- Under (H) with quark entries `1`: if the charge commutes with the colour generators
of nodes `{1, 2}` it is `diag(1, 1, 1, λ)`, and `q`-tracelessness gives `λ = -q⁴[3]_q`;
for nodes `{2, 3}` it is `diag(λ, 1, 1, 1)` and `λ = -q⁻⁴[3]_q`. -/
theorem qClebsch_of_colour_commutant (q qinv : R) (h : q * qinv = 1) (a : Fin 4 → R) :
    ((a 0 = 1 ∧ a 0 = a 1 ∧ a 1 = a 2 ∧
        qTrace4 q qinv (a 0) (a 1) (a 2) (a 3) = 0) →
        a 3 = -(q ^ 4 * qThree q qinv)) ∧
      ((a 3 = 1 ∧ a 1 = a 2 ∧ a 2 = a 3 ∧
        qTrace4 q qinv (a 0) (a 1) (a 2) (a 3) = 0) →
        a 0 = -(qinv ^ 4 * qThree q qinv)) := by
  constructor
  · rintro ⟨h0, h01, h12, ht⟩
    have e1 : a 1 = 1 := h01 ▸ h0
    have e2 : a 2 = 1 := h12 ▸ e1
    rw [h0, e1, e2] at ht
    exact (lepton_last_iff q qinv (a 3) h).1 ht
  · rintro ⟨h3, h12, h23, ht⟩
    have e2 : a 2 = 1 := h23.trans h3
    have e1 : a 1 = 1 := h12.trans e2
    rw [e1, e2, h3] at ht
    exact (lepton_first_iff q qinv (a 0) h).1 ht

end QOU.StandardModel.QTracelessBLClebsch
