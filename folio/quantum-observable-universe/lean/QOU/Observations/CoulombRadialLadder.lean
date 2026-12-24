import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Observations.CoulombRadialLadder — the Coulomb ladder from the radial equation

`BohrModel` and `DiracCoulombLevelReduction` take the Coulomb ladder `b = p (n_r + ν)` as an input
(the scale balance of `prop:rydberg-scale-balance`, or hypothesis H2). Here it is proved from the
radial equation

  `r² u″ = (ν(ν − 1) − 2 b r + p² r²) u`,   `u = r^ν e^{−pr} P(r)`,   `P` a polynomial,

over a commutative ring. Neither `r^ν` nor the exponential is needed as an object: `r d/dr` acts on
`u` as the operator `theta ν p P = X P′ + (ν − pX) P` on the polynomial factor
(`theta_mul` is the Leibniz rule that justifies this), and `r² u″ = (r d/dr)² u − (r d/dr) u`.

* `radialCoulomb_iff`: the radial equation is `X · (X P″ + 2(ν − pX) P′ + 2(b − pν) P) = 0`.
* `ladder_of_radialCoulomb`: a solution of degree `n` forces `2 (p (n + ν) − b) · lead P = 0`; so
  `2b = 2p(n + ν)` when the leading coefficient is not a zero divisor.
* `radialCoulomb_lag`: conversely `lag ν p n`, the Laguerre polynomial `n! L_n^{(2ν−1)}(2pX)`
  written without a division, solves the equation with `b = p (n + ν)`, for every `n`.

A *bound state* here means a solution of this shape, a polynomial times `r^ν e^{−pr}`. That the
square-integrable solutions of the differential equation over `ℝ` are exactly these is classical
analysis and is not used or proved. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombRadialLadder

open Polynomial Finset

variable {R : Type*} [CommRing R]

theorem C_two : (C (2 : R) : R[X]) = 2 := map_ofNat C 2

/-- `r d/dr` on `r^ν e^{−pr} P(r)`, read on the polynomial factor `P`. -/
noncomputable def theta (ν p : R) (P : R[X]) : R[X] :=
  X * derivative P + (C ν - C p * X) * P

/-- The operators compose like `r d/dr` on products: exponents and rates add. -/
theorem theta_mul (ν ν' p p' : R) (P Q : R[X]) :
    theta (ν + ν') (p + p') (P * Q) = theta ν p P * Q + P * theta ν' p' Q := by
  simp only [theta, derivative_mul, C_add]; ring

/-- `X P′` in terms of `theta`. -/
theorem X_mul_derivative (ν p : R) (P : R[X]) :
    X * derivative P = theta ν p P - (C ν - C p * X) * P := by rw [theta]; ring

/-- `r² u″ = (ν(ν − 1) − 2br + p²r²) u` on `u = r^ν e^{−pr} P`. -/
def RadialCoulomb (ν p b : R) (P : R[X]) : Prop :=
  theta ν p (theta ν p P) - theta ν p P
    = (C (ν * (ν - 1)) - 2 * C b * X + C p ^ 2 * X ^ 2) * P

/-- The polynomial form of the radial equation. -/
theorem radialCoulomb_iff (ν p b : R) (P : R[X]) :
    RadialCoulomb ν p b P ↔
      X * (X * derivative (derivative P) + 2 * (C ν - C p * X) * derivative P
        + 2 * (C b - C p * C ν) * P) = 0 := by
  rw [RadialCoulomb, ← sub_eq_zero]
  have : theta ν p (theta ν p P) - theta ν p P
      - (C (ν * (ν - 1)) - 2 * C b * X + C p ^ 2 * X ^ 2) * P
      = X * (X * derivative (derivative P) + 2 * (C ν - C p * X) * derivative P
        + 2 * (C b - C p * C ν) * P) := by
    simp only [theta, derivative_mul, derivative_add, derivative_sub, derivative_X, derivative_C,
      C_mul, C_sub, C_1]
    ring
  rw [this]

