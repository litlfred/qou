import QOU.MassTheory.ProtonQ3SchurElement
import MathlibExt.KLCoordinateLaurent

set_option autoImplicit false

/-!
# Ocneanu weights of `H₃(q)` and what the derivative reading of `/q³` really uses

`tr_z` is the Markov trace on `H₃(q)` with `tr_z(σ_i) = z`. It decomposes as
`tr_z = y₃(z)·χ_triv + y₁₃(z)·χ_sign + y₂₁(z)·χ_refl`. On the classes of
`1, σ₁, σ₁σ₂, σ₁σ₂σ₁` the characters take the values

* `χ_triv`: `1, q, q², q³`;
* `χ_sign`: `1, −q⁻¹, q⁻², −q⁻³`;
* `χ_refl`: `2, q − q⁻¹, −1, 0` (from `τ = Σ χ/c_χ`);

and the trace takes `1, z, z², z(1 + (q − q⁻¹)z)`. `ocneanu_decomposition`
checks the three weights below against all four equations.
-/

namespace QOU.MassTheory.ProtonQ3Slopes

open QOU.MassTheory.ProtonQ3Schur QOU.MassTheory.PoincareCentering

section Weights

variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

/-- Ocneanu weight of the trivial block. -/
noncomputable def yTriv (q z : K) : K :=
  (q * z + 1) * (q ^ 3 * z + q * z + 1) * ri ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))

/-- Ocneanu weight of the sign block. -/
noncomputable def ySign (q z : K) : K :=
  q ^ 2 * (z - q) * (z * (q ^ 2 + 1) - q ^ 3) * ri ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))

/-- Ocneanu weight of the reflection block. -/
noncomputable def yRefl (q z : K) : K :=
  -(q * (z - q) * (q * z + 1)) * ri (q ^ 4 + q ^ 2 + 1)

