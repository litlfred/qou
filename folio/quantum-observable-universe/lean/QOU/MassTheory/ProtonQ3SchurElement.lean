/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import QOU.MassTheory.PoincareCenteringOfQ3
import Mathlib.Algebra.Polynomial.Derivative

set_option autoImplicit false

/-!
# The proton's `/q³`: it is the Schur element of the sign character of `H₃`

Thread "Justify the proton's /q³ normalisation" (2026-11-21). Follows
`QOU.MassTheory.PoincareCentering` (bean `qou-24w9`), which showed that the
factor in

    F_Bor(q) = |tr_M(β_Bor, q)| · [3]_q! / q³

is `P(q⁻¹)`, the Poincaré polynomial of `S₃` at the inverse variable, that the
writhe prefactor is `1` on `β_Bor`, and that `/q³` is the only bar-asymmetric step.

This file asks the coordinator's four questions in turn and answers them with
theorems. No measured value enters any statement; `q` is a variable throughout.
-/

namespace QOU.MassTheory.ProtonQ3Schur

open QOU.MassTheory.PoincareCentering

section SchurRing

/-! ### The ring forms

Over a commutative ring, for a unit `q`, with `⁻¹` read as `Ring.inverse`. The field definitions
are unchanged; `schurTrivR_eq`, `schurSignR_eq` and `schurReflR_eq` identify the two over a field. -/

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- Schur element of the trivial character, `P(q)`. -/
def schurTrivR (q : R) : R := poincareS3R q

/-- Schur element of the sign character, `P(q⁻¹)`. -/
noncomputable def schurSignR (q : R) : R := poincareS3R (ri q)

/-- Schur element of the reflection character, the balanced `[3]_q`. -/
noncomputable def schurReflR (q : R) : R := q ^ 2 + 1 + ri q ^ 2

/-- The three trace conditions on `τ = a·χ_triv + b·χ_sign + c·χ_refl`. -/
structure IsSchurInverseR (q a b c : R) : Prop where
  at_one : a + b + 2 * c = 1
  at_s : q * a - ri q * b + (q - ri q) * c = 0
  at_s1s2 : q ^ 2 * a + ri q ^ 2 * b - c = 0

/-- **Uniqueness of the Schur elements**, over a commutative ring. -/
theorem schur_inverse_uniqueR {q a b c : R} (hq : IsUnit q) (h : IsSchurInverseR q a b c) :
    a * schurTrivR q = 1 ∧ b * schurSignR q = 1 ∧ c * schurReflR q = 1 := by
  have hq' : q * ri q - 1 = 0 := by rw [Ring.mul_inverse_cancel _ hq]; ring
  have E2 : q ^ 2 * a - b + (q ^ 2 - 1) * c = 0 := by
    linear_combination q * h.at_s + (b + c) * hq'
  have E3 : q ^ 4 * a + b - q ^ 2 * c = 0 := by
    linear_combination q ^ 2 * h.at_s1s2 - b * (q * ri q + 1) * hq'
  have E1 := h.at_one
  have ha : a * (1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6) = 1 := by
    linear_combination E1 + (q ^ 2 + 2) * E2 + (q ^ 2 + 1) * E3
  have hb : b * (q ^ 6 + 2 * q ^ 4 + 2 * q ^ 2 + 1) = q ^ 6 := by
    linear_combination q ^ 6 * E1 - q ^ 2 * (2 * q ^ 2 + 1) * E2 + (q ^ 2 + 1) * E3
  have hc : c * (q ^ 4 + q ^ 2 + 1) = q ^ 2 := by
    linear_combination q ^ 2 * E1 + (q ^ 2 - 1) * E2 - E3
  refine ⟨?_, ?_, ?_⟩
  · unfold schurTrivR poincareS3R; linear_combination ha
  · unfold schurSignR poincareS3R
    linear_combination (-(q*(ri q) + 1)*(q^4*b*(ri q)^4 - q^4*(ri q)^4 + 2*q^2*b*(ri q)^4
        + q^2*b*(ri q)^2 - q^2*(ri q)^2 + 2*b*(ri q)^4 + 2*b*(ri q)^2 + b - 1)) * hq' + ((ri q)^6) * hb
  · unfold schurReflR
    linear_combination (-(q*(ri q) + 1)*(q^2*c + c - 1)) * hq' + ((ri q)^2) * hc

/-- **The factor in `F_Bor` is the sign Schur element.** -/
theorem fBor_normaliser_eq_schurSignR {q : R} (hq : IsUnit q) :
    qFactThreeBalancedR q * ri (q ^ 3) = schurSignR q :=
  code_form_eq_poincare_barR hq

/-- The trivial Schur element is `q³·[3]_q!`. -/
theorem schurTriv_eqR {q : R} (hq : IsUnit q) : schurTrivR q = q ^ 3 * qFactThreeBalancedR q := by
  rw [balanced_is_already_centeredR hq, ← Ring.inverse_pow]
  unfold schurTrivR
  linear_combination (-(poincareS3R q)*(q^2*(ri q)^2 + q*(ri q) + 1)) * (Ring.mul_inverse_cancel _ hq)

/-- The balanced `[3]_q!` is the geometric mean of the two linear Schur elements. -/
theorem schurTriv_mul_schurSignR {q : R} (hq : IsUnit q) :
    schurTrivR q * schurSignR q = qFactThreeBalancedR q ^ 2 := by
  rw [schurTriv_eqR hq, ← fBor_normaliser_eq_schurSignR hq, ← Ring.inverse_pow]
  linear_combination ((qFactThreeBalancedR q)^2*(q^2*(ri q)^2 + q*(ri q) + 1)) *
    (Ring.mul_inverse_cancel _ hq)

/-- **The mirror ratio is the generic degree of the sign character:** `c_triv · c_sign⁻¹ = q⁶`. -/
theorem schurTriv_div_schurSignR {q : R} (hq : IsUnit q) (hs : IsUnit (schurSignR q)) :
    schurTrivR q * ri (schurSignR q) = q ^ 6 := by
  have h1 : schurTrivR q = q ^ 6 * schurSignR q := by
    rw [schurTriv_eqR hq, ← fBor_normaliser_eq_schurSignR hq, ← Ring.inverse_pow]
    linear_combination (-q^3*(qFactThreeBalancedR q)*(q^2*(ri q)^2 + q*(ri q) + 1)) *
      (Ring.mul_inverse_cancel _ hq)
  rw [h1, mul_assoc, Ring.mul_inverse_cancel _ hs, mul_one]

/-- Classical limits at `q = 1`. -/
theorem classical_limitsR :
    schurTrivR (1 : R) = 6 ∧ schurSignR (1 : R) = 6 ∧
      qFactThreeBalancedR (1 : R) = 6 ∧ schurReflR (1 : R) = 3 := by
  unfold schurTrivR schurSignR qFactThreeBalancedR schurReflR poincareS3R
  simp only [Ring.inverse_one]
  norm_num

end SchurRing

section TensionRing

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

private theorem ri_neg {q : R} (hq : IsUnit q) : ri (-q) = -ri q :=
  Ring.inverse_unit ⟨-q, -ri q, by rw [neg_mul_neg, Ring.mul_inverse_cancel _ hq],
    by rw [neg_mul_neg, Ring.inverse_mul_cancel _ hq]⟩

