import QOU.Observations.CoulombRadialLadder
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.Polynomial.Basic

/-!
# QOU.Observations.CoulombRadialIntegral — expectation values on the Coulomb ladder

The averages of `1/r`, `1/r²` and `1/r³` and the density at the origin, on the bound states
`u = r^ν e^{−pr} P(r)` of `CoulombRadialLadder`, from integration by parts alone.

A *radial integral* with weight `r^a e^{−cr}` is an additive functional `J` on polynomials with
`J (C s · Q) = s · J Q` that kills every total derivative: `r^{1−1} d(r^{a+1} e^{−cr} Q)` read on `Q`, that is
`J (X Q′ + ((a+1) − cX) Q) = 0` (`IsRadialIntegral`). Over a commutative ring such a functional is
determined by `J 1` up to powers of `c` (`IsRadialIntegral.pow_mul_apply`), and `trunc a c M` is an
explicit one on polynomials of degree below `M`, with no division (`trunc_rule`).

With `J` of weight `2ν − 2` and rate `2p`, `J (P²)`, `J (X P²)`, `J (X² P²)` are
`∫ u²/r²`, `∫ u²/r`, `∫ u²`. Proved, with `b = p (n + ν)`:

* `virial`: `b ⟨1/r⟩ = p² ⟨1⟩` (for every solution of the radial equation);
* `inverse_cube`: `ν(ν − 1) ⟨1/r³⟩ = b ⟨1/r²⟩` (for every solution);
* `wronskian`: two solutions with the same rate are orthogonal in the Coulomb sense;
* `inverse_square`: `(2ν − 1) ⟨1/r²⟩ = 2p ⟨1/r⟩`. This is the Hellmann–Feynman relation in the
  orbital number. No derivative in `ν` is taken: `wronskian` for `ν` and `ν′` carries a factor
  `ν − ν′`, which cancels in the domain `ℤ[ν, ν′, p]`; then `ν′ = ν` is a specialisation.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombRadialLadder

open Polynomial Finset

variable {R : Type*} [CommRing R]

theorem C_three : (C (3 : R) : R[X]) = 3 := map_ofNat C 3

/-- A functional that behaves like `Q ↦ ∫₀^∞ r^a e^{−cr} Q(r) dr`: scalars come out, and it kills
the total derivative of `r^{a+1} e^{−cr} Q`. -/
structure IsRadialIntegral (a c : R) (J : R[X] →+ R) : Prop where
  map_C_mul : ∀ (s : R) (Q : R[X]), J (C s * Q) = s * J Q
  rule : ∀ Q : R[X], J (X * derivative Q + (C (a + 1) - C c * X) * Q) = 0

/-- The moments: `c · J(X^{k+1}) = (a + 1 + k) · J(X^k)`. -/
theorem IsRadialIntegral.moment {a c : R} {J : R[X] →+ R} (hJ : IsRadialIntegral a c J)
    (k : ℕ) : c * J (X ^ (k + 1)) = (a + 1 + k) * J (X ^ k) := by
  have h := hJ.rule (X ^ k)
  have e : X * derivative ((X : R[X]) ^ k) + (C (a + 1) - C c * X) * X ^ k
      = C (a + 1 + k) * X ^ k - C c * X ^ (k + 1) := by
    rcases k with _ | k
    · simp
    · simp only [derivative_X_pow, C_add, C_1, map_natCast, Nat.add_sub_cancel]
      push_cast; ring
  rw [e, map_sub, hJ.map_C_mul, hJ.map_C_mul, sub_eq_zero] at h
  exact h.symm

