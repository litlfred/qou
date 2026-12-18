/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.StandardModelCompletenessAndObstructions
import QOU.StandardModel.TransferChannelAndQuantumPressureCalculus

/-!
# SM-36 rows 33-35 as real operators: the jet differentials are the Euler operator

The 36-row operator table (`QouOperatorClass`) is an inductive label set. This file ties the three
`jetDifferential` rows to an actual operator: the Euler derivation `q ∂_q` on `R[q, q⁻¹]`
(`euler`, `TransferChannelCalculus`). A `jetDifferential n _` multi-index acts as the `n`-fold
iterate `euler^n`; every other multi-index has no operator here (`none`), so the map is honest
about which rows are still labels.

Ring-first (`[CommRing R]`), no `sorry`, no axiom, no measured value.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Sm36RealOperators

open LaurentPolynomial
open QOU.StandardModel.TransferChannelCalculus
open QOU.StandardModel.StandardModelCompletenessAndObstructions

variable (R : Type*) [CommRing R]

/-- The `n`-fold iterate of the Euler operator `q ∂_q` (order-`n` jet differential). -/
noncomputable def jetOp : ℕ → (R[T;T⁻¹] →+ R[T;T⁻¹])
  | 0 => AddMonoidHom.id _
  | n + 1 => (euler R).comp (jetOp n)

/-- The operator, if any, that a multi-index acts as. Only the `jetDifferential` family has one. -/
noncomputable def indexOp : QouOperatorMultiIndex → Option (R[T;T⁻¹] →+ R[T;T⁻¹])
  | .jetDifferential n _ => some (jetOp R n)
  | _ => none

/-- The operator of a table row, through `operatorMultiIndex`. -/
noncomputable def rowOp (c : QouOperatorClass) : Option (R[T;T⁻¹] →+ R[T;T⁻¹]) :=
  indexOp R (operatorMultiIndex c)

/-- On a monomial the order-`n` jet differential multiplies by `m ^ n`. -/
theorem jetOp_T (n : ℕ) (m : ℤ) : jetOp R n (T m) = ((m : R) ^ n) • T m := by
  induction n with
  | zero => simp [jetOp]
  | succ n ih =>
    simp only [jetOp, AddMonoidHom.comp_apply, ih]
    rw [smul_eq_C_mul, euler_C_mul_T, smul_eq_C_mul, ← mul_assoc, ← map_mul]
    simp [smul_eq_C_mul, pow_succ, mul_comm, mul_assoc]

/-- `q ∂_q` is bar-odd: `E (f(q⁻¹)) = - (E f)(q⁻¹)`. -/
theorem euler_invert (f : R[T;T⁻¹]) : euler R (invert f) = -invert (euler R f) := by
  induction f using LaurentPolynomial.induction_on' with
  | add f g hf hg => simp only [map_add, hf, hg, neg_add]
  | C_mul_T n a =>
    rw [map_mul, invert_C, invert_T, euler_C_mul_T, euler_C_mul_T, smul_eq_C_mul, smul_eq_C_mul,
      map_mul, map_mul, invert_C, invert_T, map_intCast, invert_C]
    simp only [Int.cast_neg, neg_mul, map_intCast]

/-- The order-`n` jet differential has bar parity `(-1)^n`. -/
theorem jetOp_invert (n : ℕ) (f : R[T;T⁻¹]) :
    jetOp R n (invert f) = (-1 : R) ^ n • invert (jetOp R n f) := by
  induction n generalizing f with
  | zero => simp [jetOp]
  | succ n ih =>
    simp only [jetOp, AddMonoidHom.comp_apply]
    rw [ih, smul_eq_C_mul, euler_C_mul, euler_invert, smul_eq_C_mul, pow_succ]
    simp [mul_comm]

/-! ## Rows 33-35 -/

theorem row33_op : rowOp R .simplicialReggeDeficitAndBraidEntropyGravity = some (jetOp R 2) := rfl
theorem row34_op : rowOp R .localQDifferentialHeckeSkeinAndRibbonDispersion = some (jetOp R 1) :=
  rfl
theorem row35_op : rowOp R .reebKmsNonZeroQDifferentialDissipation = some (jetOp R 1) := rfl

/-- Row 34: `D[1,+; h_q]` is `euler`, and it sends `h_q = q - q⁻¹` to `d_q = q + q⁻¹`. -/
theorem row34_acts_hq_to_dq :
    ∃ op, rowOp R .localQDifferentialHeckeSkeinAndRibbonDispersion = some op ∧
      op (hL R) = dL R :=
  ⟨jetOp R 1, rfl, by simpa [jetOp] using euler_quantum_pressure_identities.2.2.2.1⟩

/-- Row 35: `D[1,-; ħ_q]` is `euler`, and it sends `ħ_q = 1 - q⁻¹` to `q⁻¹ = 1 - ħ_q`. -/
theorem row35_acts_hbar_to_qinv :
    ∃ op, rowOp R .reebKmsNonZeroQDifferentialDissipation = some op ∧
      op (hbarL R) = T (-1) ∧ T (-1) = 1 - hbarL R := by
  refine ⟨jetOp R 1, rfl, by simpa [jetOp] using euler_quantum_pressure_identities.2.2.2.2.1, ?_⟩
  simp [hbarL]

/-- Row 33: `D[2,+]` is the second iterate of `euler`; it sends `-Q_bulk` to `d_q`. -/
theorem row33_acts_bulk_to_dq :
    ∃ op, rowOp R .simplicialReggeDeficitAndBraidEntropyGravity = some op ∧
      op (-qPressureBulkL R) = dL R := by
  refine ⟨jetOp R 2, rfl, ?_⟩
  simp only [jetOp, AddMonoidHom.comp_apply, AddMonoidHom.id_apply]
  rw [euler_quantum_pressure_identities.2.2.1, euler_quantum_pressure_identities.2.2.2.1]

/-- The first-order rows (34, 35) are bar-odd as operators; the second-order row 33 is bar-even. -/
theorem jetRows_bar_parity (f : R[T;T⁻¹]) :
    jetOp R 1 (invert f) = -invert (jetOp R 1 f) ∧ jetOp R 2 (invert f) = invert (jetOp R 2 f) := by
  have h1 := jetOp_invert R 1 f
  have h2 := jetOp_invert R 2 f
  constructor
  · simpa [smul_eq_C_mul] using h1
  · simpa [smul_eq_C_mul] using h2

end QOU.StandardModel.Sm36RealOperators
