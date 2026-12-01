/-
F12i: the one-row Molien weight equals the Frobenius (τ₀) mass of the symmetric idempotent (n = 3).

Balanced q-integers [1] = 1, [2] = q + q⁻¹, [3] = q² + 1 + q⁻². The owner-ruled Molien weight of
λ = (3) is f^λ·q^{−κ}·qDim/[3]! with f = 1, κ = 0 + 1 + 2 = 3, qDim((3)) = 1, i.e. q⁻³/([2][3]).
The τ₀ mass of e₃ = y₃/P is 1/P with P = P_{S₃}(q²) = (1 + q²)(1 + q² + q⁴).
`molien_onerow_three` proves they are equal (sorry-free), so premise C at n = 3 is the Molien
one-row weight.
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace F12i

theorem molien_onerow_three {R : Type*} [Field R] (q : R) (hq : q ≠ 0)
    (h2 : 1 + q ^ 2 ≠ 0) (h3 : 1 + q ^ 2 + q ^ 4 ≠ 0) :
    (q ^ 3)⁻¹ / ((q + q⁻¹) * (q ^ 2 + 1 + q⁻¹ ^ 2))
      = 1 / ((1 + q ^ 2) * (1 + q ^ 2 + q ^ 4)) := by
  have e2 : q + q⁻¹ = (1 + q ^ 2) / q := by field_simp; ring
  have e3 : q ^ 2 + 1 + q⁻¹ ^ 2 = (1 + q ^ 2 + q ^ 4) / q ^ 2 := by field_simp; ring
  rw [e2, e3]
  field_simp

end F12i