theorem ocneanu_decomposition (q z : K) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    yTriv q z + ySign q z + 2 * yRefl q z = 1 ∧
    yTriv q z * q + ySign q z * (-ri q) + yRefl q z * (q - ri q) = z ∧
    yTriv q z * q ^ 2 + ySign q z * (ri q) ^ 2 + yRefl q z * (-1) = z ^ 2 ∧
    yTriv q z * q ^ 3 + ySign q z * (-(ri q) ^ 3) = z * (1 + (q - ri q) * z) := by
  have ev : q * ri q = 1 := Ring.mul_inverse_cancel q hq
  have ea : (q ^ 2 + 1) * ri (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  have eb : (q ^ 4 + q ^ 2 + 1) * ri (q ^ 4 + q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h3
  unfold yTriv ySign yRefl
  rw [Ring.mul_inverse_rev]
  generalize ri q = v at ev ⊢
  generalize ri (q ^ 2 + 1) = a at ea ⊢
  generalize ri (q ^ 4 + q ^ 2 + 1) = b at eb ⊢
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (-2*b*q^3*z + 2*b*q^2*z^2 - 2*b*q^2 + 2*b*q*z + 1) * ea + (a*q^2 + a) * eb
  · linear_combination (-a*b*q^5*z^2 - a*b*q^4*z - a*b*q^3*z^2 - 2*a*b*q^2*z - a*b*q - b*q^4*z + b*q^3*z^2 - b*q^3 + b*q^2*z + z) * ev + (-b*q^5*v*z + b*q^4*v*z^2 - b*q^4*v + 2*b*q^3*v*z - b*q^2*v*z^2 + b*q^2*v - b*q*v*z + q*v*z) * ea + (a*q^3*v*z + a*q*v*z) * eb
  · linear_combination (-a*b*q^7*v*z^2 - a*b*q^6*v*z - a*b*q^6*z^2 - a*b*q^5*v*z^2 - a*b*q^5*z - 2*a*b*q^4*v*z - a*b*q^4*z^2 - a*b*q^3*v - 2*a*b*q^3*z - a*b*q^2 + b*q^4*v*z - b*q^3*v*z^2 + b*q^3*v + b*q^3*z - b*q^2*v*z - b*q^2*z^2 + b*q^2 - b*q*z + q*v*z^2 + z^2) * ev + (b*q^5*v^2*z - b*q^4*v^2*z^2 + b*q^4*v^2 - b*q^3*v^2*z + q^2*v^2*z^2) * ea + (a*q^4*v^2*z^2 + a*q^2*v^2*z^2) * eb
  · linear_combination (-a*b*q^9*v^2*z^2 - a*b*q^8*v^2*z - a*b*q^8*v*z^2 - a*b*q^7*v^2*z^2 - a*b*q^7*v*z - a*b*q^7*z^2 - 2*a*b*q^6*v^2*z - a*b*q^6*v*z^2 - a*b*q^6*z - a*b*q^5*v^2 - 2*a*b*q^5*v*z - a*b*q^5*z^2 - a*b*q^4*v - 2*a*b*q^4*z - a*b*q^3 + q^3*v^2*z^2 + q^2*v^2*z + q^2*v*z^2 - q*v^2*z^2 + q*v*z + q*z^2 - v*z^2 + z) * ev + (q^4*v^3*z^2 + q^3*v^3*z - q^2*v^3*z^2) * ea + (a*q^6*v^3*z^2 + a*q^5*v^3*z + a*q^3*v^3*z - a*q^2*v^3*z^2) * eb

/-- `[3]_q!` in the form used by these weights. -/
theorem qFact_eq (q : K) (hq : IsUnit q) :
    qFactThreeBalancedR q = (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * ri (q ^ 3) := by
  unfold qFactThreeBalancedR
  rw [← Ring.inverse_pow]
  have e := Ring.mul_inverse_cancel q hq
  generalize ri q = v at e ⊢
  linear_combination (-q^5*v^2 - q^4*v - 2*q^3*v^2 - q^3 - 2*q^2*v - 2*q*v^2 - q - v) * e

/-- `tr_z(x₋) = c_sign·y₁₃(z)`. -/
theorem trXMinus_eq_schurSign_mul_ySign (q z : K) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    trXMinusR q z = schurSignR q * ySign q z := by
  rw [trXMinus_factorR q z hq, ← fBor_normaliser_eq_schurSignR hq, qFact_eq q hq]
  unfold ySign
  rw [Ring.mul_inverse_rev, ← Ring.inverse_pow, ← Ring.inverse_pow]
  have ev := Ring.mul_inverse_cancel q hq
  have ea := Ring.mul_inverse_cancel _ h1
  have eb := Ring.mul_inverse_cancel _ h3
  generalize ri q = v at ev ⊢
  generalize ri (q ^ 2 + 1) = a at ea ⊢
  generalize ri (q ^ 4 + q ^ 2 + 1) = b at eb ⊢
  linear_combination (v^4*(q - z)*(q*v + 1)*(q^3 - q^2*z - z)*(q^10*v^4*a*b + 2*q^8*v^4*a*b +
      q^8*v^2*a*b + 2*q^6*v^4*a*b + 2*q^6*v^2*a*b + q^4*v^4*a*b - q^4*v^4 + 2*q^4*v^2*a*b +
      q^2*v^2*a*b - q^2*v^2 - 1)) * ev +
    (-q^6*v^10*(q - z)*(q^3 - q^2*z - z)) * ea +
    (-q^6*v^10*a*(q - z)*(q^2 + 1)*(q^3 - q^2*z - z)) * eb

/-- `c_triv = q⁶·c_sign`: on the sign character, `bar(x₋)` is `q⁶·x₋`. -/
theorem schurTriv_eq_q6_mul_schurSign (q : K) (hq : IsUnit q) :
    schurTrivR q = q ^ 6 * schurSignR q := by
  rw [schurTriv_eqR hq, ← fBor_normaliser_eq_schurSignR hq, ← Ring.inverse_pow]
  linear_combination (-q^3 * qFactThreeBalancedR q * (q^2 * ri q ^ 2 + q * ri q + 1)) *
    Ring.mul_inverse_cancel q hq

/-- The bar-invariant generator `q³x₋` squares with constant `q³·c_sign = [3]_q!`,
which is bar-symmetric (`k = 0`). -/
theorem q3_mul_schurSign (q : K) (hq : IsUnit q) :
    q ^ 3 * schurSignR q = qFactThreeBalancedR q := by
  rw [← fBor_normaliser_eq_schurSignR hq, ← Ring.inverse_pow]
  linear_combination (qFactThreeBalancedR q * (q^2 * ri q ^ 2 + q * ri q + 1)) *
    Ring.mul_inverse_cancel q hq

end Weights

section Slopes

variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

/-- Polynomial in `z` representing the sign Ocneanu weight `ySign q z` over any commutative ring `K`. -/
noncomputable def ySignPoly (q : K) : Polynomial K :=
  Polynomial.C (q ^ 2 * ri ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))) *
    ((Polynomial.X - Polynomial.C q) *
      (Polynomial.X * Polynomial.C (q ^ 2 + 1) - Polynomial.C (q ^ 3)))

theorem ySignPoly_eval (q z : K) : (ySignPoly q).eval z = ySign q z := by
  unfold ySignPoly ySign
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
  ring

/-- The sign weight has formal polynomial slope `−1/[3]_q!` at `z_D` over every commutative ring `K`. -/
theorem ySign_slope_zD {q : K} (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1))
    (_h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    (Polynomial.derivative (ySignPoly q)).eval (q ^ 3 * ri (q ^ 2 + 1)) =
      -ri (qFactThreeBalancedR q) := by
  rw [qFact_eq q hq]
  unfold ySignPoly
  simp only [Polynomial.derivative_mul, Polynomial.derivative_sub, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_sub,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_zero,
    zero_mul, mul_zero, zero_add, sub_zero, one_mul]
  have hri3 : ri (ri (q ^ 3)) = q ^ 3 :=
    Ring.inverse_unit ⟨ri (q ^ 3), q ^ 3, Ring.inverse_mul_cancel _ (hq.pow 3),
      Ring.mul_inverse_cancel _ (hq.pow 3)⟩
  simp only [Ring.mul_inverse_rev, hri3]
  have e1 := Ring.mul_inverse_cancel _ h1
  linear_combination (2 * q ^ 5 * ri (q ^ 2 + 1) * ri (q ^ 4 + q ^ 2 + 1)) * e1

/-- Polynomial in `z` representing the trivial Ocneanu weight `yTriv q z` over any commutative ring `K`. -/
noncomputable def yTrivPoly (q : K) : Polynomial K :=
  Polynomial.C (ri ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))) *
    ((Polynomial.C q * Polynomial.X + 1) *
      (Polynomial.C (q ^ 3) * Polynomial.X + Polynomial.C q * Polynomial.X + 1))