/-- The radial equation, coefficient by coefficient:
`(k + 1)(k + 2ν) c_{k+1} = 2 (p (k + ν) − b) c_k`. -/
theorem coeff_recurrence {ν p b : R} {P : R[X]} (h : RadialCoulomb ν p b P) (k : ℕ) :
    ((k : R) + 1) * (k + 2 * ν) * P.coeff (k + 1) = 2 * (p * (k + ν) - b) * P.coeff k := by
  have h0 := (radialCoulomb_iff ν p b P).1 h
  have h1 := congrArg (fun Q => coeff Q (k + 1)) h0
  simp only [coeff_X_mul, coeff_zero] at h1
  have e : X * derivative (derivative P) + 2 * (C ν - C p * X) * derivative P
        + 2 * (C b - C p * C ν) * P
      = X * derivative (derivative P) + C (2 * ν) * derivative P
        - C (2 * p) * (X * derivative P) + C (2 * (b - p * ν)) * P := by
    simp only [C_mul, C_sub, C_two]; ring
  rw [e] at h1
  rcases k with _ | k
  · simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul_zero, coeff_derivative] at h1
    push_cast at h1 ⊢
    linear_combination h1
  · simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul, coeff_derivative] at h1
    push_cast at h1 ⊢
    linear_combination h1

/-- **Quantisation.** A polynomial solution of degree `n` forces `2 (p (n + ν) − b)` to kill the
leading coefficient. -/
theorem ladder_of_radialCoulomb {ν p b : R} {P : R[X]} (h : RadialCoulomb ν p b P) :
    2 * (p * (P.natDegree + ν) - b) * P.leadingCoeff = 0 := by
  have := coeff_recurrence h P.natDegree
  rw [coeff_eq_zero_of_natDegree_lt (Nat.lt_succ_self _), mul_zero] at this
  exact this.symm

/-- Quantisation when the leading coefficient is not a zero divisor. -/
theorem ladder {ν p b : R} {P : R[X]} (h : RadialCoulomb ν p b P)
    (hP : P.leadingCoeff ∈ nonZeroDivisors R) : 2 * b = 2 * (p * (P.natDegree + ν)) := by
  have := (mul_right_mem_nonZeroDivisors_eq_zero_iff hP).1 (ladder_of_radialCoulomb h)
  linear_combination -this

/-- Coefficients of `lag`. -/
def lagCoeff (ν p : R) (n k : ℕ) : R :=
  (-(2 * p)) ^ k * (n.choose k : R) * ∏ j ∈ Ico k n, (2 * ν + j)

/-- `n! L_n^{(2ν−1)}(2pX)`, without a division. -/
noncomputable def lag (ν p : R) (n : ℕ) : R[X] :=
  ∑ k ∈ range (n + 1), monomial k (lagCoeff ν p n k)

theorem lagCoeff_eq_zero (ν p : R) {n k : ℕ} (h : n < k) : lagCoeff ν p n k = 0 := by
  simp [lagCoeff, Nat.choose_eq_zero_of_lt h]