/-- The moments determine the rule: a functional with the Gamma recurrence is a radial integral. -/
theorem isRadialIntegral_of_moment {a c : R} {J : R[X] →+ R}
    (hs : ∀ (s : R) (Q : R[X]), J (C s * Q) = s * J Q)
    (hm : ∀ k : ℕ, c * J (X ^ (k + 1)) = (a + 1 + k) * J (X ^ k)) : IsRadialIntegral a c J := by
  refine ⟨hs, fun Q => ?_⟩
  induction Q using Polynomial.induction_on' with
  | add P Q hP hQ =>
    have e : X * derivative (P + Q) + (C (a + 1) - C c * X) * (P + Q)
        = (X * derivative P + (C (a + 1) - C c * X) * P)
          + (X * derivative Q + (C (a + 1) - C c * X) * Q) := by rw [derivative_add]; ring
    rw [e, map_add, hP, hQ, add_zero]
  | monomial k q =>
    have e : X * derivative (monomial k q) + (C (a + 1) - C c * X) * monomial k q
        = C (q * (a + 1 + k)) * (X : R[X]) ^ k - C (q * c) * X ^ (k + 1) := by
      rw [← C_mul_X_pow_eq_monomial, derivative_C_mul_X_pow]
      rcases k with _ | k
      · simp; ring
      · simp only [C_add, C_mul, C_1, map_natCast, Nat.add_sub_cancel]
        push_cast; ring
    rw [e, map_sub, hs, hs]
    linear_combination -q * hm k

/-! ### The explicit functional on polynomials of bounded degree -/

/-- The moments of `trunc`. -/
def truncMoment (a c : R) (M k : ℕ) : R := c ^ (M - k) * ∏ j ∈ range k, (a + 1 + j)

/-- `Q ↦ c^M ∫ r^a e^{−cr} Q / ∫ r^a e^{−cr}` on degrees at most `M`, without a division. -/
def trunc (a c : R) (M : ℕ) (Q : R[X]) : R :=
  ∑ k ∈ range (M + 1), Q.coeff k * truncMoment a c M k

theorem trunc_rule (a c : R) (M : ℕ) {Q : R[X]} (hQ : Q.natDegree < M) :
    trunc a c M (X * derivative Q + (C (a + 1) - C c * X) * Q) = 0 := by
  have hm : ∀ k ∈ range M, c * truncMoment a c M (k + 1) = (a + 1 + k) * truncMoment a c M k := by
    intro k hk
    have hk' : M - k = (M - (k + 1)) + 1 := by have := mem_range.1 hk; omega
    rw [truncMoment, truncMoment, prod_range_succ, hk', pow_succ]; ring
  have hc0 : (X * derivative Q + (C (a + 1) - C c * X) * Q).coeff 0 = (a + 1) * Q.coeff 0 := by
    have : X * derivative Q + (C (a + 1) - C c * X) * Q
        = X * derivative Q + C (a + 1) * Q - C c * (X * Q) := by ring
    rw [this]; simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul_zero]; ring
  have hcs : ∀ k, (X * derivative Q + (C (a + 1) - C c * X) * Q).coeff (k + 1)
      = (a + 1 + ((k + 1 : ℕ) : R)) * Q.coeff (k + 1) - c * Q.coeff k := by
    intro k
    have : X * derivative Q + (C (a + 1) - C c * X) * Q
        = X * derivative Q + C (a + 1) * Q - C c * (X * Q) := by ring
    rw [this]; simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_mul, coeff_derivative]
    push_cast; ring
  have hsum : trunc a c M (X * derivative Q + (C (a + 1) - C c * X) * Q)
      = (∑ k ∈ range (M + 1), (a + 1 + k) * Q.coeff k * truncMoment a c M k)
        - ∑ k ∈ range M, Q.coeff k * (c * truncMoment a c M (k + 1)) := by
    rw [trunc, sum_range_succ', sum_range_succ', hc0]
    simp only [hcs]
    simp only [sub_mul, sum_sub_distrib]
    push_cast
    have : ∑ x ∈ range M, c * Q.coeff x * truncMoment a c M (x + 1)
        = ∑ x ∈ range M, Q.coeff x * (c * truncMoment a c M (x + 1)) :=
      sum_congr rfl fun _ _ => by ring
    rw [this]; ring
  rw [hsum, sum_range_succ, coeff_eq_zero_of_natDegree_lt hQ, mul_zero, zero_mul, add_zero,
    ← sum_sub_distrib]
  refine sum_eq_zero fun k hk => ?_
  rw [hm k hk]; ring

/-- `trunc` commutes with ring homomorphisms. -/
theorem trunc_map {S : Type*} [CommRing S] (f : R →+* S) (a c : R) (M : ℕ) (Q : R[X]) :
    trunc (f a) (f c) M (Q.map f) = f (trunc a c M Q) := by
  simp [trunc, truncMoment, map_sum, map_mul, map_prod]