/-- `tr_z(x₋)` from the six basis traces. -/
noncomputable def trXMinusR (q z : R) : R :=
  1 + 2 * ri (-q) * z + 2 * (ri (-q)) ^ 2 * z ^ 2 + (ri (-q)) ^ 3 * (z * (1 + (q - (ri q)) * z))

/-- `tr_z(x₊)` from the six basis traces. -/
noncomputable def trXPlusR (q z : R) : R :=
  1 + 2 * q * z + 2 * q ^ 2 * z ^ 2 + q ^ 3 * (z * (1 + (q - (ri q)) * z))

theorem trXMinus_factorR (q z : R) (hq : IsUnit q) :
    trXMinusR q z = (z - q) * (z * (q ^ 2 + 1) - q ^ 3) * ri (q ^ 4) := by
  unfold trXMinusR
  rw [ri_neg hq]
  try simp only [← Ring.inverse_pow]
  · linear_combination (-q^3*(ri q)^3 + 2*q^2*z*(ri q)^3 - q^2*(ri q)^2 - q*z^2*(ri q)^3
      + 2*q*z*(ri q)^2 - q*(ri q) - 2*z^2*(ri q)^2 + z*(ri q)^3 + 2*z*(ri q) - 1) * (Ring.mul_inverse_cancel _ hq)

theorem trXPlus_factorR (q z : R) (hq : IsUnit q) :
    trXPlusR q z = (q * z + 1) * (q ^ 3 * z + q * z + 1) := by
  unfold trXPlusR
  try simp only [div_eq_mul_inv, ← Ring.inverse_pow, Ring.mul_inverse_rev]
  · linear_combination (-q^2*z^2) * (Ring.mul_inverse_cancel _ hq)

end TensionRing

section DerivativeRing

/-! The formal polynomial derivative statements hold over **every** commutative ring `R` (`[CommRing R]`,
`qou-dk7p`: zero normed-field or analytic calculus hypotheses; exact `Polynomial.derivative`
evaluation in `R[X]`). The convention-D point is written out as `q³/(q² + 1)`. -/

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- Polynomial in `z` representing `tr_z(x₋) = (z - q)(z(q² + 1) - q³) / q⁴` over any commutative ring `R`. -/
noncomputable def trXMinusPolyR (q : R) : Polynomial R :=
  Polynomial.C (ri (q ^ 4)) *
    ((Polynomial.X - Polynomial.C q) *
      (Polynomial.X * Polynomial.C (q ^ 2 + 1) - Polynomial.C (q ^ 3)))

/-- `trXMinusPolyR q` evaluates identically to `trXMinusR q z` for `q ≠ 0`. -/
theorem trXMinusPoly_evalR {q : R} (h0 : IsUnit q) (z : R) :
    (trXMinusPolyR q).eval z = trXMinusR q z := by
  rw [trXMinus_factorR q z h0]
  unfold trXMinusPolyR
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
  ring

/-- **`∂_z tr_z(x₋)` at `z_D` is `−q⁻³` (algebraic `Polynomial.derivative` over any commutative ring).**
Only the formal polynomial derivative is proved here. Reading `−∂_z tr_z(x₋)|_{z_D}` as a
modified (Geer–Patureau-Mirand) dimension of the killed block is an interpretation, not a theorem,
and the value depends on using `z` as the coordinate (`trXMinus_idempotent_coord_slopeR`). -/
theorem trXMinus_slope_zDR {q : R} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    (Polynomial.derivative (trXMinusPolyR q)).eval (q ^ 3 * ri (q ^ 2 + 1)) = -ri (q ^ 3) := by
  unfold trXMinusPolyR
  simp only [Polynomial.derivative_mul, Polynomial.derivative_sub, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_sub,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_zero,
    zero_mul, mul_zero, zero_add, sub_zero, one_mul]
  try simp only [← Ring.inverse_pow]
  · linear_combination (-(ri q)^3*(2*q^8*(ri q)^4*ri (q ^ 2 + 1) + 2*q^7*(ri q)^3*ri (q ^ 2 + 1)
      + 3*q^6*(ri q)^4*ri (q ^ 2 + 1) - 2*q^6*(ri q)^4 + 2*q^6*(ri q)^2*ri (q ^ 2 + 1) + 2*q^5*(ri q)^3*ri (q ^ 2
      + 1) - 2*q^5*(ri q)^3 + 2*q^5*(ri q)*ri (q ^ 2 + 1) + q^4*(ri q)^4*ri (q ^ 2 + 1) - q^4*(ri q)^4
      + 2*q^4*(ri q)^2*ri (q ^ 2 + 1) - 2*q^4*(ri q)^2 + 2*q^3*(ri q)*ri (q ^ 2 + 1) - 2*q^3*(ri q)
      + 1)) * (Ring.mul_inverse_cancel _ h0) + (q^4*(ri q)^7*(2*q^3*(ri q) + q*(ri q) - 1)) * (Ring.mul_inverse_cancel _ h1)

/-- The same function as the named trace, via `trXMinus_factorR`. -/
theorem trXMinus_eq_funR {q : R} (h0 : IsUnit q) :
    (fun z => trXMinusR q z) = (fun z => (z - q) * (z * (q ^ 2 + 1) - q ^ 3) * ri (q ^ 4)) := by
  funext z
  exact trXMinus_factorR q z h0

/-- Polynomial in the idempotent coordinate `t = (q - z) / [2]_q` representing
`tr_{q - (q + (ri q)) t}(x₋)` over any commutative ring `R`. -/
noncomputable def trXMinusIdempPolyR (q : R) : Polynomial R :=
  Polynomial.C (ri (q ^ 4)) *
    ((Polynomial.C q - Polynomial.C (q + (ri q)) * Polynomial.X - Polynomial.C q) *
      ((Polynomial.C q - Polynomial.C (q + (ri q)) * Polynomial.X) * Polynomial.C (q ^ 2 + 1) -
        Polynomial.C (q ^ 3)))

theorem trXMinusIdempPoly_evalR {q : R} (h0 : IsUnit q) (t : R) :
    (trXMinusIdempPolyR q).eval t = trXMinusR q (q - (q + (ri q)) * t) := by
  rw [trXMinus_factorR q _ h0]
  unfold trXMinusIdempPolyR
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
  ring

