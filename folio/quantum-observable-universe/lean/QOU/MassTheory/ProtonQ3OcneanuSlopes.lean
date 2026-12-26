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

variable {K : Type*} [Field K]

/-- Ocneanu weight of the trivial block. -/
def yTriv (q z : K) : K := (q * z + 1) * (q ^ 3 * z + q * z + 1) / ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))

/-- Ocneanu weight of the sign block. -/
def ySign (q z : K) : K := q ^ 2 * (z - q) * (z * (q ^ 2 + 1) - q ^ 3) / ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))

/-- Ocneanu weight of the reflection block. -/
def yRefl (q z : K) : K := -(q * (z - q) * (q * z + 1)) / (q ^ 4 + q ^ 2 + 1)

theorem ocneanu_decomposition (q z : K) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0)
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    yTriv q z + ySign q z + 2 * yRefl q z = 1 ∧
    yTriv q z * q + ySign q z * (-q⁻¹) + yRefl q z * (q - q⁻¹) = z ∧
    yTriv q z * q ^ 2 + ySign q z * (q⁻¹) ^ 2 + yRefl q z * (-1) = z ^ 2 ∧
    yTriv q z * q ^ 3 + ySign q z * (-(q⁻¹) ^ 3) = z * (1 + (q - q⁻¹) * z) := by
  have ev : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have ea : (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ h1
  have eb : (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ h3
  unfold yTriv ySign yRefl
  simp only [div_eq_mul_inv, mul_inv]
  generalize q⁻¹ = v at ev ⊢
  generalize (q ^ 2 + 1)⁻¹ = a at ea ⊢
  generalize (q ^ 4 + q ^ 2 + 1)⁻¹ = b at eb ⊢
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (-2*b*q^3*z + 2*b*q^2*z^2 - 2*b*q^2 + 2*b*q*z + 1) * ea + (a*q^2 + a) * eb
  · linear_combination (-a*b*q^5*z^2 - a*b*q^4*z - a*b*q^3*z^2 - 2*a*b*q^2*z - a*b*q - b*q^4*z + b*q^3*z^2 - b*q^3 + b*q^2*z + z) * ev + (-b*q^5*v*z + b*q^4*v*z^2 - b*q^4*v + 2*b*q^3*v*z - b*q^2*v*z^2 + b*q^2*v - b*q*v*z + q*v*z) * ea + (a*q^3*v*z + a*q*v*z) * eb
  · linear_combination (-a*b*q^7*v*z^2 - a*b*q^6*v*z - a*b*q^6*z^2 - a*b*q^5*v*z^2 - a*b*q^5*z - 2*a*b*q^4*v*z - a*b*q^4*z^2 - a*b*q^3*v - 2*a*b*q^3*z - a*b*q^2 + b*q^4*v*z - b*q^3*v*z^2 + b*q^3*v + b*q^3*z - b*q^2*v*z - b*q^2*z^2 + b*q^2 - b*q*z + q*v*z^2 + z^2) * ev + (b*q^5*v^2*z - b*q^4*v^2*z^2 + b*q^4*v^2 - b*q^3*v^2*z + q^2*v^2*z^2) * ea + (a*q^4*v^2*z^2 + a*q^2*v^2*z^2) * eb
  · linear_combination (-a*b*q^9*v^2*z^2 - a*b*q^8*v^2*z - a*b*q^8*v*z^2 - a*b*q^7*v^2*z^2 - a*b*q^7*v*z - a*b*q^7*z^2 - 2*a*b*q^6*v^2*z - a*b*q^6*v*z^2 - a*b*q^6*z - a*b*q^5*v^2 - 2*a*b*q^5*v*z - a*b*q^5*z^2 - a*b*q^4*v - 2*a*b*q^4*z - a*b*q^3 + q^3*v^2*z^2 + q^2*v^2*z + q^2*v*z^2 - q*v^2*z^2 + q*v*z + q*z^2 - v*z^2 + z) * ev + (q^4*v^3*z^2 + q^3*v^3*z - q^2*v^3*z^2) * ea + (a*q^6*v^3*z^2 + a*q^5*v^3*z + a*q^3*v^3*z - a*q^2*v^3*z^2) * eb

/-- `[3]_q!` in the form used by these weights. -/
theorem qFact_eq (q : K) (hq : q ≠ 0) :
    qFactThreeBalanced q = (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) / q ^ 3 := by
  unfold qFactThreeBalanced
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^5*q⁻¹^2 - q^4*q⁻¹ - 2*q^3*q⁻¹^2 - q^3 - 2*q^2*q⁻¹ - 2*q*q⁻¹^2 - q
      - q⁻¹) * (mul_inv_cancel₀ hq)

/-- `tr_z(x₋) = c_sign·y₁₃(z)`. -/
theorem trXMinus_eq_schurSign_mul_ySign (q z : K) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0)
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    trXMinus q z = schurSign q * ySign q z := by
  have hD : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    rwa [show q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 by ring]
  rw [trXMinus_factor q z hq, ← fBor_normaliser_eq_schurSign q hq, qFact_eq q hq]
  unfold ySign
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q⁻¹^4*(q - z)*(q*q⁻¹ + 1)*(q^3 - q^2*z - z)*(q^10*q⁻¹^4*(q ^ 2
      + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ + 2*q^8*q⁻¹^4*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + q^8*q⁻¹^2*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ + 2*q^6*q⁻¹^4*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2
      + 1)⁻¹ + 2*q^6*q⁻¹^2*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ + q^4*q⁻¹^4*(q ^ 2 + 1)⁻¹*(q ^ 4
      + q ^ 2 + 1)⁻¹ - q^4*q⁻¹^4 + 2*q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹
      + q^2*q⁻¹^2*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹ - q^2*q⁻¹^2 - 1)) * (mul_inv_cancel₀ hq)
      + (-q^6*q⁻¹^10*(q - z)*(q^3 - q^2*z - z)) * (mul_inv_cancel₀ h1) + (-q^6*q⁻¹^10*(q ^ 2
      + 1)⁻¹*(q - z)*(q^2 + 1)*(q^3 - q^2*z - z)) * (mul_inv_cancel₀ hD)

