import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# `H₂(q)` is étale exactly when `[2]_q` is a unit (bean qou-1ngt, rank two)

Bean qou-1ngt asks for `HH₁(H_n(q)) = 0` at generic `q`. The general case is cited: `H_n(q)` is
semisimple when the `q`-factorials are units (Wenzl 1988, Dipper–James), and `HH₁` of a separable
algebra vanishes (Hochschild homology is Morita-invariant, `HH₁` of a product of matrix algebras over
the base is zero; Loday, *Cyclic Homology*, §1.2). Mathlib has no Hochschild complex, so this file
proves the rank-two case in the form that needs none.

`H₂(q) = R[T]/(f)` with `f = (T − q)(T + q⁻¹) = T² − h T − 1`, `h = q − q⁻¹`. It is commutative and
monogenic, so `HH₁(H₂) = Ω_{H₂/R} = H₂/(f′(T))` (Loday, Prop. 1.1.10 with Kähler differentials of a
monogenic algebra). The derivative is `f′(T) = 2T − h`, and in `H₂`

  `(2T − h)² = h² + 4 = [2]_q²`.

So `f′(T)` is a unit exactly when `[2]_q = q + q⁻¹` is (`fderiv_sq`, `fderiv_isUnit_iff`), and then
`HH₁(H₂) = 0`. At `[2]_q = 0` (`q² = −1`, a root of unity) `f′` is nilpotent and `HH₁` is not zero.
Ring-first: `q`, `q⁻¹` enter only through `q p = 1`. No measured value enters.
-/

namespace QOU.PreTranscription.T2HeckeTwoSeparable

variable {A : Type*} [CommRing A]

/-- In any commutative ring where `T² = h T + 1`, `(2T − h)² = h² + 4`. -/
theorem fderiv_sq (T h : A) (hT : T ^ 2 = h * T + 1) : (2 * T - h) ^ 2 = h ^ 2 + 4 := by
  linear_combination 4 * hT

/-- With `h = q − p`, `q p = 1`: `h² + 4 = (q + p)²`, the square of `[2]_q`. -/
theorem h_sq_add_four (q p : A) (hqp : q * p = 1) : (q - p) ^ 2 + 4 = (q + p) ^ 2 := by
  linear_combination (-4 : A) * hqp

/-- **`f′(T)` is a unit in `H₂(q)` iff `[2]_q` is.** -/
theorem fderiv_isUnit_iff (T q p : A) (hqp : q * p = 1) (hT : T ^ 2 = (q - p) * T + 1) :
    IsUnit (2 * T - (q - p)) ↔ IsUnit (q + p) := by
  have e : (2 * T - (q - p)) ^ 2 = (q + p) ^ 2 := by
    rw [fderiv_sq T (q - p) hT, h_sq_add_four q p hqp]
  constructor
  · intro hu
    have : IsUnit ((q + p) ^ 2) := e ▸ hu.pow 2
    exact isUnit_pow_iff (by norm_num) |>.mp this
  · intro hu
    have : IsUnit ((2 * T - (q - p)) ^ 2) := e ▸ hu.pow 2
    exact isUnit_pow_iff (by norm_num) |>.mp this

end QOU.PreTranscription.T2HeckeTwoSeparable
