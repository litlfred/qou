import MathlibExt.HasseNewtonZeta
import Mathlib.Combinatorics.Enumerative.Stirling
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Algebra.Polynomial.BigOperators

/-!
# The Hasse differences in divided powers

The Hasse–Sondow term `Δ_n(s) = Σ_{k ≤ n} (−1)^k C(n,k) (k+1)^{−s}` has an integral form
`Δ_n(s) = ∫₀¹ u^n γ_{s−1}(ℓ(u)) du` with `ℓ(u) = −log(1 − u)` and `γ_a(ℓ) = ℓ^a/Γ(a+1)`
(`QOU.Transcendental.Zeta.HasseFractionalDividedPower`). This file is the algebraic half of
that statement: everything at integer index, over `ℚ`, with no analysis.

**The coefficient side (Stirling numbers of the second kind).** With
`φ_n(N) = d(n, N) = Σ_{k ≤ n} (−1)^k C(n,k) (k+1)^N` (`QOU.Infra.HasseNewton.d`):

* `d_eq_stirlingSecond`: `φ_n(N) = (−1)^n n! S(N+1, n+1)`.
* `d_succ`: the shift recurrence `φ_{n+1}(N+1) = (n+2) φ_{n+1}(N) − (n+1) φ_n(N)`. It is the
  Stirling recurrence, and the same identity as `Δ_n(s−1) = (n+1)Δ_n(s) − nΔ_{n−1}(s)` under
  `Δ_n(s) = φ_n(−s)`.
* `coeff_F`: `F_n(t) = e^{−t}(1 − e^{−t})^n = Σ_N φ_n(N) (−t)^N/N!` in `ℚ⟦t⟧`, and
  `X_pow_dvd_F`: `F_n ∈ (t^n)`. So `φ_n(N) = 0` for `N < n` (`d_eq_zero_of_lt`, in
  `HasseNewtonZeta`).

**The integrand side (Stirling numbers of the first kind).** With
`ℓ = −log(1 − u) = Σ_{N ≥ 1} u^N/N` (`ell`):

* `coeff_dividedPower_ell`: `γ_m(ℓ) = ℓ^m/m! = Σ_N c(N, m) u^N/N!`, `c` the unsigned
  Stirling numbers of the first kind.
* `dividedPower_mul`: `γ_a γ_b = C(a+b, a) γ_{a+b}` at natural index, in any `ℚ`-algebra.
* `formalIntegral_X_pow`: the integral `∫₀¹` on polynomials is the divided-power step
  `u^N ↦ 1/(N+1)`.
* `hasseTerm_one`: `Δ_n(1) = Σ_k (−1)^k C(n,k)/(k+1) = 1/(n+1) = ∫₀¹ u^n du`.
* `formalIntegral_trunc`: the integer-index Hasse sum truncated at `M`,
  `Σ_{N < M} c(N, m)/(N! (N+n+1))`, is `∫₀¹ u^n · trunc_M γ_m(ℓ)`.

Sorry-free, axiom-free, no analysis.
-/

namespace QOU.Infra.HasseDividedPower

open PowerSeries Finset Nat
open QOU.Infra.HasseNewton (d d_eq_zero_of_lt coeff_E_mul_one_sub_E_pow X_pow_dvd)

/-! ## The coefficient side: `φ_n(N)` and Stirling numbers of the second kind -/