/-- `c_triv = q⁶·c_sign`: on the sign character, `bar(x₋)` is `q⁶·x₋`. -/
theorem schurTriv_eq_q6_mul_schurSign (q : K) (hq : q ≠ 0) :
    schurTriv q = q ^ 6 * schurSign q := by
  rw [schurTriv_eq q hq, ← fBor_normaliser_eq_schurSign q hq]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^3*(qFactThreeBalanced q)*(q^2*q⁻¹^2 + q*q⁻¹ + 1)) * (mul_inv_cancel₀ hq)

/-- The bar-invariant generator `q³x₋` squares with constant `q³·c_sign = [3]_q!`,
which is bar-symmetric (`k = 0`). -/
theorem q3_mul_schurSign (q : K) (hq : q ≠ 0) :
    q ^ 3 * schurSign q = qFactThreeBalanced q := by
  rw [← fBor_normaliser_eq_schurSign q hq]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination ((qFactThreeBalanced q)*(q^2*q⁻¹^2 + q*q⁻¹ + 1)) * (mul_inv_cancel₀ hq)

end Weights

section Slopes

variable {K : Type*} [Field K]

/-- Polynomial in `z` representing the sign Ocneanu weight `ySign q z` over any field `K`. -/
noncomputable def ySignPoly (q : K) : Polynomial K :=
  Polynomial.C (q ^ 2 / ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))) *
    ((Polynomial.X - Polynomial.C q) *
      (Polynomial.X * Polynomial.C (q ^ 2 + 1) - Polynomial.C (q ^ 3)))

theorem ySignPoly_eval (q z : K) : (ySignPoly q).eval z = ySign q z := by
  unfold ySignPoly ySign
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
  ring

