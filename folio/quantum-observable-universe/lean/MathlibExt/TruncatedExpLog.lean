import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Nat.Choose.Sum

/-!
# Truncated exponential and logarithm

The coefficients live in a commutative ring `k` containing `ℚ`. They are given by the sequence
`TruncExpLog.dpOne k` of divided powers of `1`, with `(n + 1) * dpOne (n + 1) = dpOne n`. All
arguments use only that relation.

* `TruncExpLog.exp_log` and `TruncExpLog.log_exp`: the truncated series are inverse to each
  other up to the degree of truncation. Each side solves the same differential equation.
* `TruncExpLog.twisted_expSum`: the derivative of the exponential,
  `d (exp y) = (∑ ad ^ j (d y) / (j + 1)!) * exp y`, in an exact form that holds degree by degree. It
  is proved for derivations twisted by a ring endomorphism, which is what the sign rule needs.
-/

open Polynomial Finset

namespace TruncExpLog

section Coefficients

variable (k : Type*) [CommRing k] [Algebra ℚ k]

theorem isUnit_succ (n : ℕ) : IsUnit ((n : k) + 1) := by
  have h : IsUnit ((n + 1 : ℕ) : ℚ) := (Nat.cast_ne_zero.2 n.succ_ne_zero).isUnit
  simpa using h.map (algebraMap ℚ k)

/-- The inverse of `n + 1` in `k`. -/
noncomputable def invSucc (n : ℕ) : k := ↑(isUnit_succ k n).unit⁻¹

/-- The divided powers of `1`: the sequence with `dpOne 0 = 1` and
`(n + 1) * dpOne (n + 1) = dpOne n`. -/
noncomputable def dpOne : ℕ → k
  | 0 => 1
  | n + 1 => invSucc k n * dpOne n

variable {k}

theorem succ_mul_invSucc (n : ℕ) : ((n : k) + 1) * invSucc k n = 1 :=
  (isUnit_succ k n).mul_val_inv

theorem succ_mul_dpOne (n : ℕ) : ((n : k) + 1) * dpOne k (n + 1) = dpOne k n := by
  rw [dpOne, ← mul_assoc, succ_mul_invSucc, one_mul]

@[simp] theorem invSucc_zero : invSucc k 0 = 1 := by
  simpa using succ_mul_invSucc (k := k) 0

@[simp] theorem dpOne_zero : dpOne k 0 = 1 := rfl

@[simp] theorem dpOne_one : dpOne k 1 = 1 := by simpa using succ_mul_dpOne (k := k) 0

theorem factorial_mul_dpOne (n : ℕ) : (n.factorial : k) * dpOne k n = 1 := by
  induction n with
  | zero => simp [dpOne]
  | succ n ih =>
    rw [Nat.factorial_succ]; push_cast
    linear_combination (n.factorial : k) * succ_mul_dpOne (k := k) n + ih

theorem eq_zero_of_mul_succ {x : k} {n : ℕ} (h : x * ((n : k) + 1) = 0) : x = 0 :=
  (isUnit_succ k n).mul_left_eq_zero.1 h

end Coefficients

section Series

variable {k : Type*} [CommRing k] [Algebra ℚ k]

variable (k) in
/-- `log (1 + X)`, cut after degree `N`. -/
noncomputable def logP (N : ℕ) : k[X] := ∑ i ∈ range N, C ((-1) ^ i * invSucc k i) * X ^ (i + 1)

variable (k) in
/-- `exp X`, cut after degree `N`. -/
noncomputable def expP (N : ℕ) : k[X] := ∑ i ∈ range (N + 1), C (dpOne k i) * X ^ i