/-- `lag` commutes with ring homomorphisms. -/
theorem lag_map {S : Type*} [CommRing S] (f : R →+* S) (ν p : R) (n : ℕ) :
    (lag ν p n).map f = lag (f ν) (f p) n := by
  ext k; simp [coeff_lag, lagCoeff, map_prod, map_ofNat f 2]

/-- Every radial integral is `J 1` times the explicit one, up to a power of the rate. -/
theorem IsRadialIntegral.pow_mul_apply {a c : R} {J : R[X] →+ R}
    (hJ : IsRadialIntegral a c J) {M : ℕ} {Q : R[X]} (hQ : Q.natDegree ≤ M) :
    c ^ M * J Q = trunc a c M Q * J 1 := by
  have hk : ∀ k, c ^ k * J (X ^ k) = (∏ j ∈ range k, (a + 1 + (j : R))) * J 1 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [prod_range_succ]
      linear_combination c ^ k * hJ.moment k + (a + 1 + k) * ih
  conv_lhs => rw [Q.as_sum_range_C_mul_X_pow' (Nat.lt_succ_of_le hQ)]
  rw [map_sum, mul_sum, trunc, sum_mul]
  refine sum_congr rfl fun k hkM => ?_
  have hkM' : k ≤ M := Nat.lt_succ_iff.1 (mem_range.1 hkM)
  rw [hJ.map_C_mul, truncMoment]
  have : c ^ M = c ^ (M - k) * c ^ k := by rw [← pow_add]; congr 1; omega
  rw [this]
  linear_combination c ^ (M - k) * Q.coeff k * hk k

/-! ### The relations -/

/-- **Virial relation**, `b ⟨1/r⟩ = p² ⟨1⟩`, for every solution of the radial equation. -/
theorem virial {ν p b : R} {P : R[X]} (h : RadialCoulomb ν p b P) {J : R[X] →+ R}
    (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) :
    2 * (b * J (X * P ^ 2)) = 2 * (p ^ 2 * J (X ^ 2 * P ^ 2)) := by
  have key := hJ.rule (theta ν p P ^ 2
    - (C (ν * (ν - 1)) - 2 * C b * X + C p ^ 2 * X ^ 2) * P ^ 2 - P * theta ν p P)
  have e : X * derivative (theta ν p P ^ 2
        - (C (ν * (ν - 1)) - 2 * C b * X + C p ^ 2 * X ^ 2) * P ^ 2 - P * theta ν p P)
      + (C (2 * ν - 2 + 1) - C (2 * p) * X) * (theta ν p P ^ 2
        - (C (ν * (ν - 1)) - 2 * C b * X + C p ^ 2 * X ^ 2) * P ^ 2 - P * theta ν p P)
      = C (2 * b) * (X * P ^ 2) - C (2 * p ^ 2) * (X ^ 2 * P ^ 2) := by
    rw [RadialCoulomb] at h
    have hT : X * derivative (theta ν p P)
        = theta ν p (theta ν p P) - (C ν - C p * X) * theta ν p P := X_mul_derivative _ _ _
    have hP : X * derivative P = theta ν p P - (C ν - C p * X) * P := X_mul_derivative _ _ _
    simp only [derivative_sub, derivative_mul, derivative_pow, derivative_add, derivative_X,
      derivative_C, derivative_one, derivative_ofNat, C_mul, C_sub, C_add, C_1, C_two, C_pow,
      Nat.cast_ofNat] at h ⊢
    generalize theta ν p (theta ν p P) = TT at *
    generalize theta ν p P = T at *
    generalize derivative T = dT at *
    generalize derivative P = dP at *
    linear_combination (2 * T - P) * hT
      + (-(2 * (C ν * (C ν - 1) - 2 * C b * X + C p ^ 2 * X ^ 2) * P) - T) * hP
      + (2 * T - P) * h
  rw [e, map_sub, hJ.map_C_mul, hJ.map_C_mul, sub_eq_zero] at key
  linear_combination key

/-- **`⟨1/r³⟩` from `⟨1/r²⟩`**: `ν(ν − 1) ⟨1/r³⟩ = b ⟨1/r²⟩`, for every solution. Here `K` has
weight `2ν − 3`, so `K (P²)` is `∫ u²/r³` and `K (X P²)` is `∫ u²/r²`. -/
theorem inverse_cube {ν p b : R} {P : R[X]} (h : RadialCoulomb ν p b P) {K : R[X] →+ R}
    (hK : IsRadialIntegral (2 * ν - 3) (2 * p) K) :
    2 * (ν * (ν - 1) * K (P ^ 2)) = 2 * (b * K (X * P ^ 2)) := by
  have key := hK.rule (theta ν p P ^ 2
    - (C (ν * (ν - 1)) - 2 * C b * X + C p ^ 2 * X ^ 2) * P ^ 2)
  have e : X * derivative (theta ν p P ^ 2
        - (C (ν * (ν - 1)) - 2 * C b * X + C p ^ 2 * X ^ 2) * P ^ 2)
      + (C (2 * ν - 3 + 1) - C (2 * p) * X) * (theta ν p P ^ 2
        - (C (ν * (ν - 1)) - 2 * C b * X + C p ^ 2 * X ^ 2) * P ^ 2)
      = C (2 * (ν * (ν - 1))) * P ^ 2 - C (2 * b) * (X * P ^ 2) := by
    rw [RadialCoulomb] at h
    have hT : X * derivative (theta ν p P)
        = theta ν p (theta ν p P) - (C ν - C p * X) * theta ν p P := X_mul_derivative _ _ _
    have hP : X * derivative P = theta ν p P - (C ν - C p * X) * P := X_mul_derivative _ _ _
    simp only [derivative_sub, derivative_mul, derivative_pow, derivative_add, derivative_X,
      derivative_C, derivative_one, derivative_ofNat, C_mul, C_sub, C_add, C_1, C_two, C_three,
      Nat.cast_ofNat] at h ⊢
    generalize theta ν p (theta ν p P) = TT at *
    generalize theta ν p P = T at *
    generalize derivative T = dT at *
    generalize derivative P = dP at *
    linear_combination (2 * T) * hT
      + (-(2 * (C ν * (C ν - 1) - 2 * C b * X + C p ^ 2 * X ^ 2) * P)) * hP
      + (2 * T) * h
  rw [e, map_sub, hK.map_C_mul, hK.map_C_mul, sub_eq_zero] at key
  linear_combination key

/-- The Wronskian of two solutions with one rate `p`, as a total derivative. -/
theorem wronskian {ν ν' p b b' : R} {P Q : R[X]} (h : RadialCoulomb ν p b P)
    (h' : RadialCoulomb ν' p b' Q) :
    X * derivative (theta ν p P * Q - P * theta ν' p Q)
        + (C (ν + ν' - 2 + 1) - C (2 * p) * X) * (theta ν p P * Q - P * theta ν' p Q)
      = (C ((ν - ν') * (ν + ν' - 1)) - 2 * C (b - b') * X) * (P * Q) := by
  rw [RadialCoulomb] at h h'
  have hT : X * derivative (theta ν p P)
      = theta ν p (theta ν p P) - (C ν - C p * X) * theta ν p P := X_mul_derivative _ _ _
  have hP : X * derivative P = theta ν p P - (C ν - C p * X) * P := X_mul_derivative _ _ _
  have hU : X * derivative (theta ν' p Q)
      = theta ν' p (theta ν' p Q) - (C ν' - C p * X) * theta ν' p Q := X_mul_derivative _ _ _
  have hQ : X * derivative Q = theta ν' p Q - (C ν' - C p * X) * Q := X_mul_derivative _ _ _
  simp only [derivative_sub, derivative_mul, C_mul, C_sub, C_add, C_1, C_two] at h h' ⊢
  generalize theta ν p (theta ν p P) = TT at *
  generalize theta ν p P = T at *
  generalize theta ν' p (theta ν' p Q) = UU at *
  generalize theta ν' p Q = U at *
  generalize derivative T = dT at *
  generalize derivative P = dP at *
  generalize derivative U = dU at *
  generalize derivative Q = dQ at *
  linear_combination Q * hT + T * hQ - U * hP - P * hU + Q * h - P * h'

theorem natDegree_lag_le (ν p : R) (n : ℕ) : (lag ν p n).natDegree ≤ n := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro k hk; rw [coeff_lag, lagCoeff_eq_zero ν p hk]

theorem natDegree_theta_le (ν p : R) {P : R[X]} {n : ℕ} (hP : P.natDegree ≤ n) :
    (theta ν p P).natDegree ≤ n + 1 := by
  rw [theta]
  refine (natDegree_add_le _ _).trans (max_le ?_ ?_)
  · refine natDegree_mul_le.trans ?_
    have := natDegree_derivative_le P
    have := natDegree_X_le (R := R)
    omega
  · refine natDegree_mul_le.trans ?_
    have h1 : (C ν - C p * X : R[X]).natDegree ≤ 1 := by
      refine (natDegree_sub_le _ _).trans (max_le ((natDegree_C _).trans_le zero_le_one) (natDegree_C_mul_le _ _ |>.trans natDegree_X_le))
    omega

/-- The universal defect of the Hellmann–Feynman relation, for two orbital numbers. -/
noncomputable def hfDefect (ν ν' p : R) (n : ℕ) : R :=
  trunc (ν + ν' - 2) (2 * p) (2 * n + 2)
    ((C (ν + ν' - 1) - 2 * C p * X) * (lag ν p n * lag ν' p n))

theorem hfDefect_map {S : Type*} [CommRing S] (f : R →+* S) (ν ν' p : R) (n : ℕ) :
    f (hfDefect ν ν' p n) = hfDefect (f ν) (f ν') (f p) n := by
  rw [hfDefect, ← trunc_map, hfDefect]
  simp [Polynomial.map_mul, Polynomial.map_sub, lag_map, map_ofNat f 2]

theorem sub_mul_hfDefect (ν ν' p : R) (n : ℕ) : (ν - ν') * hfDefect ν ν' p n = 0 := by
  have hw := wronskian (radialCoulomb_lag ν p n) (radialCoulomb_lag ν' p n)
  have hd : (theta ν p (lag ν p n) * lag ν' p n - lag ν p n * theta ν' p (lag ν' p n)).natDegree
      < 2 * n + 2 := by
    have h1 := natDegree_lag_le ν p n
    have h2 := natDegree_lag_le ν' p n
    have h3 := natDegree_theta_le ν p h1
    have h4 := natDegree_theta_le ν' p h2
    refine lt_of_le_of_lt ((natDegree_sub_le _ _).trans
      (max_le (natDegree_mul_le.trans (by omega : _ ≤ 2 * n + 1))
        (natDegree_mul_le.trans (by omega : _ ≤ 2 * n + 1)))) (by omega)
  have ht := trunc_rule (ν + ν' - 2) (2 * p) (2 * n + 2) hd
  rw [hw] at ht
  have e : (C ((ν - ν') * (ν + ν' - 1)) - 2 * C (p * (n + ν) - p * (n + ν')) * X)
        * (lag ν p n * lag ν' p n)
      = C (ν - ν') * ((C (ν + ν' - 1) - 2 * C p * X) * (lag ν p n * lag ν' p n)) := by
    simp only [C_mul, C_sub, C_add]; ring
  rw [e] at ht
  rw [hfDefect, trunc, mul_sum, ← ht, trunc]
  exact sum_congr rfl fun k _ => by rw [coeff_C_mul]; ring

/-- The defect vanishes: the factor `ν − ν′` cancels in `ℤ[ν, ν′, p]`. -/
theorem hfDefect_eq_zero (ν ν' p : R) (n : ℕ) : hfDefect ν ν' p n = 0 := by
  let v : Fin 3 → R := ![ν, ν', p]
  let f : MvPolynomial (Fin 3) ℤ →+* R := MvPolynomial.eval₂Hom (Int.castRingHom R) v
  have h0 := sub_mul_hfDefect (MvPolynomial.X 0 : MvPolynomial (Fin 3) ℤ) (MvPolynomial.X 1)
    (MvPolynomial.X 2) n
  have hne : (MvPolynomial.X 0 - MvPolynomial.X 1 : MvPolynomial (Fin 3) ℤ) ≠ 0 := by
    rw [sub_ne_zero]
    exact fun h => absurd (MvPolynomial.X_injective h) (by decide)
  have h1 := (mul_eq_zero.1 h0).resolve_left hne
  have h2 := hfDefect_map f (MvPolynomial.X 0) (MvPolynomial.X 1) (MvPolynomial.X 2) n
  rw [h1, map_zero] at h2
  have e0 : f (MvPolynomial.X 0) = ν := by simp [f, v]
  have e1 : f (MvPolynomial.X 1) = ν' := by simp [f, v]
  have e2 : f (MvPolynomial.X 2) = p := by simp [f, v]
  rw [e0, e1, e2] at h2
  exact h2.symm

/-- **`⟨1/r²⟩` from `⟨1/r⟩`** (Hellmann–Feynman in the orbital number, proved):
`(2ν − 1) ⟨1/r²⟩ = 2p ⟨1/r⟩` on the state `lag ν p n`, when `2p` is not a zero divisor. -/
theorem inverse_square {ν p : R} (n : ℕ) (hp : 2 * p ∈ nonZeroDivisors R) {J : R[X] →+ R}
    (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) :
    (2 * ν - 1) * J (lag ν p n ^ 2) = 2 * p * J (X * lag ν p n ^ 2) := by
  have h0 := hfDefect_eq_zero ν ν p n
  rw [hfDefect, ← two_mul] at h0
  have hd : ((C (2 * ν - 1) - 2 * C p * X) * (lag ν p n * lag ν p n)).natDegree
      ≤ 2 * n + 2 := by
    have h1 := natDegree_lag_le ν p n
    have h2 : (C (2 * ν - 1) - 2 * C p * X : R[X]).natDegree ≤ 1 := by
      have : (2 * C p * X : R[X]) = C (2 * p) * X := by rw [C_mul, C_two]
      rw [this]
      exact (natDegree_sub_le _ _).trans (max_le ((natDegree_C _).trans_le zero_le_one) (natDegree_C_mul_le _ _ |>.trans natDegree_X_le))
    refine natDegree_mul_le.trans ((add_le_add h2 (natDegree_mul_le.trans
      (add_le_add h1 h1))).trans (by omega))
  have h3 := hJ.pow_mul_apply hd
  rw [h0, zero_mul] at h3
  have h4 := (mul_left_mem_nonZeroDivisors_eq_zero_iff (pow_mem hp _)).1 h3
  have e : (C (2 * ν - 1) - 2 * C p * X) * (lag ν p n * lag ν p n)
      = C (2 * ν - 1) * lag ν p n ^ 2 - C (2 * p) * (X * lag ν p n ^ 2) := by
    simp only [C_mul, C_two]; ring
  rw [e, map_sub, hJ.map_C_mul, hJ.map_C_mul, sub_eq_zero] at h4
  exact h4

/-- **The Hellmann–Feynman value**: `(2ν − 1) (n + ν) ⟨1/r²⟩ = 2p² ⟨1⟩`. With `p = b/(n + ν)` this
is `⟨1/r²⟩ = 2b²/((2ν − 1) N³)`, `N = n + ν`, the premise of
`LambPrefactorFromLadder.invRSq_of_hellmannFeynman`. -/
theorem inverse_square_value {ν p : R} (n : ℕ) (hp : 2 * p ∈ nonZeroDivisors R)
    {J : R[X] →+ R} (hJ : IsRadialIntegral (2 * ν - 2) (2 * p) J) :
    (2 * ν - 1) * (n + ν) * J (lag ν p n ^ 2) = 2 * p ^ 2 * J (X ^ 2 * lag ν p n ^ 2) := by
  have h1 := inverse_square n hp hJ
  have h2 := virial (radialCoulomb_lag ν p n) hJ
  have h3 : 2 * p * ((n + ν) * J (X * lag ν p n ^ 2) - p * J (X ^ 2 * lag ν p n ^ 2)) = 0 := by
    linear_combination h2
  have h4 := (mul_left_mem_nonZeroDivisors_eq_zero_iff hp).1 h3
  linear_combination (n + ν) * h1 + 2 * p * h4

end QOU.Observations.CoulombRadialLadder