/-- **The coordinate is not forced.** In the idempotent coordinate `t = τ(P₋) = (q − z)/[2]_q`,
the formal polynomial derivative at the convention-D point is `(q + (ri q)) · q⁻³` over any commutative ring,
so `−∂_t tr(x₋) = −[2]_q q⁻³`, not `q⁻³`. -/
theorem trXMinus_idempotent_coord_slopeR {q : R} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    (Polynomial.derivative (trXMinusIdempPolyR q)).eval
      ((q - q ^ 3 * ri (q ^ 2 + 1)) * ri (q + (ri q))) = (q + (ri q)) * ri (q ^ 3) := by
  have h2q : IsUnit (q + ri q) := by
    have : q + ri q = (q ^ 2 + 1) * ri q := by linear_combination (-q) * Ring.mul_inverse_cancel _ h0
    rw [this]; exact h1.mul h0.ringInverse
  unfold trXMinusIdempPolyR
  simp only [Polynomial.derivative_mul, Polynomial.derivative_sub, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_sub,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_zero,
    zero_mul, mul_zero, zero_add, sub_zero, mul_one]
  try simp only [← Ring.inverse_pow]
  · linear_combination ((ri q)^3*(q + (ri q))*(2*q^11*(ri q)^6*ri (q ^ 2 + 1)*ri (q + (ri q))
      + 2*q^10*(ri q)^7*ri (q ^ 2 + 1)*ri (q + (ri q)) + 2*q^10*(ri q)^5*ri (q ^ 2 + 1)*ri (q + (ri q))
      + 5*q^9*(ri q)^6*ri (q ^ 2 + 1)*ri (q + (ri q)) - 2*q^9*(ri q)^6*ri (q + (ri q)) + 2*q^9*(ri q)^4*ri (q ^ 2
      + 1)*ri (q + (ri q)) + 3*q^8*(ri q)^7*ri (q ^ 2 + 1)*ri (q + (ri q)) - 2*q^8*(ri q)^7*ri (q + (ri q))
      + 4*q^8*(ri q)^5*ri (q ^ 2 + 1)*ri (q + (ri q)) - 2*q^8*(ri q)^5*ri (q + (ri q)) + 2*q^8*(ri q)^3*ri (q ^ 2
      + 1)*ri (q + (ri q)) + 3*q^7*(ri q)^6*ri (q ^ 2 + 1)*ri (q + (ri q)) - 4*q^7*(ri q)^6*ri (q + (ri q))
      + 4*q^7*(ri q)^4*ri (q ^ 2 + 1)*ri (q + (ri q)) - 2*q^7*(ri q)^4*ri (q + (ri q)) + 2*q^7*(ri q)^2*ri (q ^ 2
      + 1)*ri (q + (ri q)) + q^6*(ri q)^7*ri (q ^ 2 + 1)*ri (q + (ri q)) - 2*q^6*(ri q)^7*ri (q + (ri q))
      + q^6*(ri q)^6 + 2*q^6*(ri q)^5*ri (q ^ 2 + 1)*ri (q + (ri q)) - 4*q^6*(ri q)^5*ri (q + (ri q))
      + 4*q^6*(ri q)^3*ri (q ^ 2 + 1)*ri (q + (ri q)) - 2*q^6*(ri q)^3*ri (q + (ri q)) + 2*q^6*(ri q)*ri (q ^ 2
      + 1)*ri (q + (ri q)) - 2*q^5*(ri q)^6*ri (q + (ri q)) + 2*q^5*(ri q)^5 + 2*q^5*(ri q)^4*ri (q ^ 2 + 1)*ri (q
      + (ri q)) - 4*q^5*(ri q)^4*ri (q + (ri q)) + 4*q^5*(ri q)^2*ri (q ^ 2 + 1)*ri (q + (ri q)) - 2*q^5*(ri q)^2*ri (q
      + (ri q)) - 2*q^4*(ri q)^5*ri (q + (ri q)) + 2*q^4*(ri q)^4 + 2*q^4*(ri q)^3*ri (q ^ 2 + 1)*ri (q
      + (ri q)) - 4*q^4*(ri q)^3*ri (q + (ri q)) + 2*q^4*(ri q)*ri (q ^ 2 + 1)*ri (q + (ri q)) - 2*q^4*(ri q)*ri (q
      + (ri q)) - 2*q^3*(ri q)^4*ri (q + (ri q)) + 2*q^3*(ri q)^3 + 2*q^3*(ri q)^2*ri (q ^ 2 + 1)*ri (q
      + (ri q)) - 4*q^3*(ri q)^2*ri (q + (ri q)) - 2*q^2*(ri q)^3*ri (q + (ri q)) + 2*q^2*(ri q)^2 - 2*q^2*(ri q)*ri (q
      + (ri q)) - 2*q*(ri q)^2*ri (q + (ri q)) + 2*q*(ri q) + 1)) * (Ring.mul_inverse_cancel _ h0) + (-q^6*(ri q)^9*(q
      + (ri q))*(2*q^4*(ri q)*ri (q + (ri q)) + 2*q^3*(ri q)^2*ri (q + (ri q)) + 2*q^2*(ri q)*ri (q + (ri q))
      + 2*q*(ri q)^2*ri (q + (ri q)) - q*(ri q) - 1)) * (Ring.mul_inverse_cancel _ h1) + (q^6*(ri q)^9*ri (q ^ 2 + 1)*(q
      + (ri q))*(q^2 + 1)*(q*(ri q) + 1)) * (Ring.mul_inverse_cancel _ h2q)

/-- Polynomial in `z` representing `tr_z(x₊) = (q z + 1)(q³ z + q z + 1)` over any commutative ring `R`. -/
noncomputable def trXPlusPolyR (q : R) : Polynomial R :=
  (Polynomial.C q * Polynomial.X + 1) *
    (Polynomial.C (q ^ 3) * Polynomial.X + Polynomial.C q * Polynomial.X + 1)

theorem trXPlusPoly_evalR {q : R} (h0 : IsUnit q) (z : R) :
    (trXPlusPolyR q).eval z = trXPlusR q z := by
  rw [trXPlus_factorR q z h0]
  unfold trXPlusPolyR
  simp only [Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_C,
    Polynomial.eval_one]

/-- **The trivial block, by the same rule.** `tr_z(x₊)` vanishes at `z₊ = −1/(q³ + q)`
(`trXPlus_zD_relabel`), and its formal polynomial derivative there is `q³` over any commutative ring. -/
theorem trXPlus_slope_zeroR {q : R} (_h0 : IsUnit q) (h1 : IsUnit (q ^ 3 + q)) :
    (Polynomial.derivative (trXPlusPolyR q)).eval (-ri (q ^ 3 + q)) = q ^ 3 := by
  unfold trXPlusPolyR
  simp only [Polynomial.derivative_mul, Polynomial.derivative_add, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.derivative_one, Polynomial.eval_add, Polynomial.eval_mul,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_one,
    zero_mul, zero_add, add_zero, mul_one]
  try simp only [div_eq_mul_inv, ← Ring.inverse_pow, Ring.mul_inverse_rev]
  · linear_combination (-2*q) * (Ring.mul_inverse_cancel _ h1)

/-- The same function as the named trace, via `trXPlus_factorR`. -/
theorem trXPlus_eq_funR {q : R} (h0 : IsUnit q) :
    (fun z => trXPlusR q z) = (fun z => (q * z + 1) * (q ^ 3 * z + q * z + 1)) := by
  funext z
  exact trXPlus_factorR q z h0

/-- **Both linear Schur elements from one rule.** With `d₊ = q³` the slope of `tr_z(x₊)` at its
zero and `d₋ = −q⁻³` that of `tr_z(x₋)` at `z_D` (`trXPlus_slope_zeroR`, `trXMinus_slope_zDR`):
`d₊·[3]_q! = c_triv` and `−d₋·[3]_q! = c_sign`. -/
theorem linear_blocks_derivative_ruleR {q : R} (h0 : IsUnit q) :
    q ^ 3 * qFactThreeBalancedR q = schurTrivR q ∧
      -(-ri (q ^ 3)) * qFactThreeBalancedR q = schurSignR q := by
  refine ⟨(schurTriv_eqR h0).symm, ?_⟩
  rw [neg_neg, ← fBor_normaliser_eq_schurSignR h0, mul_comm]