/-- The sign weight has formal polynomial slope `−1/[3]_q!` at `z_D` over every field `K`. -/
theorem ySign_slope_zD {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) (_h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    (Polynomial.derivative (ySignPoly q)).eval (q ^ 3 / (q ^ 2 + 1)) =
      -(qFactThreeBalanced q)⁻¹ := by
  rw [qFact_eq q hq]
  unfold ySignPoly
  simp only [Polynomial.derivative_mul, Polynomial.derivative_sub, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_sub,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_zero,
    zero_mul, mul_zero, zero_add, sub_zero, one_mul]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (2*q^5*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹) * (mul_inv_cancel₀ h1)

/-- Polynomial in `z` representing the trivial Ocneanu weight `yTriv q z` over any field `K`. -/
noncomputable def yTrivPoly (q : K) : Polynomial K :=
  Polynomial.C (((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1))⁻¹) *
    ((Polynomial.C q * Polynomial.X + 1) *
      (Polynomial.C (q ^ 3) * Polynomial.X + Polynomial.C q * Polynomial.X + 1))

theorem yTrivPoly_eval (q z : K) : (yTrivPoly q).eval z = yTriv q z := by
  unfold yTrivPoly yTriv
  simp only [Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_C,
    Polynomial.eval_one]
  ring

/-- The trivial weight has formal polynomial slope `+1/[3]_q!` at its zero `−1/(q³ + q)`
over every field `K`. -/
theorem yTriv_slope_zero {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) (_h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    (Polynomial.derivative (yTrivPoly q)).eval (-1 / (q ^ 3 + q)) =
      (qFactThreeBalanced q)⁻¹ := by
  have h4 : q ^ 3 + q ≠ 0 := by
    have e : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [e]; exact mul_ne_zero hq h1
  rw [qFact_eq q hq]
  unfold yTrivPoly
  simp only [Polynomial.derivative_mul, Polynomial.derivative_add, Polynomial.derivative_X,
    Polynomial.derivative_C, Polynomial.derivative_one, Polynomial.eval_add, Polynomial.eval_mul,
    Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_one,
    zero_mul, zero_add, add_zero, mul_one]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (2*q*(q ^ 2 + 1)⁻¹*(q ^ 4 + q ^ 2 + 1)⁻¹*(q^3*(q ^ 3 + q)⁻¹ + q*(q ^ 3
      + q)⁻¹ - 1)) * (mul_inv_cancel₀ h1) + (2*q*(q ^ 2 + 1)⁻¹^2*(q ^ 4 + q ^ 2 + 1)⁻¹*(q^2
      + 1)*(q^3*(q ^ 3 + q)⁻¹ + q*(q ^ 3 + q)⁻¹ - 1)) * (mul_inv_cancel₀ _h3) + (-2*q*(q ^ 2
      + 1)⁻¹^2*(q ^ 4 + q ^ 2 + 1)⁻¹^2*(q^2 + 1)*(q^2 - q + 1)*(q^2 + q + 1)) * (mul_inv_cancel₀ h4)

/-- Polynomial in `z` representing the reflection Ocneanu weight `yRefl q z` over any field `K`. -/
noncomputable def yReflPoly (q : K) : Polynomial K :=
  Polynomial.C (-q / (q ^ 4 + q ^ 2 + 1)) *
    ((Polynomial.X - Polynomial.C q) * (Polynomial.C q * Polynomial.X + 1))

theorem yReflPoly_eval (q z : K) : (yReflPoly q).eval z = yRefl q z := by
  unfold yReflPoly yRefl
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_add, Polynomial.eval_X,
    Polynomial.eval_C, Polynomial.eval_one]
  ring

/-- The reflection weight has formal polynomial slope `−q(q²+1)/(q⁴+q²+1)` at `z = q`
over every field `K`. -/
theorem yRefl_slope_q (q : K) :
    (Polynomial.derivative (yReflPoly q)).eval q =
      -(q * (q ^ 2 + 1)) / (q ^ 4 + q ^ 2 + 1) := by
  unfold yReflPoly
  simp only [Polynomial.derivative_mul, Polynomial.derivative_sub, Polynomial.derivative_add,
    Polynomial.derivative_X, Polynomial.derivative_C, Polynomial.derivative_one,
    Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
    Polynomial.eval_C, Polynomial.eval_one, Polynomial.eval_zero]
  ring

/-- Times `[3]_q!`, the reflection slope is `−[2]_q²`, not `±1`. -/
theorem yRefl_slope_times_fact {q : K} (hq : q ≠ 0) (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    (-(q * (q ^ 2 + 1)) / (q ^ 4 + q ^ 2 + 1)) * qFactThreeBalanced q = -(q + q⁻¹) ^ 2 := by
  have hD : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    rwa [show q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 by ring]
  rw [qFact_eq q hq]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (2*q^7*q⁻¹^3*(q ^ 4 + q ^ 2 + 1)⁻¹ + q^6*q⁻¹^4*(q ^ 4 + q ^ 2 + 1)⁻¹
      + 3*q^5*q⁻¹^3*(q ^ 4 + q ^ 2 + 1)⁻¹ + q^4*q⁻¹^4*(q ^ 4 + q ^ 2 + 1)⁻¹ - q^4*q⁻¹^2
      + 3*q^3*q⁻¹^3*(q ^ 4 + q ^ 2 + 1)⁻¹ - 2*q^3*q⁻¹^3 - q^3*q⁻¹ + q^2*q⁻¹^4*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q^2*q⁻¹^4 - 2*q^2*q⁻¹^2 - q^2 + q*q⁻¹^3*(q ^ 4 + q ^ 2
      + 1)⁻¹ - q*q⁻¹^3 - 2*q*q⁻¹ - q⁻¹^2) * (mul_inv_cancel₀ hq) + (-q^3*q⁻¹^3*(q
      + q⁻¹)^2) * (mul_inv_cancel₀ hD)

/-- Polynomial in `z` representing `tr_z(q³ x₋)` for the bar-invariant generator `q³ x₋`. -/
noncomputable def klSignPoly (q : K) : Polynomial K :=
  Polynomial.C (q ^ 3) * trXMinusPoly q

theorem klSignPoly_eval {q : K} (h0 : q ≠ 0) (z : K) :
    (klSignPoly q).eval z = q ^ 3 * trXMinus q z := by
  unfold klSignPoly
  rw [Polynomial.eval_mul, Polynomial.eval_C, trXMinusPoly_eval h0 z]

/-- For the bar-invariant generator `q³x₋`, the formal polynomial derivative at `z_D` is `−1`
over every field `K`. -/
theorem klSign_slope_zD {q : K} (h0 : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (Polynomial.derivative (klSignPoly q)).eval (q ^ 3 / (q ^ 2 + 1)) = -1 := by
  unfold klSignPoly
  rw [Polynomial.derivative_C_mul, Polynomial.eval_mul, Polynomial.eval_C, trXMinus_slope_zD h0 h1]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^2*q⁻¹^2 - q*q⁻¹ - 1) * (mul_inv_cancel₀ h0)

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