theorem yTrivPoly_eval (q z : K) : (yTrivPoly q).eval z = yTriv q z := by
  unfold yTrivPoly yTriv
  simp only [Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_C,
    Polynomial.eval_one]
  ring

/-- The trivial weight has formal polynomial slope `+1/[3]_q!` at its zero `−1/(q³ + q)`
over every commutative ring `K`. -/
theorem yTriv_slope_zero {q : K} (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    (Polynomial.derivative (yTrivPoly q)).eval (-ri (q ^ 3 + q)) =
      ri (qFactThreeBalancedR q) := by
  have h4 : IsUnit (q ^ 3 + q) := by
    have e : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [e]; exact hq.mul h1
  rw [qFact_eq q hq]
  unfold yTrivPoly
  simp only [Polynomial.derivative_mul, Polynomial.derivative_add, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.derivative_one, Polynomial.eval_add, Polynomial.eval_mul,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_one,
    zero_mul, zero_add, add_zero, mul_one]
  have hri3 : ri (ri (q ^ 3)) = q ^ 3 :=
    Ring.inverse_unit ⟨ri (q ^ 3), q ^ 3, Ring.inverse_mul_cancel _ (hq.pow 3),
      Ring.mul_inverse_cancel _ (hq.pow 3)⟩
  simp only [Ring.mul_inverse_rev, hri3]
  have e1 := Ring.mul_inverse_cancel _ h1
  have e3 := Ring.mul_inverse_cancel _ h3
  have e4 := Ring.mul_inverse_cancel _ h4
  generalize ri (q ^ 2 + 1) = a at e1 ⊢
  generalize ri (q ^ 4 + q ^ 2 + 1) = b at e3 ⊢
  generalize ri (q ^ 3 + q) = c at e4 ⊢
  linear_combination (2 * q * a * b * (q ^ 3 * c + q * c - 1)) * e1 +
    (2 * q * a ^ 2 * b * (q ^ 2 + 1) * (q ^ 3 * c + q * c - 1)) * e3 +
    (-2 * q * a ^ 2 * b ^ 2 * (q ^ 2 + 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) * e4

/-- Polynomial in `z` representing the reflection Ocneanu weight `yRefl q z` over any commutative ring `K`. -/
noncomputable def yReflPoly (q : K) : Polynomial K :=
  Polynomial.C (-q * ri (q ^ 4 + q ^ 2 + 1)) *
    ((Polynomial.X - Polynomial.C q) * (Polynomial.C q * Polynomial.X + 1))

theorem yReflPoly_eval (q z : K) : (yReflPoly q).eval z = yRefl q z := by
  unfold yReflPoly yRefl
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add, Polynomial.eval_X,
    Polynomial.eval_C, Polynomial.eval_one]
  ring

/-- The reflection weight has formal polynomial slope `−q(q²+1)/(q⁴+q²+1)` at `z = q`
over every commutative ring `K`. -/
theorem yRefl_slope_q (q : K) :
    (Polynomial.derivative (yReflPoly q)).eval q =
      -(q * (q ^ 2 + 1)) * ri (q ^ 4 + q ^ 2 + 1) := by
  unfold yReflPoly
  simp only [Polynomial.derivative_mul, Polynomial.derivative_sub, Polynomial.derivative_add,
    Polynomial.derivative_X, Polynomial.derivative_C, Polynomial.derivative_one,
    Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
    Polynomial.eval_C, Polynomial.eval_one, Polynomial.eval_zero]
  ring

/-- Times `[3]_q!`, the reflection slope is `−[2]_q²`, not `±1`. -/
theorem yRefl_slope_times_fact {q : K} (hq : IsUnit q) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    (-(q * (q ^ 2 + 1)) * ri (q ^ 4 + q ^ 2 + 1)) * qFactThreeBalancedR q = -(q + ri q) ^ 2 := by
  rw [qFact_eq q hq, ← Ring.inverse_pow]
  have e0 := Ring.mul_inverse_cancel q hq
  have e3 := Ring.mul_inverse_cancel _ h3
  generalize ri q = v at e0 ⊢
  generalize ri (q ^ 4 + q ^ 2 + 1) = b at e3 ⊢
  linear_combination (2*q^7*v^3*b + q^6*v^4*b + 3*q^5*v^3*b + q^4*v^4*b - q^4*v^2 +
      3*q^3*v^3*b - 2*q^3*v^3 - q^3*v + q^2*v^4*b - q^2*v^4 - 2*q^2*v^2 - q^2 +
      q*v^3*b - q*v^3 - 2*q*v - v^2) * e0 +
    (-q^3*v^3*(q + v)^2) * e3

/-- Polynomial in `z` representing `tr_z(q³ x₋)` for the bar-invariant generator `q³ x₋`. -/
noncomputable def klSignPoly (q : K) : Polynomial K :=
  Polynomial.C (q ^ 3) * trXMinusPolyR q

theorem klSignPoly_eval {q : K} (h0 : IsUnit q) (z : K) :
    (klSignPoly q).eval z = q ^ 3 * trXMinusR q z := by
  unfold klSignPoly
  rw [Polynomial.eval_mul, Polynomial.eval_C, trXMinusPoly_evalR h0 z]

/-- For the bar-invariant generator `q³x₋`, the formal polynomial derivative at `z_D` is `−1`
over every commutative ring `K`. -/
theorem klSign_slope_zD {q : K} (h0 : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    (Polynomial.derivative (klSignPoly q)).eval (q ^ 3 * ri (q ^ 2 + 1)) = -1 := by
  unfold klSignPoly
  rw [Polynomial.derivative_C_mul, Polynomial.eval_mul, Polynomial.eval_C, trXMinus_slope_zDR h0 h1,
    ← Ring.inverse_pow]
  linear_combination (-q ^ 2 * ri q ^ 2 - q * ri q - 1) * Ring.mul_inverse_cancel q h0

end Slopes

section BarSignLine

open LaurentPolynomial LaurentUnits

/-- On the sign line, `bar(f·x₋) = bar(f)·q⁶·x₋`. A unit multiple `ε q^m x₋`
is bar-invariant iff `m = 3`. -/
theorem sign_line_bar_fixed_iff {ε : ℤ} (hε : IsUnit ε) (m : ℤ) :
    invert (LaurentPolynomial.C ε * T m) * T 6 = LaurentPolynomial.C ε * T m ↔ m = 3 := by
  rw [map_mul, invert_C, invert_T, mul_assoc, ← T_add]
  constructor
  · intro h
    have h0 : ε ≠ 0 := hε.ne_zero
    have := congrArg LaurentPolynomial.degree h
    rw [degree_C_mul_T _ _ h0, degree_C_mul_T _ _ h0] at this
    have := WithBot.coe_injective this
    omega
  · rintro rfl; norm_num

end BarSignLine

end QOU.MassTheory.ProtonQ3Slopes