end DerivativeRing

local notation "ri" => Ring.inverse

section Schur

variable {K : Type*} [CommRing K]

private lemma ring_inv_inv {q : K} (hq : IsUnit q) : ri (ri q) = q := by
  conv_lhs => rw [← hq.unit_spec, Ring.inverse_unit, Ring.inverse_unit, inv_inv, hq.unit_spec]

private lemma isUnit_ring_inv {q : K} (hq : IsUnit q) : IsUnit (ri q) := by
  rw [← hq.unit_spec, Ring.inverse_unit]
  exact hq.unit⁻¹.isUnit

private lemma ring_inv_neg {q : K} (hq : IsUnit q) : ri (-q) = -ri q := by
  have h : (-q) * (-ri q) = 1 := by
    rw [neg_mul_neg]; exact Ring.mul_inverse_cancel q hq
  exact Ring.inverse_unit ⟨-q, -ri q, h, by rw [mul_comm]; exact h⟩

/-- Schur element of the trivial character, `P(q)`. -/
noncomputable def schurTriv (q : K) : K := schurTrivR q

/-- Schur element of the sign character, `P(q⁻¹)`. -/
noncomputable def schurSign (q : K) : K := schurSignR q

/-- Schur element of the 2-dimensional reflection character, the balanced `[3]_q`. -/
noncomputable def schurRefl (q : K) : K := schurReflR q

/-- The ring trivial Schur element agrees with `schurTriv`. -/
theorem schurTrivR_eq (q : K) : schurTrivR q = schurTriv q := rfl

/-- The ring sign Schur element agrees with `schurSign`. -/
theorem schurSignR_eq (q : K) : schurSignR q = schurSign q := rfl

/-- The ring reflection Schur element agrees with `schurRefl`. -/
theorem schurReflR_eq (q : K) : schurReflR q = schurRefl q := rfl

/-- `τ = a·χ_triv + b·χ_sign + c·χ_refl` satisfies `τ(1) = 1`, `τ(σ₁) = 0` and
`τ(σ₁σ₂) = 0`. Here `a, b, c` are the inverse Schur elements. -/
structure IsSchurInverse (q a b c : K) : Prop where
  at_one : a + b + 2 * c = 1
  at_s : q * a - ri q * b + (q - ri q) * c = 0
  at_s1s2 : q ^ 2 * a + ri q ^ 2 * b - c = 0

/-- **Uniqueness of the Schur elements.** Any solution of the three trace
conditions satisfies `a·P(q) = 1`, `b·P(q⁻¹) = 1` and `c·[3]_q = 1`. -/
theorem schur_inverse_unique {q a b c : K} (hq : IsUnit q)
    (h : IsSchurInverse q a b c) :
    a * schurTriv q = 1 ∧ b * schurSign q = 1 ∧ c * schurRefl q = 1 :=
  schur_inverse_uniqueR hq ⟨h.at_one, h.at_s, h.at_s1s2⟩

/-- **The factor in `F_Bor` is the sign Schur element.** -/
theorem fBor_normaliser_eq_schurSign (q : K) (hq : IsUnit q) :
    qFactThreeBalanced q * ri (q ^ 3) = schurSign q :=
  fBor_normaliser_eq_schurSignR hq

/-- The trivial Schur element is `q³·[3]_q!`. -/
theorem schurTriv_eq (q : K) (hq : IsUnit q) :
    schurTriv q = q ^ 3 * qFactThreeBalanced q :=
  schurTriv_eqR hq

/-- The balanced `[3]_q!` is the geometric mean of the two linear Schur elements. -/
theorem schurTriv_mul_schurSign (q : K) (hq : IsUnit q) :
    schurTriv q * schurSign q = qFactThreeBalanced q ^ 2 :=
  schurTriv_mul_schurSignR hq

/-- **The mirror ratio is the generic degree of the sign character:**
`c_triv · c_sign⁻¹ = q⁶`. -/
theorem schurTriv_div_schurSign (q : K) (hq : IsUnit q)
    (hs : IsUnit (schurSign q)) :
    schurTriv q * ri (schurSign q) = q ^ 6 :=
  schurTriv_div_schurSignR hq hs

/-- Classical limits: the linear Schur elements and `[3]_q!` all equal `6 = |S₃|`
at `q = 1`; the reflection one equals `3`. -/
theorem classical_limits :
    schurTriv (1 : K) = 6 ∧ schurSign (1 : K) = 6 ∧
      qFactThreeBalanced (1 : K) = 6 ∧ schurRefl (1 : K) = 3 := by
  unfold schurTriv schurSign schurTrivR schurSignR qFactThreeBalanced qFactThreeBalancedR
    schurRefl schurReflR poincareS3R
  simp only [Ring.inverse_one]
  norm_num

/-! ### The tension: convention D kills the block whose Schur element is used -/

/-- `tr_z(x₋)` from the six basis traces. -/
noncomputable def trXMinus (q z : K) : K := trXMinusR q z

/-- `tr_z(x₊)` from the six basis traces. -/
noncomputable def trXPlus (q z : K) : K := trXPlusR q z

/-- The ring form of `tr_z(x₋)` agrees with `trXMinus`. -/
theorem trXMinusR_eq (q z : K) : trXMinusR q z = trXMinus q z := rfl

/-- The ring form of `tr_z(x₊)` agrees with `trXPlus`. -/
theorem trXPlusR_eq (q z : K) : trXPlusR q z = trXPlus q z := rfl

theorem trXMinus_factor (q z : K) (hq : IsUnit q) :
    trXMinus q z = (z - q) * (z * (q ^ 2 + 1) - q ^ 3) * ri (q ^ 4) :=
  trXMinus_factorR q z hq

theorem trXPlus_factor (q z : K) (hq : IsUnit q) :
    trXPlus q z = (q * z + 1) * (q ^ 3 * z + q * z + 1) :=
  trXPlus_factorR q z hq

/-- Polynomial in `z` representing `tr_z(x₋) = (z - q)(z(q² + 1) - q³) · (q⁴)⁻¹` over any commutative ring `K`. -/
noncomputable def trXMinusPoly (q : K) : Polynomial K := trXMinusPolyR q

/-- The ring polynomial for `tr_z(x₋)` agrees with `trXMinusPoly`. -/
theorem trXMinusPolyR_eq (q : K) : trXMinusPolyR q = trXMinusPoly q := rfl

/-- `trXMinusPoly q` evaluates identically to `trXMinus q z` for `q` a unit. -/
theorem trXMinusPoly_eval {q : K} (h0 : IsUnit q) (z : K) :
    (trXMinusPoly q).eval z = trXMinus q z :=
  trXMinusPoly_evalR h0 z