theorem derivative_logP (N : ℕ) : (1 + (X : k[X])) * derivative (logP k N) = 1 - (-X) ^ N := by
  have : derivative (logP k N) = ∑ i ∈ range N, (-X : k[X]) ^ i := by
    rw [logP, derivative_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [derivative_C_mul, derivative_X_pow, ← mul_assoc, Nat.add_sub_cancel, ← C_mul]
    have : ((-1) ^ i * invSucc k i) * ((i + 1 : ℕ) : k) = (-1) ^ i := by
      push_cast; linear_combination (-1) ^ i * succ_mul_invSucc (k := k) i
    rw [this, neg_pow (X : k[X]), C_pow, C_neg, C_1]
  rw [this, ← mul_neg_geom_sum (-X : k[X]) N]; ring

theorem derivative_expP (N : ℕ) : derivative (expP k N) + C (dpOne k N) * X ^ N = expP k N := by
  induction N with
  | zero => simp [expP, dpOne]
  | succ N ih =>
    have e : expP k (N + 1) = expP k N + C (dpOne k (N + 1)) * X ^ (N + 1) := by
      rw [expP, sum_range_succ]; rfl
    have : dpOne k (N + 1) * ((N + 1 : ℕ) : k) = dpOne k N := by
      push_cast; rw [mul_comm]; exact succ_mul_dpOne N
    rw [e, derivative_add, derivative_C_mul, derivative_X_pow, ← mul_assoc, Nat.add_sub_cancel,
      ← C_mul, this, ih]

/-- A polynomial whose derivative vanishes to order `N` and with zero constant term vanishes to
order `N + 1`. -/
theorem X_pow_dvd_of_derivative {N : ℕ} {p : k[X]} (h0 : p.coeff 0 = 0) (h : X ^ N ∣ derivative p) :
    X ^ (N + 1) ∣ p := by
  rw [X_pow_dvd_iff] at h ⊢
  intro d hd
  cases d with
  | zero => exact h0
  | succ d =>
    have := h d (by omega)
    rw [coeff_derivative] at this
    exact eq_zero_of_mul_succ this

theorem X_dvd_logP (N : ℕ) : X ∣ logP k N :=
  dvd_sum fun i _ => Dvd.dvd.mul_left (dvd_pow_self X (by omega)) _

theorem X_dvd_expP_sub (N : ℕ) : X ∣ expP k N - 1 := by
  rw [expP, sum_range_succ']
  simpa [dpOne] using dvd_sum fun i _ => Dvd.dvd.mul_left (dvd_pow_self X (by omega)) _

/-- `exp (log (1 + X)) = 1 + X` up to degree `N`. -/
theorem exp_log (N : ℕ) : (X : k[X]) ^ (N + 1) ∣ (expP k N).comp (logP k N) - (1 + X) := by
  set D : k[X] := (expP k N).comp (logP k N) - (1 + X) with hD
  have h0 : D.coeff 0 = 0 := by
    have h1 : eval 0 (logP k N) = 0 := by
      rw [← coeff_zero_eq_eval_zero]; exact X_dvd_iff.1 (X_dvd_logP (k := k) N)
    have h2 : eval 0 (expP k N) = 1 := by
      have := X_dvd_iff.1 (X_dvd_expP_sub (k := k) N)
      rw [coeff_zero_eq_eval_zero, eval_sub, eval_one] at this
      exact sub_eq_zero.1 this
    rw [coeff_zero_eq_eval_zero, hD, eval_sub, eval_comp, h1, h2]; simp
  have hdvd : X ^ N ∣ (1 + X) * derivative D - D := by
    have h1 := congrArg (fun p => p.comp (logP k N)) (derivative_expP (k := k) N)
    simp only [add_comp, mul_comp, C_comp, pow_comp, X_comp] at h1
    have h2 := derivative_logP (k := k) N
    obtain ⟨c, hc⟩ : X ^ N ∣ logP k N ^ N := pow_dvd_pow_of_dvd (X_dvd_logP (k := k) N) N
    have e : derivative D = derivative (logP k N) * (derivative (expP k N)).comp (logP k N) - 1 := by
      rw [hD, derivative_sub, derivative_comp]; simp
    refine ⟨-C (dpOne k N) * c - (-1) ^ N * (derivative (expP k N)).comp (logP k N), ?_⟩
    have h3 : (-X : k[X]) ^ N = (-1) ^ N * X ^ N := neg_pow X N
    rw [e, hD]
    linear_combination (derivative (expP k N)).comp (logP k N) * h2 + h1 -
      C (dpOne k N) * hc - (derivative (expP k N)).comp (logP k N) * h3
  rw [X_pow_dvd_iff] at hdvd ⊢
  intro d hd
  induction d with
  | zero => exact h0
  | succ d ih =>
    have h := hdvd d (by omega)
    have hd0 := ih (by omega)
    have h1 : (X * derivative D).coeff d = 0 := by
      cases d with
      | zero => simp
      | succ d => rw [coeff_X_mul, coeff_derivative, hd0, zero_mul]
    rw [add_mul, one_mul, coeff_sub, coeff_add, h1, hd0, add_zero, sub_zero, coeff_derivative] at h
    exact eq_zero_of_mul_succ h

/-- `log (exp X) = X` up to degree `N`. -/
theorem log_exp (N : ℕ) : (X : k[X]) ^ (N + 1) ∣ (logP k N).comp (expP k N - 1) - X := by
  refine X_pow_dvd_of_derivative ?_ ?_
  · rw [coeff_sub, coeff_X_zero, sub_zero, coeff_zero_eq_eval_zero, eval_comp]
    have : eval 0 (expP k N - 1) = 0 := by
      rw [← coeff_zero_eq_eval_zero]; exact X_dvd_iff.1 (X_dvd_expP_sub N)
    rw [this, ← coeff_zero_eq_eval_zero]; exact X_dvd_iff.1 (X_dvd_logP (k := k) N)
  · have h1 := congrArg (fun p => p.comp (expP k N - 1)) (derivative_logP (k := k) N)
    simp only [mul_comp, add_comp, one_comp, X_comp, sub_comp, pow_comp, neg_comp] at h1
    have h2 := derivative_expP (k := k) N
    have h3 : X ^ N ∣ (-(expP k N - 1)) ^ N := pow_dvd_pow_of_dvd ((X_dvd_expP_sub N).neg_right) N
    rw [derivative_sub, derivative_comp, derivative_X, derivative_sub, derivative_one, sub_zero]
    obtain ⟨c, hc⟩ := h3
    refine ⟨-c - C (dpOne k N) * (derivative (logP k N)).comp (expP k N - 1), ?_⟩
    linear_combination h1 - hc + h2 * (derivative (logP k N)).comp (expP k N - 1)

end Series

section Twisted

variable {k R : Type*} [CommRing k] [Algebra ℚ k] [Ring R] [Algebra k R]

/-- The twisted commutator `m ↦ s m - m y`. -/
def tad (s y : R) : R →ₗ[k] R := LinearMap.mulLeft k s - LinearMap.mulRight k y

omit [Algebra ℚ k] in
@[simp] theorem tad_apply (s y m : R) : tad (k := k) s y m = s * m - m * y := rfl

variable (k) in
/-- `∑ (1 / (j + 1)!) ad ^ j m`, the first `M` terms. -/
noncomputable def tadSum (M : ℕ) (s y m : R) : R :=
  ∑ j ∈ range M, dpOne k (j + 1) • (tad (k := k) s y ^ j) m

variable (k) in
/-- The first `M` terms of the exponential series. -/
noncomputable def expSum (M : ℕ) (y : R) : R := ∑ n ∈ range M, dpOne k n • y ^ n

omit [Algebra ℚ k] in
variable (k) in
theorem pow_mul_eq (s y m : R) (n : ℕ) :
    s ^ n * m = ∑ j ∈ range (n + 1), (n.choose j) • ((tad (k := k) s y ^ j) m * y ^ (n - j)) := by
  have hc : Commute (tad (k := k) s y) (LinearMap.mulRight k y) := by
    refine Commute.sub_left ?_ (Commute.refl _)
    ext a; simp [mul_assoc]
  have h := hc.add_pow n
  have e : tad (k := k) s y + LinearMap.mulRight k y = LinearMap.mulLeft k s := by
    rw [tad, sub_add_cancel]
  rw [e, LinearMap.pow_mulLeft] at h
  have h' := LinearMap.congr_fun h m
  rw [LinearMap.mulLeft_apply] at h'
  rw [h', LinearMap.sum_apply]
  refine sum_congr rfl fun j _ => ?_
  rw [(hc.pow_pow j (n - j)).eq, LinearMap.pow_mulRight, ← nsmul_eq_mul', LinearMap.smul_apply]
  rfl

omit [Algebra ℚ k] in
variable (k) in
/-- The derivative of a power, for a derivation twisted by `σ`. -/
theorem twisted_pow (σ : R →+* R) (d : R →+ R) (h1 : d 1 = 0)
    (hd : ∀ a b, d (a * b) = d a * b + σ a * d b) (y : R) (n : ℕ) :
    d (y ^ n) = ∑ j ∈ range n,
      (n.choose (j + 1)) • ((tad (k := k) (σ y) y ^ j) (d y) * y ^ (n - 1 - j)) := by
  induction n with
  | zero => simpa using h1
  | succ n ih =>
    rw [pow_succ, hd, ih, map_pow, pow_mul_eq k (σ y) y, sum_mul, sum_range_succ, sum_range_succ,
      ← add_assoc, ← sum_add_distrib]
    congr 1
    · refine sum_congr rfl fun j hj => ?_
      have hj := mem_range.1 hj
      rw [Nat.choose_succ_succ, add_smul, add_comm, smul_mul_assoc, mul_assoc, ← pow_succ]
      congr 4; omega
    · simp

/-- The exact form of the derivative of the exponential, degree by degree. -/
theorem twisted_expSum (σ : R →+* R) (d : R →ₗ[k] R) (h1 : d 1 = 0)
    (hd : ∀ a b, d (a * b) = d a * b + σ a * d b) (y : R) (M : ℕ) :
    d (expSum k (M + 1) y) = ∑ n ∈ range M, ∑ p ∈ antidiagonal n,
      (dpOne k (p.1 + 1) • (tad (k := k) (σ y) y ^ p.1) (d y)) *
        (dpOne k p.2 • y ^ p.2) := by
  rw [expSum, map_sum, sum_range_succ', map_smul, pow_zero, h1, smul_zero, add_zero]
  refine sum_congr rfl fun n _ => ?_
  rw [Nat.sum_antidiagonal_eq_sum_range_succ_mk, map_smul]
  have := twisted_pow k σ d.toAddMonoidHom h1 hd y (n + 1)
  simp only [LinearMap.toAddMonoidHom_coe] at this
  rw [this, smul_sum]
  refine sum_congr rfl fun j hj => ?_
  have hj := mem_range.1 hj
  rw [smul_mul_smul_comm, Nat.add_sub_cancel, ← Nat.cast_smul_eq_nsmul k, smul_smul]
  congr 1
  have e := Nat.choose_mul_factorial_mul_factorial (by omega : j + 1 ≤ n + 1)
  rw [show n + 1 - (j + 1) = n - j by omega] at e
  have e' := congrArg (Nat.cast (R := k)) e
  push_cast at e'
  have h1 := factorial_mul_dpOne (k := k) (n + 1)
  have h2 := factorial_mul_dpOne (k := k) (j + 1)
  have h3 := factorial_mul_dpOne (k := k) (n - j)
  linear_combination dpOne k (j + 1) * dpOne k (n - j) * h1 +
    dpOne k (n + 1) * dpOne k (j + 1) * dpOne k (n - j) * e' -
    dpOne k (n + 1) * ((n + 1).choose (j + 1) : k) *
      ((n - j).factorial * dpOne k (n - j) * h2 + h3)

end Twisted

end TruncExpLog
