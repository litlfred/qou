import QOU.Observations.CoulombRadialIntegral
import Mathlib.Algebra.Polynomial.Inductions

/-!
# QOU.Observations.CoulombContact — the density at the origin and the dipole relation

S states (`ν = 1`, `u = r e^{−pr} P`) on the Coulomb ladder of `CoulombRadialLadder`. A functional
`J` that behaves like `Q ↦ ∫₀^∞ e^{−cr} Q(r) dr` keeps the boundary term at the origin
(`IsBoundaryIntegral`): `J (Q′ − cQ) = −Q(0)`.

* `IsBoundaryIntegral.isRadialIntegral`: it is a radial integral of weight `0`, so every relation
  of `CoulombRadialIntegral` applies;
* `contact`: `P(0)² = 2b ⟨1/r²⟩` for every S-wave solution (the cusp identity);
* `contact_value`: `P(0)² = 4p³ ⟨1⟩` on the state `lag 1 p n`;
* `norm_value`: hence `4p³ ⟨1⟩ = ((n + 1)!)²`, the normalisation;
* `dipole_defect`, `dipole_sum`: the gradient of an S state is `V = X(P′ − pP)` in the P wave. It
  satisfies the P-wave equation up to the source `−2b X P`, and its average of
  `−d² + 2/r² − 2b/r + p²` is `b P(0)²`.

`dipole_sum` is the closed form `⟨∇ψ, (H − E) ∇ψ⟩` of the dipole sum rule. That this equals the sum
`Σ_k |⟨k|∇|ψ⟩|² (E_k − E)` is completeness of the eigenstates (bound and continuum), a statement of
spectral theory that is not proved here. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombRadialLadder

open Polynomial Finset

variable {R : Type*} [CommRing R]

/-- A functional that behaves like `Q ↦ ∫₀^∞ e^{−cr} Q(r) dr`, boundary term included. -/
structure IsBoundaryIntegral (c : R) (J : R[X] →+ R) : Prop where
  map_C_mul : ∀ (s : R) (Q : R[X]), J (C s * Q) = s * J Q
  rule : ∀ Q : R[X], J (derivative Q - C c * Q) = -Q.coeff 0

/-- Applied to `X Q` the boundary term vanishes. -/
theorem IsBoundaryIntegral.isRadialIntegral {c : R} {J : R[X] →+ R}
    (hJ : IsBoundaryIntegral c J) : IsRadialIntegral 0 c J := by
  refine ⟨hJ.map_C_mul, fun Q => ?_⟩
  have h := hJ.rule (X * Q)
  rw [coeff_X_mul_zero, neg_zero] at h
  have e : X * derivative Q + (C (0 + 1) - C c * X) * Q = derivative (X * Q) - C c * (X * Q) := by
    simp only [derivative_mul, derivative_X, zero_add, C_1]; ring
  rw [e, h]

/-- A radial integral of weight `0` with `c · J 1 = 1` keeps the boundary term. -/
theorem IsRadialIntegral.isBoundaryIntegral {c : R} {J : R[X] →+ R} (hJ : IsRadialIntegral 0 c J)
    (h1 : c * J 1 = 1) : IsBoundaryIntegral c J := by
  refine ⟨hJ.map_C_mul, fun Q => ?_⟩
  have hQ : Q = X * divX Q + C (Q.coeff 0) := (X_mul_divX_add Q).symm
  have e : derivative Q - C c * Q
      = (X * derivative (divX Q) + (C (0 + 1) - C c * X) * divX Q) - C (Q.coeff 0 * c) * 1 := by
    conv_lhs => rw [hQ]
    simp only [derivative_add, derivative_mul, derivative_X, derivative_C, zero_add, C_1, C_mul]
    ring
  rw [e, map_sub, hJ.rule, hJ.map_C_mul]
  linear_combination -(Q.coeff 0) * h1

theorem X_mul_cancel {P Q : R[X]} (h : X * P = X * Q) : P = Q := by
  ext k; have := congrArg (coeff · (k + 1)) h; simpa only [coeff_X_mul] using this