/-- **`∂_z tr_z(x₋)` at `z_D` is `−(q³)⁻¹` (algebraic `Polynomial.derivative` over any `[CommRing K]`).** -/
theorem trXMinus_slope_zD {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    (Polynomial.derivative (trXMinusPoly q)).eval (q ^ 3 * ri (q ^ 2 + 1)) = -ri (q ^ 3) :=
  trXMinus_slope_zDR h0 h1

/-- The same function as the named trace, via `trXMinus_factor`. -/
theorem trXMinus_eq_fun {q : K} (h0 : IsUnit q) :
    (fun z => trXMinus q z) = (fun z => (z - q) * (z * (q ^ 2 + 1) - q ^ 3) * ri (q ^ 4)) :=
  trXMinus_eq_funR h0

/-- Polynomial in the idempotent coordinate `t = (q - z) · [2]_q⁻¹` representing
`tr_{q - (q + q⁻¹) t}(x₋)` over any commutative ring `K`. -/
noncomputable def trXMinusIdempPoly (q : K) : Polynomial K := trXMinusIdempPolyR q

/-- The ring polynomial in the idempotent coordinate agrees with `trXMinusIdempPoly`. -/
theorem trXMinusIdempPolyR_eq (q : K) : trXMinusIdempPolyR q = trXMinusIdempPoly q := rfl

theorem trXMinusIdempPoly_eval {q : K} (h0 : IsUnit q) (t : K) :
    (trXMinusIdempPoly q).eval t = trXMinus q (q - (q + ri q) * t) :=
  trXMinusIdempPoly_evalR h0 t

/-- **The coordinate is not forced.** In the idempotent coordinate `t = τ(P₋) = (q − z)·[2]_q⁻¹`,
the formal polynomial derivative at the convention-D point is `(q + q⁻¹) · (q³)⁻¹` over any `[CommRing K]`. -/
theorem trXMinus_idempotent_coord_slope {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    (Polynomial.derivative (trXMinusIdempPoly q)).eval
      ((q - q ^ 3 * ri (q ^ 2 + 1)) * ri (q + ri q)) = (q + ri q) * ri (q ^ 3) :=
  trXMinus_idempotent_coord_slopeR h0 h1

/-- Polynomial in `z` representing `tr_z(x₊) = (q z + 1)(q³ z + q z + 1)` over any commutative ring `K`. -/
noncomputable def trXPlusPoly (q : K) : Polynomial K := trXPlusPolyR q

/-- The ring polynomial for `tr_z(x₊)` agrees with `trXPlusPoly`. -/
theorem trXPlusPolyR_eq (q : K) : trXPlusPolyR q = trXPlusPoly q := rfl

theorem trXPlusPoly_eval {q : K} (h0 : IsUnit q) (z : K) :
    (trXPlusPoly q).eval z = trXPlus q z :=
  trXPlusPoly_evalR h0 z

/-- **The trivial block, by the same rule.** `tr_z(x₊)` vanishes at `z₊ = −(q³ + q)⁻¹`,
and its formal polynomial derivative there is `q³` over any `[CommRing K]`. -/
theorem trXPlus_slope_zero {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 3 + q)) :
    (Polynomial.derivative (trXPlusPoly q)).eval (-ri (q ^ 3 + q)) = q ^ 3 :=
  trXPlus_slope_zeroR h0 h1

/-- The same function as the named trace, via `trXPlus_factor`. -/
theorem trXPlus_eq_fun {q : K} (h0 : IsUnit q) :
    (fun z => trXPlus q z) = (fun z => (q * z + 1) * (q ^ 3 * z + q * z + 1)) :=
  trXPlus_eq_funR h0

/-- **Both linear Schur elements from one rule.** With `d₊ = q³` the slope of `tr_z(x₊)` at its
zero and `d₋ = −(q³)⁻¹` that of `tr_z(x₋)` at `z_D`: `d₊·[3]_q! = c_triv` and `−d₋·[3]_q! = c_sign`. -/
theorem linear_blocks_derivative_rule {q : K} (h0 : IsUnit q) :
    q ^ 3 * qFactThreeBalanced q = schurTriv q ∧
      -(-ri (q ^ 3)) * qFactThreeBalanced q = schurSign q :=
  linear_blocks_derivative_ruleR h0

end Schur

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private lemma ring_inv_pos {q : K} (hq : 0 < q) (hqu : IsUnit q) : 0 < ri q := by
  have h1 : (0 : K) < q * ri q := by rw [Ring.mul_inverse_cancel q hqu]; exact zero_lt_one
  exact pos_of_mul_pos_right h1 hq.le

private lemma unit_zpow_strictMono {q : K} (hq : 1 < q) (hqu : IsUnit q) :
    StrictMono (fun k : ℤ => ((hqu.unit ^ k : Kˣ) : K)) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hpos : ∀ m : ℤ, 0 < ((hqu.unit ^ m : Kˣ) : K) := by
    intro m
    cases m with
    | ofNat n =>
      rw [Int.ofNat_eq_natCast, zpow_natCast, Units.val_pow_eq_pow_val, hqu.unit_spec]
      exact pow_pos hq0 n
    | negSucc n =>
      rw [zpow_negSucc]
      have hmul : (((hqu.unit ^ (n + 1))⁻¹ : Kˣ) : K) * q ^ (n + 1) = 1 := by
        conv_lhs => rhs; rw [← hqu.unit_spec]
        rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, inv_mul_cancel, Units.val_one]
      have hp : 0 < q ^ (n + 1) := pow_pos hq0 (n + 1)
      have h1 : (0 : K) < (((hqu.unit ^ (n + 1))⁻¹ : Kˣ) : K) * q ^ (n + 1) := by
        rw [hmul]; exact zero_lt_one
      exact pos_of_mul_pos_left h1 hp.le
  intro a b hab
  obtain ⟨d, hd, rfl⟩ : ∃ d : ℕ, 0 < d ∧ b = a + d :=
    ⟨(b - a).toNat, by omega, by omega⟩
  dsimp only
  rw [zpow_add, zpow_natCast, Units.val_mul, Units.val_pow_eq_pow_val, hqu.unit_spec]
  have hd1 : 1 < q ^ d := one_lt_pow₀ hq hd.ne'
  nlinarith [hpos a]