theorem coeff_lag (ν p : R) (n k : ℕ) : (lag ν p n).coeff k = lagCoeff ν p n k := by
  simp only [lag, finset_sum_coeff, coeff_monomial]
  rw [Finset.sum_ite_eq' (range (n + 1)) k]
  split_ifs with h
  · rfl
  · rw [lagCoeff_eq_zero]; simpa [Nat.lt_succ_iff] using h

theorem lagCoeff_succ (ν p : R) (n k : ℕ) :
    ((k : R) + 1) * (k + 2 * ν) * lagCoeff ν p n (k + 1)
      = 2 * (p * (k + ν) - p * (n + ν)) * lagCoeff ν p n k := by
  rcases lt_or_ge k n with hk | hk
  · have hc : ((n.choose (k + 1) : ℕ) : R) * (k + 1) = (n.choose k : R) * ((n : R) - k) := by
      have := congrArg (Nat.cast : ℕ → R) (Nat.choose_succ_right_eq n k)
      push_cast [Nat.cast_sub hk.le] at this
      exact this
    simp only [lagCoeff]
    rw [Finset.prod_eq_prod_Ico_succ_bot hk]
    linear_combination (k + 2 * ν) * (-(2 * p)) ^ (k + 1)
      * (∏ j ∈ Ico (k + 1) n, (2 * ν + (j : R))) * hc
  · rw [lagCoeff_eq_zero ν p (Nat.lt_succ_of_le hk), mul_zero]
    rcases hk.eq_or_lt with rfl | hk
    · ring
    · rw [lagCoeff_eq_zero ν p hk, mul_zero]

/-- The second-order equation of `lag ν p n`. -/
theorem lag_ode (ν p : R) (n : ℕ) :
    X * derivative (derivative (lag ν p n)) + 2 * (C ν - C p * X) * derivative (lag ν p n)
      + 2 * (C (p * (n + ν)) - C p * C ν) * lag ν p n = 0 := by
  have e : X * derivative (derivative (lag ν p n))
        + 2 * (C ν - C p * X) * derivative (lag ν p n)
        + 2 * (C (p * (n + ν)) - C p * C ν) * lag ν p n
      = X * derivative (derivative (lag ν p n)) + C (2 * ν) * derivative (lag ν p n)
        - C (2 * p) * (X * derivative (lag ν p n)) + C (2 * (p * n)) * lag ν p n := by
    simp only [C_mul, C_add, C_two]; ring
  rw [e]
  ext k
  have h := lagCoeff_succ ν p n k
  rcases k with _ | k
  · simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul_zero, coeff_derivative, coeff_lag,
      coeff_zero]
    push_cast at h ⊢
    linear_combination h
  · simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul, coeff_derivative, coeff_lag,
      coeff_zero]
    push_cast at h ⊢
    linear_combination h

/-- **Existence.** `lag ν p n` solves the radial equation on the ladder `b = p (n + ν)`. -/
theorem radialCoulomb_lag (ν p : R) (n : ℕ) : RadialCoulomb ν p (p * (n + ν)) (lag ν p n) :=
  (radialCoulomb_iff ν p _ _).2 (by rw [lag_ode, mul_zero])

/-- The value at the origin: `∏_{j<n} (2ν + j)`. -/
theorem coeff_zero_lag (ν p : R) (n : ℕ) : (lag ν p n).coeff 0 = ∏ j ∈ range n, (2 * ν + j) := by
  rw [coeff_lag, lagCoeff, Finset.range_eq_Ico]; simp

/-- The top coefficient: `(−2p)^n`. -/
theorem coeff_top_lag (ν p : R) (n : ℕ) : (lag ν p n).coeff n = (-(2 * p)) ^ n := by
  rw [coeff_lag, lagCoeff]; simp

/-! ### The levels -/

/-- **The hydrogen levels from the radial equation.** Let the kinetic term be `−τ (d² − ℓ(ℓ+1)/r²)`
and the potential `−κ/r`, so that `E = −τ p²` and `κ = 2τ b`. A bound state with `ν = ℓ + 1` and
polynomial degree `n_r` has `4 τ n² E = −κ²`, `n = n_r + ℓ + 1`, when the leading coefficient is
not a zero divisor. This is `BohrModel.bohr_level_cleared` without the scale balance. -/
theorem hydrogen_level {τ κ E p b : R} (ℓ : ℕ) {P : R[X]}
    (hE : E = -(τ * p ^ 2)) (hκ : κ = 2 * τ * b)
    (h : RadialCoulomb ((ℓ : R) + 1) p b P) (hP : P.leadingCoeff ∈ nonZeroDivisors R) :
    4 * τ * ((P.natDegree + ℓ + 1 : ℕ) : R) ^ 2 * E = -κ ^ 2 := by
  have hl := ladder h hP
  subst hE hκ
  push_cast
  linear_combination (-(τ ^ 2)) * (2 * b + 2 * (p * (P.natDegree + (ℓ + 1)))) * (-hl)

end QOU.Observations.CoulombRadialLadder
