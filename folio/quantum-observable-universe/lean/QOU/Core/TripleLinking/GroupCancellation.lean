import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Group
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic

/-!
# Cancellations in groups

Identities in a group, and the sum of two triples of linking numbers, for the composition law of loops.

-- Ref: elementary; used for [dgkmsv2009] §5.
-/

set_option autoImplicit false

namespace QOU.TripleLinking

variable {P : Type*} [Group P]

lemma mul_pow_cancel_left (x y : P) : x * (x ^ (1 : ℤ) * y ^ (0 : ℤ))⁻¹ = 1 := by group

lemma mul_pow_cancel_right (x y : P) : y * (x ^ (0 : ℤ) * y ^ (1 : ℤ))⁻¹ = 1 := by group

lemma quot_cancel (a v b : P) : a * (v * b * v⁻¹)⁻¹ * v * b = a * v := by group

lemma ends_add {R : Type*} [CommRing R] (p q p' q' : R) : (![-q, p, 0] + ![-q', p', 0] : Fin 3 → R) = ![-(q + q'), p + p', 0] := by
  ext i; fin_cases i <;> simp; ring

end QOU.TripleLinking