theorem qFact_pos {q : K} (hq : 0 < q) (hqu : IsUnit q) : 0 < qFactThreeBalanced q := by
  unfold qFactThreeBalanced qFactThreeBalancedR
  have hi : 0 < ri q := ring_inv_pos hq hqu
  positivity

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Existence:** the three named Schur elements do solve the trace conditions over any commutative
ring where `q`, `schurTriv q`, `schurSign q`, and `schurRefl q` are units. -/
theorem isSchurInverse_schur {q : K} (h0 : IsUnit q) (hT : IsUnit (schurTriv q))
    (hS : IsUnit (schurSign q)) (hR : IsUnit (schurRefl q)) :
    IsSchurInverse q (ri (schurTriv q)) (ri (schurSign q)) (ri (schurRefl q)) := by
  have eT := Ring.mul_inverse_cancel _ hT
  have eS := Ring.mul_inverse_cancel _ hS
  have eR := Ring.mul_inverse_cancel _ hR
  have e0 := Ring.mul_inverse_cancel q h0
  unfold schurTriv schurTrivR poincareS3R at eT ⊢
  unfold schurSign schurSignR poincareS3R at eS ⊢
  unfold schurRefl schurReflR at eR ⊢
  refine ⟨?_, ?_, ?_⟩ <;>
  · generalize ri (1 + 2 * ri q ^ 2 + 2 * ri q ^ 4 + ri q ^ 6) = B at *
    generalize ri (q ^ 2 + 1 + ri q ^ 2) = C at *
    generalize ri (1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6) = A at *
    generalize ri q = w at *
    first
    | linear_combination (norm := ring1) (-A*B*C*(q*w + 1)*(q^6*w^4 + 2*q^6*w^2 + 2*q^6 + q^4*w^6 + 3*q^4*w^4
        + 5*q^4*w^2 + 4*q^4 + 2*q^2*w^6 + 5*q^2*w^4 + 7*q^2*w^2 + 5*q^2 + 2*w^6 + 4*w^4 + 5*w^2
        + 3)) * e0 + (B*C*(q^2*w^6 + 2*q^2*w^4 + 2*q^2*w^2 + w^8 + w^6 - 2*w^2 - 2)) * eT
        + (-C*(A*q^2 + A*w^2 + A - q^2 - w^2 + 1)) * eS + (-A - B + 1) * eR
    | linear_combination (norm := ring1) (-A*B*C*(q - w)*(q^6 - q^5*w^5 - 2*q^5*w^3 - q^5*w - q^4*w^4
        + 2*q^4 - 2*q^3*w^5 - 3*q^3*w^3 - q^3*w + 2*q^2*w^2 + 3*q^2 - q*w^5 - q*w^3 + w^6 + 2*w^4
        + 3*w^2 + 2)) * e0 + (B*C*(q^2*w - q*w^6 - 2*q*w^4 - 2*q*w^2 - q + w^7 + 2*w^5 + 3*w^3
        + 2*w)) * eT + (-C*(A*q^3 + A*q*w^2 + A*q + q - w)) * eS + (-A*q + B*w) * eR
    | linear_combination (norm := ring1) (A*B*C*(q*w + 1)*(q^6 - q^4*w^4 - q^4*w^2 + q^4 - q^2*w^4 - q^2*w^2 + q^2
        + w^6 + w^4 + w^2 + 1)) * e0 + (-B*C*(q^2*w^2 - w^6 - w^4 - w^2 - 1)) * eT + (-C*(A*q^4
        + A*q^2*w^2 + A*q^2 - 1)) * eS + (-A*q^2 - B*w^2) * eR

/-- For `q > 1`: `c_sign < [3]_q!`. -/
theorem schurSign_lt_balanced {q : K} (hq : 1 < q) (hqu : IsUnit q) :
    schurSign q < qFactThreeBalanced q := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have hmul : schurSign q * q ^ 3 = qFactThreeBalanced q := by
    rw [← fBor_normaliser_eq_schurSign q hqu, mul_assoc, Ring.inverse_mul_cancel _ (hqu.pow 3),
      mul_one]
  have hf := qFact_pos h0 hqu
  have h3 : 1 < q ^ 3 := one_lt_pow₀ hq (by norm_num)
  have hspos : 0 < schurSign q := pos_of_mul_pos_left (hmul ▸ hf) (pow_pos h0 3).le
  nlinarith

/-- For `q > 1`: `[3]_q! < c_triv`. -/
theorem balanced_lt_schurTriv {q : K} (hq : 1 < q) (hqu : IsUnit q) :
    qFactThreeBalanced q < schurTriv q := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  rw [schurTriv_eq q hqu]
  have hf := qFact_pos h0 hqu
  have h3 : 1 < q ^ 3 := one_lt_pow₀ hq (by norm_num)
  nlinarith