/-- `Σ_{k ≤ n} (−1)^k C(n,k) = [n = 0]`, over `ℚ`. -/
theorem d_zero (n : ℕ) : d n 0 = if n = 0 then 1 else 0 := by
  have h := Int.alternating_sum_range_choose (n := n)
  have h' := congrArg (fun z : ℤ => (z : ℚ)) h
  simp only [Int.cast_sum, Int.cast_mul, Int.cast_pow, Int.cast_neg, Int.cast_one,
    Int.cast_natCast] at h'
  rw [d]
  simp only [pow_zero, mul_one]
  rw [h']
  split_ifs <;> simp

/-- **The shift recurrence is the Stirling recurrence**:
`φ_{n+1}(N+1) = (n+2) φ_{n+1}(N) − (n+1) φ_n(N)`. -/
theorem d_succ (n N : ℕ) :
    d (n + 1) (N + 1) = (n + 2 : ℚ) * d (n + 1) N - (n + 1 : ℚ) * d n N := by
  have hB : (n + 1 : ℚ) * d n N = ∑ k ∈ range (n + 1 + 1),
      (n + 1 : ℚ) * ((-1 : ℚ) ^ k * (n.choose k : ℚ) * ((k : ℚ) + 1) ^ N) := by
    rw [Finset.sum_range_succ, Nat.choose_succ_self, d, Finset.mul_sum]; simp
  rw [hB, d, d, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n + 1 := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
  have hc : (n.choose k : ℚ) * (n + 1) = ((n + 1).choose k : ℚ) * ((n + 1 : ℚ) - k) := by
    have := congrArg (fun x : ℕ => (x : ℚ)) (Nat.choose_mul_succ_eq n k)
    push_cast [Nat.cast_sub hk'] at this; exact this
  rw [pow_succ]
  linear_combination ((-1 : ℚ) ^ k * ((k : ℚ) + 1) ^ N) * hc

theorem d_zero_left (N : ℕ) : d 0 N = 1 := by simp [d]

/-- **`φ_n(N) = (−1)^n n! S(N+1, n+1)`.** -/
theorem d_eq_stirlingSecond (n N : ℕ) :
    d n N = (-1 : ℚ) ^ n * (n ! : ℚ) * (stirlingSecond (N + 1) (n + 1) : ℚ) := by
  induction N generalizing n with
  | zero =>
    rw [d_zero]
    rcases n with _ | n
    · simp [stirlingSecond_succ_succ]
    · rw [stirlingSecond_eq_zero_of_lt (by omega)]; simp
  | succ N ih =>
    rcases n with _ | n
    · rw [d_zero_left, stirlingSecond_one_right]; simp
    · rw [d_succ, ih (n + 1), ih n, stirlingSecond_succ_succ (N + 1) (n + 1),
        Nat.factorial_succ]
      push_cast
      ring

/-- The Newton kernel `F_n(t) = e^{−t}(1 − e^{−t})^n` as a formal power series. -/
noncomputable def F (n : ℕ) : ℚ⟦X⟧ := rescale (-1 : ℚ) (exp ℚ * (1 - exp ℚ) ^ n)

/-- **`F_n(t) = Σ_N φ_n(N) (−t)^N/N!`.** -/
theorem coeff_F (n N : ℕ) : coeff N (F n) = d n N * (-1 : ℚ) ^ N / (N ! : ℚ) := by
  rw [F, coeff_rescale, coeff_E_mul_one_sub_E_pow]; ring

/-- **`F_n ∈ (t^n)`**: the Newton filtration. -/
theorem X_pow_dvd_F (n : ℕ) : (X : ℚ⟦X⟧) ^ n ∣ F n := by
  obtain ⟨g, hg⟩ := X_pow_dvd n
  refine ⟨C ((-1 : ℚ) ^ n) * rescale (-1 : ℚ) g, ?_⟩
  rw [F, hg, map_mul, map_pow, rescale_X]
  rw [mul_pow, ← map_pow]; ring

/-- `φ_n(N)` as the coefficient of `F_n`: `φ_n(N) = (−1)^N N! [t^N] F_n`. -/
theorem d_eq_coeff_F (n N : ℕ) : d n N = (-1 : ℚ) ^ N * (N ! : ℚ) * coeff N (F n) := by
  rw [coeff_F]
  have hN : (N ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos N).ne'
  field_simp
  rw [← pow_mul, mul_comm N 2, pow_mul]; simp

/-! ## The integrand side: `ℓ = −log(1 − u)` and Stirling numbers of the first kind -/

/-- `ℓ = −log(1 − u) = Σ_{N ≥ 1} u^N/N` as a formal power series. -/
noncomputable def ell : ℚ⟦X⟧ := mk fun N => if N = 0 then 0 else (1 / N : ℚ)

/-- `1/(1 − u) = Σ_N u^N`. -/
noncomputable def geom : ℚ⟦X⟧ := mk fun _ => 1

theorem derivative_ell : d⁄dX ℚ ell = geom := by
  ext N
  rw [coeff_derivative, ell, geom, coeff_mk, coeff_mk, if_neg (Nat.succ_ne_zero N)]
  have : (N : ℚ) + 1 ≠ 0 := by positivity
  push_cast; field_simp

theorem constantCoeff_ell : constantCoeff ell = 0 := by
  rw [← coeff_zero_eq_constantCoeff_apply, ell, coeff_mk, if_pos rfl]

/-- The first-kind Stirling recurrence, summed: `c(N+1, m+1)/N! = Σ_{i ≤ N} c(i, m)/i!`. -/
theorem stirlingFirst_succ_div (m N : ℕ) :
    (stirlingFirst (N + 1) (m + 1) : ℚ) / (N ! : ℚ) =
      ∑ i ∈ range (N + 1), (stirlingFirst i m : ℚ) / (i ! : ℚ) := by
  induction N with
  | zero => simp [stirlingFirst_succ_succ]
  | succ N ih =>
    rw [Finset.sum_range_succ, ← ih, stirlingFirst_succ_succ (N + 1) m, Nat.factorial_succ]
    have h1 : (N ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos N).ne'
    have h2 : ((N : ℚ) + 1) ≠ 0 := by positivity
    push_cast
    field_simp

/-- **`ℓ^m = m! Σ_N c(N, m) u^N/N!`.** -/
theorem coeff_ell_pow (m N : ℕ) :
    coeff N (ell ^ m) = (m ! : ℚ) * (stirlingFirst N m : ℚ) / (N ! : ℚ) := by
  induction m generalizing N with
  | zero =>
    rcases N with _ | N
    · simp
    · rw [pow_zero, coeff_one, if_neg (Nat.succ_ne_zero N)]; simp
  | succ m ih =>
    rcases N with _ | N
    · rw [coeff_zero_eq_constantCoeff_apply, map_pow, constantCoeff_ell]; simp
    · have hD := congrArg (coeff N) ((d⁄dX ℚ).leibniz_pow ell (m + 1))
      rw [coeff_derivative, derivative_ell, Nat.add_sub_cancel] at hD
      have hR : coeff N ((m + 1 : ℕ) • ell ^ m • geom) =
          (m + 1 : ℚ) * ∑ i ∈ range (N + 1), coeff i (ell ^ m) := by
        rw [nsmul_eq_mul, smul_eq_mul, Nat.cast_succ, ← mul_assoc]
        rw [show ((m : ℚ⟦X⟧) + 1) = C ((m : ℚ) + 1) by simp, mul_assoc, coeff_C_mul,
          coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
        simp [geom]
      rw [hR] at hD
      simp_rw [ih] at hD
      have hS := stirlingFirst_succ_div m N
      have h1 : (N ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos N).ne'
      have h2 : ((N : ℚ) + 1) ≠ 0 := by positivity
      have hsum : ∑ i ∈ range (N + 1), (m ! : ℚ) * (stirlingFirst i m : ℚ) / (i ! : ℚ) =
          (m ! : ℚ) * ((stirlingFirst (N + 1) (m + 1) : ℚ) / (N ! : ℚ)) := by
        rw [hS, Finset.mul_sum]; simp_rw [mul_div_assoc]
      rw [hsum] at hD
      rw [Nat.factorial_succ (m), Nat.factorial_succ N]
      push_cast
      field_simp
      field_simp at hD
      linear_combination hD

/-- The divided power `γ_m(ℓ) = ℓ^m/m!`. -/
noncomputable def dividedPower (m : ℕ) : ℚ⟦X⟧ := C (1 / (m ! : ℚ)) * ell ^ m

/-- **`γ_m(ℓ) = Σ_N c(N, m) u^N/N!`**: the divided powers of `−log(1 − u)` are the exponential
generating functions of the Stirling numbers of the first kind. -/
theorem coeff_dividedPower_ell (m N : ℕ) :
    coeff N (dividedPower m) = (stirlingFirst N m : ℚ) / (N ! : ℚ) := by
  rw [dividedPower, coeff_C_mul, coeff_ell_pow]
  have : (m ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos m).ne'
  field_simp

/-- **The divided-power law at natural index**: `γ_a(x) γ_b(x) = C(a+b, a) γ_{a+b}(x)` in any
`ℚ`-algebra, with `γ_a(x) = x^a/a!`. The complex-index version is the Beta law. -/
theorem dividedPower_mul {A : Type*} [CommRing A] [Algebra ℚ A] (x : A) (a b : ℕ) :
    algebraMap ℚ A (1 / (a ! : ℚ)) * x ^ a * (algebraMap ℚ A (1 / (b ! : ℚ)) * x ^ b) =
      ((a + b).choose a : A) * (algebraMap ℚ A (1 / ((a + b) ! : ℚ)) * x ^ (a + b)) := by
  have hab : ((a + b).choose a : ℚ) * (1 / ((a + b) ! : ℚ)) = 1 / (a ! : ℚ) * (1 / (b ! : ℚ)) := by
    have h := Nat.choose_mul_factorial_mul_factorial (Nat.le_add_right a b)
    rw [Nat.add_sub_cancel_left] at h
    have ha : (a ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos a).ne'
    have hb : (b ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos b).ne'
    have hc : ((a + b) ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos _).ne'
    field_simp
    exact_mod_cast h
  have := congrArg (algebraMap ℚ A) hab
  rw [map_mul, map_mul, map_natCast] at this
  rw [pow_add]
  linear_combination (-(x ^ a * x ^ b)) * this

/-! ## The integral `∫₀¹` on polynomials -/

/-- The integral `∫₀¹ p(u) du` of a polynomial, as the linear functional `u^N ↦ 1/(N+1)`. -/
noncomputable def formalIntegral : Polynomial ℚ →ₗ[ℚ] ℚ :=
  Polynomial.lsum fun N => (1 / ((N : ℚ) + 1)) • LinearMap.id

theorem formalIntegral_monomial (N : ℕ) (a : ℚ) :
    formalIntegral (Polynomial.monomial N a) = a / ((N : ℚ) + 1) := by
  simp [formalIntegral, Polynomial.lsum_apply, div_eq_mul_inv, mul_comm]

theorem formalIntegral_X_pow (N : ℕ) :
    formalIntegral (Polynomial.X ^ N) = 1 / ((N : ℚ) + 1) := by
  rw [← Polynomial.monomial_one_right_eq_X_pow, formalIntegral_monomial]

/-- `Δ_n(1) = Σ_k (−1)^k C(n,k)/(k+1)`. -/
def hasseTermOne (n : ℕ) : ℚ := ∑ k ∈ range (n + 1), (-1) ^ k * (n.choose k : ℚ) / ((k : ℚ) + 1)

/-- **`Δ_n(1) = 1/(n+1) = ∫₀¹ u^n du`**: at `s = 1` the divided power `γ_0(ℓ) = 1` and the
Hasse term is the `n`-th moment of `du`. -/
theorem hasseTerm_one (n : ℕ) :
    hasseTermOne n = 1 / ((n : ℚ) + 1) ∧ formalIntegral (Polynomial.X ^ n) = 1 / ((n : ℚ) + 1) := by
  refine ⟨?_, formalIntegral_X_pow n⟩
  have hn : ((n : ℚ) + 1) ≠ 0 := by positivity
  -- `C(n,k)/(k+1) = C(n+1,k+1)/(n+1)`
  have hk : ∀ k ∈ range (n + 1), (-1 : ℚ) ^ k * (n.choose k : ℚ) / ((k : ℚ) + 1) =
      -((-1 : ℚ) ^ (k + 1) * ((n + 1).choose (k + 1) : ℚ)) / ((n : ℚ) + 1) := by
    intro k _
    have h := Nat.succ_mul_choose_eq n k
    have h' : ((n : ℚ) + 1) * (n.choose k : ℚ) = ((n + 1).choose (k + 1) : ℚ) * ((k : ℚ) + 1) := by
      exact_mod_cast h
    have hk1 : ((k : ℚ) + 1) ≠ 0 := by positivity
    field_simp
    rw [pow_succ]
    linear_combination (-1 : ℚ) ^ k * h'
  rw [hasseTermOne, Finset.sum_congr rfl hk, ← Finset.sum_div, Finset.sum_neg_distrib]
  -- `Σ_{j ≤ n+1} (−1)^j C(n+1, j) = 0`
  have h0 := Int.alternating_sum_range_choose (n := n + 1)
  have h0' := congrArg (fun z : ℤ => (z : ℚ)) h0
  simp only [Int.cast_sum, Int.cast_mul, Int.cast_pow, Int.cast_neg, Int.cast_one,
    Int.cast_natCast, Nat.add_one_ne_zero, if_false, Int.cast_zero] at h0'
  rw [Finset.sum_range_succ'] at h0'
  simp only [pow_zero, Nat.choose_zero_right, Nat.cast_one, mul_one] at h0'
  have : ∑ k ∈ range (n + 1), (-1 : ℚ) ^ (k + 1) * ((n + 1).choose (k + 1) : ℚ) = -1 := by
    linarith
  rw [this]; field_simp

/-- **The integer-index Hasse sum, truncated**: `Σ_{N < M} c(N, m)/(N! (N+n+1))` is the
integral `∫₀¹ u^n · trunc_M γ_m(ℓ)(u) du`. At `M → ∞` this is `Δ_n(m+1)`
(`QOU.Transcendental.Zeta.HasseFractionalDividedPower`). -/
theorem formalIntegral_trunc (n m M : ℕ) :
    formalIntegral (Polynomial.X ^ n * trunc M (dividedPower m)) =
      ∑ N ∈ range M, (stirlingFirst N m : ℚ) / ((N ! : ℚ) * ((N : ℚ) + n + 1)) := by
  rw [trunc, Finset.mul_sum, map_sum, ← Nat.Ico_zero_eq_range]
  refine Finset.sum_congr rfl fun N _ => ?_
  rw [Polynomial.X_pow_mul_monomial, formalIntegral_monomial, coeff_dividedPower_ell]
  have h1 : (N ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos N).ne'
  have h2 : ((N : ℚ) + n + 1) ≠ 0 := by positivity
  push_cast
  rw [div_div, add_comm (N : ℚ) n]

end QOU.Infra.HasseDividedPower