/-- **The cusp identity**: `P(0)² = 2b ⟨1/r²⟩` for every S-wave solution. -/
theorem contact {p b : R} {P : R[X]} (h : RadialCoulomb 1 p b P) {J : R[X] →+ R}
    (hJ : IsBoundaryIntegral (2 * p) J) : P.coeff 0 ^ 2 = 2 * b * J (P ^ 2) := by
  have key := hJ.rule (theta 1 p P ^ 2 - (C p ^ 2 * X ^ 2 - 2 * C b * X) * P ^ 2)
  have e : derivative (theta 1 p P ^ 2 - (C p ^ 2 * X ^ 2 - 2 * C b * X) * P ^ 2)
      - C (2 * p) * (theta 1 p P ^ 2 - (C p ^ 2 * X ^ 2 - 2 * C b * X) * P ^ 2)
      = C (-(2 * b)) * P ^ 2 := by
    apply X_mul_cancel
    have hT := X_mul_derivative 1 p (theta 1 p P)
    have hP := X_mul_derivative 1 p P
    rw [RadialCoulomb] at h
    simp only [derivative_sub, derivative_mul, derivative_pow, derivative_X, derivative_C,
      derivative_ofNat, C_mul, C_neg, C_sub, C_1, C_two,
      Nat.cast_ofNat] at h hT hP ⊢
    generalize theta 1 p (theta 1 p P) = TT at *
    generalize theta 1 p P = T at *
    generalize derivative T = dT at *
    generalize derivative P = dP at *
    linear_combination (2 * T) * hT
      - 2 * (C p ^ 2 * X ^ 2 - 2 * C b * X) * P * hP + (2 * T) * h
  have e0 : (theta 1 p P ^ 2 - (C p ^ 2 * X ^ 2 - 2 * C b * X) * P ^ 2).coeff 0
      = P.coeff 0 ^ 2 := by
    simp [coeff_zero_eq_eval_zero, theta]
  rw [e, e0, hJ.map_C_mul] at key
  linear_combination key

/-- **The density at the origin**: `P(0)² = 4p³ ⟨1⟩` on `lag 1 p n`. With `p = b/(n + 1)` and the
angular factor `1/4π` this is `|ψ(0)|² = b³/(π (n + 1)³)`. -/
theorem contact_value {p : R} (n : ℕ) (hp : 2 * p ∈ nonZeroDivisors R) {J : R[X] →+ R}
    (hJ : IsBoundaryIntegral (2 * p) J) :
    (lag 1 p n).coeff 0 ^ 2 = 4 * p ^ 3 * J (X ^ 2 * lag 1 p n ^ 2) := by
  have hr : IsRadialIntegral (2 * 1 - 2) (2 * p) J := by
    convert hJ.isRadialIntegral using 1; ring
  linear_combination contact (radialCoulomb_lag 1 p n) hJ + 2 * p * inverse_square_value n hp hr

/-- **The normalisation**: `4p³ ⟨1⟩ = ((n + 1)!)²`. -/
theorem norm_value {p : R} (n : ℕ) (hp : 2 * p ∈ nonZeroDivisors R) {J : R[X] →+ R}
    (hJ : IsBoundaryIntegral (2 * p) J) :
    4 * p ^ 3 * J (X ^ 2 * lag 1 p n ^ 2) = ((n + 1).factorial : R) ^ 2 := by
  rw [← contact_value n hp hJ, coeff_zero_lag]
  congr 1
  induction n with
  | zero => simp
  | succ n ih => rw [prod_range_succ, ih, Nat.factorial_succ (n + 1)]; push_cast; ring

/-- The gradient of the S state `P`, as a P-wave radial function. -/
noncomputable def grad (p : R) (P : R[X]) : R[X] := X * (derivative P - C p * P)

/-- `grad P` satisfies the P-wave equation up to the source `−2b X P`: this is
`(H − E) ∇ψ = −(∇V) ψ`. -/
theorem dipole_defect {p b : R} {P : R[X]} (h : RadialCoulomb 1 p b P) :
    (2 - 2 * C b * X + C p ^ 2 * X ^ 2) * grad p P
      - (theta 0 p (theta 0 p (grad p P)) - theta 0 p (grad p P)) = -(2 * C b) * (X * P) := by
  have h0 := X_mul_cancel (((radialCoulomb_iff 1 p b P).1 h).trans (mul_zero X).symm)
  have h1 := congrArg derivative h0
  simp only [derivative_mul, derivative_add, derivative_sub, derivative_X, derivative_C,
    derivative_ofNat, derivative_zero, C_1, derivative_one] at h0 h1
  simp only [grad, theta, derivative_mul, derivative_add, derivative_sub, derivative_X,
    derivative_C, C_0, derivative_one, derivative_zero]
  linear_combination (-(X ^ 2)) * h1 + (C p * X ^ 2 + X) * h0

/-- **The dipole relation**: twice `⟨∇ψ, (−d² + 2/r² − 2b/r + p²) ∇ψ⟩` is `2b P(0)²`. The integrand
is `(P′ − pP)` times the source of `dipole_defect`, divided by `X`. -/
theorem dipole_sum {p b : R} (P : R[X]) {J : R[X] →+ R} (hJ : IsBoundaryIntegral (2 * p) J) :
    2 * J ((derivative P - C p * P) * (-(2 * C b) * P)) = 2 * (b * P.coeff 0 ^ 2) := by
  have key := hJ.rule (P ^ 2)
  have e : (derivative P - C p * P) * (-(2 * C b) * P)
      = C (-b) * (derivative (P ^ 2) - C (2 * p) * P ^ 2) := by
    simp only [derivative_pow, C_neg, C_mul, C_two, Nat.cast_ofNat]; ring
  have e0 : (P ^ 2).coeff 0 = P.coeff 0 ^ 2 := by simp [coeff_zero_eq_eval_zero]
  rw [e, hJ.map_C_mul, key, e0]; ring

end QOU.Observations.CoulombRadialLadder