/-- **Admissibility, Schur reading (sign).** For `q > 1` a unit,
`q^k · [3]_q! = c_sign` iff `k = −3`. -/
theorem qpow_fact_eq_schurSign_iff {q : K} (hq : 1 < q) (hqu : IsUnit q) (k : ℤ) :
    ((hqu.unit ^ k : Kˣ) : K) * qFactThreeBalanced q = schurSign q ↔ k = -3 := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have hf := (qFact_pos h0 hqu).ne'
  have h3 : ((hqu.unit ^ (-3 : ℤ) : Kˣ) : K) = ri (q ^ 3) := by
    rw [show (-3 : ℤ) = -((3 : ℕ) : ℤ) from rfl, zpow_neg, zpow_natCast]
    conv_rhs => rw [← hqu.unit_spec, ← Units.val_pow_eq_pow_val, Ring.inverse_unit]
  rw [← fBor_normaliser_eq_schurSign q hqu, mul_comm _ (ri (q ^ 3)), ← h3,
    mul_left_inj' hf]
  exact (unit_zpow_strictMono hq hqu).injective.eq_iff

/-- **Admissibility, Schur reading (trivial).** For `q > 1` a unit,
`q^k · [3]_q! = c_triv` iff `k = 3`. -/
theorem qpow_fact_eq_schurTriv_iff {q : K} (hq : 1 < q) (hqu : IsUnit q) (k : ℤ) :
    ((hqu.unit ^ k : Kˣ) : K) * qFactThreeBalanced q = schurTriv q ↔ k = 3 := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have hf := (qFact_pos h0 hqu).ne'
  have h3 : ((hqu.unit ^ (3 : ℤ) : Kˣ) : K) = q ^ 3 := by
    rw [show (3 : ℤ) = ((3 : ℕ) : ℤ) from rfl, zpow_natCast, Units.val_pow_eq_pow_val, hqu.unit_spec]
  rw [schurTriv_eq q hqu, ← h3, mul_left_inj' hf]
  exact (unit_zpow_strictMono hq hqu).injective.eq_iff

/-- **Admissibility, bar reading.** For `q > 1` a unit, `q^k · [3]_q!` is invariant
under `q ↦ q⁻¹` iff `k = 0`. -/
theorem qpow_fact_bar_symmetric_iff {q : K} (hq : 1 < q) (hqu : IsUnit q) (k : ℤ) :
    ((hqu.unit⁻¹ ^ k : Kˣ) : K) * qFactThreeBalanced (ri q) =
      ((hqu.unit ^ k : Kˣ) : K) * qFactThreeBalanced q ↔ k = 0 := by
  have h0 : 0 < q := lt_trans zero_lt_one hq
  have hf := (qFact_pos h0 hqu).ne'
  have hbar : qFactThreeBalanced q = qFactThreeBalanced (ri q) :=
    balanced_is_bar_symmetric q hqu
  rw [← hbar, mul_left_inj' hf, inv_zpow', (unit_zpow_strictMono hq hqu).injective.eq_iff]
  omega

/-- `c_sign` and the reflection Schur element `[3]_q` coincide only at
`q⁴ = q² + 1` (that is, `q² = φ`). -/
theorem schurSign_eq_schurRefl_iff {q : K} (hq : 0 < q) (h0 : IsUnit q) :
    schurSign q = schurRefl q ↔ q ^ 4 = q ^ 2 + 1 := by
  have hR : (q ^ 4 + q ^ 2 + 1 : K) ≠ 0 := by positivity
  unfold schurSign schurRefl schurSignR schurReflR poincareS3R
  have eq0 := Ring.mul_inverse_cancel q h0
  constructor
  · intro h
    have key : (q ^ 4 + q ^ 2 + 1) * (q ^ 4 - q ^ 2 - 1) = 0 := by
      generalize ri q = qi at eq0 h
      linear_combination -q ^ 6 * h + (q^5*qi^5 + 2*q^5*qi^3 + q^5*qi + q^4*qi^4 + 2*q^4*qi^2
        + q^4 + q^3*qi^3 + 2*q^3*qi + q^2*qi^2 + 2*q^2 + q*qi + 1) * eq0
    rcases mul_eq_zero.mp key with h1 | h1
    · exact absurd h1 hR
    · linear_combination h1
  · intro h
    generalize ri q = qi at eq0 ⊢
    linear_combination ((q * qi + 1) * (q ^ 6 * qi ^ 4 + q ^ 4 * qi ^ 2 - q ^ 2 * qi ^ 4
      + q ^ 2 - 2 * qi ^ 4 - qi ^ 2)) * eq0 + (-qi ^ 6 * (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) * h

end Ordered

/-! ### Convention-D Markov normalisation and the ribbon twist -/

section Markov

variable {K : Type*} [CommRing K]

/-- Convention-D Markov parameter `z_D = q³·(q² + 1)⁻¹ = tr(σ)`. -/
noncomputable def zD (q : K) : K := q ^ 3 * ri (q ^ 2 + 1)

/-- `w_D = tr(σ⁻¹) = z_D − (q − q⁻¹)`, from `σ⁻¹ = σ − (q − q⁻¹)`. -/
noncomputable def wD (q : K) : K := zD q - (q - ri q)

theorem wD_eq {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    wD q = ri (q ^ 3 + q) := by
  have h2 : IsUnit (q ^ 3 + q) := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact h0.mul h1
  unfold wD zD
  have eq0 := Ring.mul_inverse_cancel q h0
  have eq1 := Ring.mul_inverse_cancel _ h1
  have eq2 := Ring.mul_inverse_cancel _ h2
  generalize ri q = qi at eq0 ⊢
  generalize ri (q ^ 2 + 1) = a at eq1 ⊢
  generalize ri (q ^ 3 + q) = b at eq2 ⊢
  linear_combination (q^5*qi*a*b + 2*q^3*qi*a*b - q^3*a + q*qi*a*b + q - qi + b) * eq0
    + (q*qi*(q^6*a*b + q^4*a*b - q^3*a + q - qi + b)) * eq1
    + (-q*qi*a*(q^2 + 1)*(q^3*a - q + qi)) * eq2

/-- `z_D · w_D = ([2]_q²)⁻¹`: the loop value of the Markov normalisation is the
quantum dimension `[2]_q = q + q⁻¹`. -/
theorem zD_mul_wD {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    zD q * wD q = ri ((q + ri q) ^ 2) := by
  have h2 : IsUnit (q + ri q) := by
    have : q + ri q = (q ^ 2 + 1) * ri q := by
      linear_combination -q * Ring.mul_inverse_cancel q h0
    rw [this]; exact h1.mul (isUnit_ring_inv h0)
  have h3 : IsUnit (q ^ 3 + q) := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact h0.mul h1
  rw [wD_eq h0 h1]
  unfold zD
  rw [← Ring.inverse_pow]
  have eq0 := Ring.mul_inverse_cancel q h0
  have eq1 := Ring.mul_inverse_cancel _ h1
  have eq2 := Ring.mul_inverse_cancel _ h2
  have eq3 := Ring.mul_inverse_cancel _ h3
  generalize ri q = qi at eq0 eq2 ⊢
  generalize ri (q ^ 2 + 1) = a at eq1 ⊢
  generalize ri (q + qi) = c at eq2 ⊢
  generalize ri (q ^ 3 + q) = b at eq3 ⊢
  linear_combination (q*a*c^2*b*(2*q^2 + q*qi + 1)) * eq0
    + (q^5*a*c^2*b + 2*q^4*qi*a*c^2*b + q^3*qi^2*a*c^2*b - q^3*a*b + c^2) * eq1
    + (-a*(q^2 + 1)*(q*c + qi*c + 1)*(q^3*a*b + q^3*c^2*b + q*c^2*b - c^2)) * eq2
    + (a*c^4*(q + qi)^2*(q^2 + 1)) * eq3

/-- `z_D · w_D⁻¹ = q⁴`: the per-crossing writhe factor is `λ = q⁻²`. -/
theorem zD_div_wD {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    zD q * ri (wD q) = q ^ 4 := by
  have h2 : IsUnit (q ^ 3 + q) := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact h0.mul h1
  rw [wD_eq h0 h1, ring_inv_inv h2]
  unfold zD
  linear_combination q ^ 4 * Ring.mul_inverse_cancel _ h1

/-- **The Markov route gives `[2]_q²`, not `q⁻³`.** For a writhe-0 closure of a
3-strand braid the normaliser is `(z_D w_D)⁻¹ = [2]_q²`, which exceeds `1`
while `q⁻³ < 1` for `q > 1`. -/
theorem markov_normaliser_ne_inv_cube [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    ri (zD q * wD q) ≠ ri (q ^ 3) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have h2 : IsUnit (q + ri q) := by
    have : q + ri q = (q ^ 2 + 1) * ri q := by
      linear_combination -q * Ring.mul_inverse_cancel q h0
    rw [this]; exact h1.mul (isUnit_ring_inv h0)
  rw [zD_mul_wD h0 h1, ring_inv_inv (h2.pow 2)]
  have h3 : 1 < q ^ 3 := one_lt_pow₀ hq (by norm_num)
  have hl : ri (q ^ 3) < 1 := by
    have hmul : q ^ 3 * ri (q ^ 3) = 1 := Ring.mul_inverse_cancel _ (h0.pow 3)
    have hpos : 0 < ri (q ^ 3) := ring_inv_pos (pow_pos hq0 3) (h0.pow 3)
    nlinarith
  have hr : 1 < (q + ri q) ^ 2 := by
    have hi : 0 < ri q := ring_inv_pos hq0 h0
    have : 1 < q + ri q := by linarith
    nlinarith
  intro h
  linarith

/-- The Markov normaliser `[2]_q²` is bar-symmetric. -/
theorem markov_normaliser_bar {q : K} (h0 : IsUnit q) :
    (ri q + ri (ri q)) ^ 2 = (q + ri q) ^ 2 := by
  rw [ring_inv_inv h0, add_comm]

/-- **Ribbon twist.** Reading `z_D = q^{1/2}·θ / [2]_q`, the twist of the
convention-D fundamental satisfies `θ² = (z_D [2]_q)² · q⁻¹ = q³`. -/
theorem twist_sq_eq_q_cube {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    (zD q * (q + ri q)) ^ 2 * ri q = q ^ 3 := by
  unfold zD
  have eq0 := Ring.mul_inverse_cancel q h0
  have eq1 := Ring.mul_inverse_cancel _ h1
  generalize ri q = qi at eq0 ⊢
  generalize ri (q ^ 2 + 1) = a at eq1 ⊢
  linear_combination (-q^3*(q^6*qi^2*a^2 + q^5*qi*a^2 + 2*q^4*qi^2*a^2 - q^2*qi^2 - q*qi - 1)) * eq0
    + (q^6*qi^3*(q^2*a + a + 1)) * eq1

/-- **No symmetric framing gives `θ^{±2}`.** Equal integer framings `f` on the
three components of a `ℤ/3`-symmetric link total `3f`, never `±2`. -/
theorem no_symmetric_framing_total_two (f : ℤ) : 3 * f ≠ 2 ∧ 3 * f ≠ -2 := by
  constructor <;> omega

end Markov

/-! ### The ruled Borromean word: writhe, purity, length -/

section Word

/-- A braid letter: generator index (0-based) and sign (`true` = positive). -/
abbrev Letter := ℕ × Bool

/-- The ruled word `V³ = (σ₀σ₁⁻¹)³` (photon ruling 2026-11-20; `AGENTS.md`). -/
def v3 : List Letter := [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

def writheOf (w : List Letter) : ℤ :=
  (w.map (fun g => if g.2 then (1 : ℤ) else -1)).sum

/-- Swap the entries at positions `i` and `i+1`. -/
def swapAt (l : List ℕ) (i : ℕ) : List ℕ :=
  (l.set i (l.getD (i + 1) 0)).set (i + 1) (l.getD i 0)

/-- The strand permutation of a 3-strand word, as the final order of labels. -/
def braidPerm (w : List Letter) : List ℕ :=
  w.foldl (fun l g => swapAt l g.1) [0, 1, 2]

theorem v3_writhe_zero : writheOf v3 = 0 := by decide

/-- **`V³` is a pure braid**: its closure has three components, one strand each,
so no component crosses itself and every blackboard framing is 0. -/
theorem v3_pure : braidPerm v3 = [0, 1, 2] := by decide

theorem v3_length : v3.length = 6 := rfl

/-- **Word length is not a braid invariant.** `σ₀σ₀⁻¹` is the identity braid,
yet has length 2 against 0 for the empty word, while both have writhe 0. So
`q^{−ℓ/2}` is not a function on braids, and the `q⁻³ = q^{−ℓ(V³)/2}` reading
does not define a normalisation. -/
theorem length_not_invariant :
    ([(0, true), (0, false)] : List Letter).length ≠ ([] : List Letter).length ∧
      writheOf [(0, true), (0, false)] = writheOf [] := by
  decide

end Word

section TensionOrdered

variable {K : Type*} [CommRing K]

/-- **Convention D kills the sign block**: `tr_{z_D}(x₋) = 0`. -/
theorem trXMinus_zD {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    trXMinus q (zD q) = 0 := by
  rw [trXMinus_factor q _ h0]
  unfold zD
  have eq1 := Ring.mul_inverse_cancel _ h1
  linear_combination (q ^ 3 * ri (q ^ 2 + 1) - q) * q ^ 3 * ri (q ^ 4) * eq1

/-- **The relabelled convention D kills the trivial block**:
`tr_{z'}(x₊) = 0` at `z' = z_D(−q⁻¹) = −(q³ + q)⁻¹`. -/
theorem trXPlus_zD_relabel {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 3 + q)) :
    trXPlus q (-ri (q ^ 3 + q)) = 0 := by
  rw [trXPlus_factor q _ h0]
  have eq1 := Ring.mul_inverse_cancel _ h1
  linear_combination (q * ri (q ^ 3 + q) - 1) * eq1

/-- The relabelling `q ↦ −q⁻¹` swaps the two linear Schur elements. -/
theorem schurSign_relabel {q : K} (h0 : IsUnit q) :
    schurSign (-ri q) = schurTriv q := by
  unfold schurSign schurTriv schurSignR schurTrivR poincareS3R
  rw [ring_inv_neg (isUnit_ring_inv h0), ring_inv_inv h0]
  ring

/-- `z_D` relabels to `−(q³ + q)⁻¹`. -/
theorem zD_relabel {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    zD (-ri q) = -ri (q ^ 3 + q) := by
  have h2 : IsUnit (q ^ 3 + q) := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact h0.mul h1
  have h3 : IsUnit ((-ri q) ^ 2 + 1) := by
    have : (-ri q) ^ 2 + 1 = (q ^ 2 + 1) * ri q ^ 2 := by
      linear_combination -(q * ri q + 1) * Ring.mul_inverse_cancel q h0
    rw [this]; exact h1.mul ((isUnit_ring_inv h0).pow 2)
  unfold zD
  have eq0 := Ring.mul_inverse_cancel q h0
  have eq2 := Ring.mul_inverse_cancel _ h2
  have eq3 := Ring.mul_inverse_cancel _ h3
  generalize ri ((-ri q) ^ 2 + 1) = d at eq3 ⊢
  generalize ri (q ^ 3 + q) = b at eq2 ⊢
  generalize ri q = qi at eq0 eq3 ⊢
  linear_combination (-q^5*qi^5*b*d - q^4*qi^4*b*d - q^3*qi^5*b*d - q^3*qi^3*b*d
    + q^2*qi^5*d - q^2*qi^2*b + q*qi^4*d - q*qi*b + qi^3*d - b) * eq0
    + (q^3*qi^3*(qi^3*d + qi^2*b*d + b*d - b)) * eq2
    + (-q^4*qi^3*b^2*(q^2 + 1)) * eq3

end TensionOrdered

section KLCoordinate

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Bar-invariance of `ε q^m σ + v` forces `m = 0` (for `q > 1` a unit). -/
theorem kl_unit_exponent_zero {q : K} (hq : 1 < q) (hqu : IsUnit q) (ε : K) (hε : ε ≠ 0) (m : ℤ)
    (hbar : ε * ((hqu.unit ^ (-m) : Kˣ) : K) = ε * ((hqu.unit ^ m : Kˣ) : K)) : m = 0 := by
  have h := mul_left_cancel₀ hε hbar
  have hm := (unit_zpow_strictMono hq hqu).injective h
  omega

/-- With `u = ε = ±1` the coordinate derivative is `ε⁻¹ · (q³)⁻¹`, so its absolute
value is `(q³)⁻¹`. -/
theorem kl_coordinate_derivative {q : K} (hq : 0 < q) (hqu : IsUnit q) (ε : K)
    (hε : ε = 1 ∨ ε = -1) :
    |ri ε * ri (q ^ 3)| = ri (q ^ 3) := by
  have hpos : 0 < ri (q ^ 3) := ring_inv_pos (pow_pos hq 3) (hqu.pow 3)
  rcases hε with rfl | rfl
  · rw [Ring.inverse_one, one_mul, abs_of_pos hpos]
  · rw [ring_inv_neg isUnit_one, Ring.inverse_one, neg_one_mul, abs_neg, abs_of_pos hpos]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Both Kazhdan–Lusztig elements `C'_s = σ + q⁻¹` and `C_s = σ − q` are
bar-invariant: with `bar σ = σ − (q − q⁻¹)` and `bar q = q⁻¹`, the constant terms
match. -/
theorem kl_elements_bar_invariant {q : K} (hqu : IsUnit q) :
    (-(q - ri q) + ri (ri q) = ri q) ∧ (-(q - ri q) - ri q = -q) := by
  refine ⟨?_, ?_⟩
  · rw [ring_inv_inv hqu]; ring
  · ring

end KLCoordinate

end QOU.MassTheory.ProtonQ3Schur
