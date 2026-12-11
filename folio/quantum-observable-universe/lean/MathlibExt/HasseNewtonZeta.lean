import Mathlib.NumberTheory.Bernoulli
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Ring.GeomSum

/-!
# Hasse's globally convergent series for `ζ`, at the negative integers, algebraically

Hasse (1930) and Sondow (1994) give a series for the Riemann zeta function that converges for
every `s ≠ 1`:

`(1 − 2^{1−s}) ζ(s) = Σ_{n ≥ 0} 2^{−n−1} Σ_{k=0}^{n} (−1)^k C(n,k) (k+1)^{−s}`.

The inner sums are `n`-th forward differences: the series expands `ζ` along the **Newton
filtration** `(1 − x)^n`, the classical (`q = 1`) shadow of Habiro's ideals `((q;q)_n)`.
At `s = −m` the inner sum `d(n, m) = Σ_k (−1)^k C(n,k) (k+1)^m` is an `n`-th difference of a
polynomial of degree `m`, so it vanishes for `n > m`: **the series truncates at level `m` of the
tower**, and `(1 − 2^{1+m}) ζ(−m)` is the finite sum `H(m) = Σ_{n ≤ m} 2^{−n−1} d(n, m)`.

This file proves both facts with no analysis, over `ℚ`, in the formal power series ring `ℚ⟦t⟧`.
The exponential generating function of `d(n, ·)` is `e^t (1 − e^t)^n`, which lies in the ideal
`(t^n)`: this is the Newton filtration made literal, and it gives `d_eq_zero_of_lt`. Summing
the geometric series `Σ 2^{−n−1} e^t (1 − e^t)^n` modulo `t^{m+1}` gives `e^t/(1 + e^t)`, whose
coefficients are Bernoulli numbers. No factorial is inverted: coefficient
identities are stated in the factorial-multiplied form `m! · coeff m f = …`, so the file is the
formal-series (pre-archimedean) layer of the divided-power programme: `hasse_value` says
`H(m) = (1 − 2^{m+1}) · (−B'_{m+1}/(m+1))`, with Mathlib's `bernoulli'`.

Mathlib's `riemannZeta_neg_nat_eq_bernoulli'` turns this into `(1 − 2^{1+m}) ζ(−m) = H(m)`;
that bridge lives in `QOU.Transcendental.Zeta.HasseNegativeIntegers`.

References: H. Hasse, *Ein Summierungsverfahren für die Riemannsche ζ-Reihe*, Math. Z. 32
(1930) 458–464; J. Sondow, *Analytic continuation of Riemann's zeta function and values at
negative integers via Euler's transformation of series*, Proc. AMS 120 (1994) 421–424.

Sorry-free and axiom-free.
-/

namespace HasseNewton

open PowerSeries Finset Nat

/-- The inner Hasse sum at `s = −m`: the `n`-th forward difference
`d(n, m) = Σ_{k=0}^{n} (−1)^k C(n,k) (k+1)^m`. -/
def d (n m : ℕ) : ℚ := ∑ k ∈ range (n + 1), (-1) ^ k * (n.choose k : ℚ) * ((k : ℚ) + 1) ^ m

/-- The truncated Hasse value `H(m) = Σ_{n=0}^{m} 2^{−n−1} d(n, m)`. -/
def H (m : ℕ) : ℚ := ∑ n ∈ range (m + 1), (1 / 2 : ℚ) ^ (n + 1) * d n m

local notation "E" => exp ℚ

local notation "P" => bernoulli'PowerSeries ℚ

/-- `e^t (1 − e^t)^n` expanded by the binomial theorem. -/
theorem E_mul_one_sub_E_pow (n : ℕ) :
    E * (1 - E) ^ n = ∑ k ∈ range (n + 1), C ((-1) ^ k * (n.choose k : ℚ)) * E ^ (k + 1) := by
  have h : (1 - E) = (-E) + 1 := by rw [neg_add_eq_sub]
  rw [h, add_pow, mul_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [one_pow, mul_one, map_mul, map_pow, map_neg, map_one, map_natCast, neg_pow (exp ℚ) k,
    pow_succ]
  ring

/-- **The exponential generating function of the Hasse differences**, in the factorial-multiplied
form (no factorial is inverted): `m! · coeff m (e^t (1 − e^t)^n) = d(n, m)`. -/
theorem factorial_mul_coeff_E_mul_one_sub_E_pow (n m : ℕ) :
    (m ! : ℚ) * coeff m (E * (1 - E) ^ n) = d n m := by
  have hm : (m ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos m).ne'
  rw [E_mul_one_sub_E_pow, map_sum, mul_sum, d]
  refine sum_congr rfl fun k _ => ?_
  rw [coeff_C_mul, exp_pow_eq_rescale_exp, coeff_rescale, coeff_exp]
  simp only [Nat.cast_add, Nat.cast_one, Algebra.algebraMap_self, RingHom.id_apply, one_div]
  linear_combination ((-1) ^ k * (n.choose k : ℚ) * ((k : ℚ) + 1) ^ m) * mul_inv_cancel₀ hm

/-- `e^t (1 − e^t)^n` lies in the ideal `(t^n)`. -/
theorem X_pow_dvd (n : ℕ) : (X : ℚ⟦X⟧) ^ n ∣ E * (1 - E) ^ n := by
  have h1 : (X : ℚ⟦X⟧) ∣ 1 - E := by
    rw [X_dvd_iff]; simp [constantCoeff_exp]
  exact Dvd.dvd.mul_left (pow_dvd_pow_of_dvd h1 n) _

/-- **Truncation at level `m`**: `d(n, m) = 0` for `n > m` (the `n`-th difference of a
polynomial of degree `m` vanishes). -/
theorem d_eq_zero_of_lt {n m : ℕ} (h : m < n) : d n m = 0 := by
  have := (X_pow_dvd_iff.1 (X_pow_dvd n)) m h
  rw [← factorial_mul_coeff_E_mul_one_sub_E_pow, this, mul_zero]

/-- The ratio `r = (1 − e^t)/2` of the Hasse geometric series. -/
noncomputable def r : ℚ⟦X⟧ := C (1 / 2 : ℚ) * (1 - E)

/-- Partial sums of the Hasse series as power series:
`S_N = Σ_{n ≤ N} 2^{−n−1} e^t (1 − e^t)^n = (1/2) e^t Σ_{n ≤ N} r^n`. -/
noncomputable def S (N : ℕ) : ℚ⟦X⟧ := ∑ n ∈ range (N + 1), C (1 / 2 : ℚ) * E * r ^ n

/-- The coefficients of the partial sums, factorial-multiplied:
`m! · coeff m S_N = Σ_{n ≤ N} 2^{−n−1} d(n, m)`. -/
theorem factorial_mul_coeff_S (N m : ℕ) :
    (m ! : ℚ) * coeff m (S N) = ∑ n ∈ range (N + 1), (1 / 2 : ℚ) ^ (n + 1) * d n m := by
  rw [S, map_sum, mul_sum]
  refine sum_congr rfl fun n _ => ?_
  have : C (1 / 2 : ℚ) * E * r ^ n = C ((1 / 2 : ℚ) ^ (n + 1)) * (E * (1 - E) ^ n) := by
    simp only [r, mul_pow, ← map_pow]
    rw [pow_succ, map_mul]
    ring
  rw [this, coeff_C_mul, ← factorial_mul_coeff_E_mul_one_sub_E_pow]
  ring

/-- **Telescoping**: `(1 + e^t) S_N = e^t (1 − r^{N+1})`. -/
theorem one_add_E_mul_S (N : ℕ) : (1 + E) * S N = E * (1 - r ^ (N + 1)) := by
  have h1 : (1 + E) * C (1 / 2 : ℚ) = 1 - r := by
    simp only [r]
    have : (C (1 / 2 : ℚ) : ℚ⟦X⟧) * 2 = 1 := by
      rw [← map_ofNat C 2, ← map_mul]; norm_num
    linear_combination this
  rw [S, mul_sum, ← mul_neg_geom_sum r (N + 1), mul_sum, mul_sum]
  refine sum_congr rfl fun n _ => ?_
  rw [← h1]
  ring

/-- The target values `(1 − 2^{m+1}) (−B'_{m+1}/(m+1))`. -/
noncomputable def target (m : ℕ) : ℚ := (1 - 2 ^ (m + 1)) * (-bernoulli' (m + 1) / (m + 1))

/-- The Hasse generating function, defined without inverting a factorial as the quotient of
`P(2t) − P(t)` (`P` Mathlib's `bernoulli'PowerSeries`, constant term `0`) by `t`. -/
noncomputable def G : ℚ⟦X⟧ := mk fun m => coeff (m + 1) (rescale (2 : ℚ) P - P)

theorem X_mul_G : X * G = rescale (2 : ℚ) P - P := by
  ext n
  cases n with
  | zero =>
    simp only [coeff_zero_X_mul, map_sub, coeff_rescale, pow_zero, one_mul, sub_self]
  | succ m =>
    rw [coeff_succ_X_mul, G, coeff_mk]

/-- `m! · coeff m G = (1 − 2^{m+1}) (−B'_{m+1}/(m+1))`. -/
theorem factorial_mul_coeff_G (m : ℕ) : (m ! : ℚ) * coeff m G = target m := by
  have hm : (m ! : ℚ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos m).ne'
  rw [G, coeff_mk, map_sub, coeff_rescale, bernoulli'PowerSeries, coeff_mk, target,
    Nat.factorial_succ]
  simp only [Algebra.algebraMap_self, RingHom.id_apply]
  push_cast
  simp only [div_eq_mul_inv, mul_inv]
  linear_combination
    ((2 : ℚ) ^ (m + 1) - 1) * bernoulli' (m + 1) * ((m : ℚ) + 1)⁻¹ * mul_inv_cancel₀ hm

theorem rescale_two_E : rescale (2 : ℚ) E = E ^ 2 := by
  rw [exp_pow_eq_rescale_exp, Nat.cast_ofNat]

/-- **The Hasse generating function is `e^t/(1 + e^t)`**: `(1 + e^t) G = e^t`. -/
theorem one_add_E_mul_G : (1 + E) * G = E := by
  have hP : P * (E - 1) = X * E := bernoulli'PowerSeries_mul_exp_sub_one ℚ
  have hP2 : rescale (2 : ℚ) P * (E ^ 2 - 1) = C (2 : ℚ) * X * E ^ 2 := by
    have := congrArg (rescale (2 : ℚ)) hP
    rwa [map_mul, map_sub, map_one, rescale_two_E, map_mul, rescale_X, rescale_two_E] at this
  have hC2 : (C (2 : ℚ) : ℚ⟦X⟧) = 2 := map_ofNat C 2
  have key : X * ((1 + E) * G - E) * (E - 1) = 0 := by
    have hXG := X_mul_G
    calc X * ((1 + E) * G - E) * (E - 1)
        = (1 + E) * (E - 1) * (X * G) - X * E * (E - 1) := by ring
      _ = (1 + E) * (E - 1) * (rescale (2 : ℚ) P - P) - X * E * (E - 1) := by rw [hXG]
      _ = rescale (2 : ℚ) P * (E ^ 2 - 1) - (1 + E) * (P * (E - 1)) - X * E * (E - 1) := by ring
      _ = 0 := by rw [hP2, hP, hC2]; ring
  have hX : (X : ℚ⟦X⟧) ≠ 0 := X_ne_zero
  have hE : E - 1 ≠ 0 := by
    intro h
    have := congrArg (coeff 1) h
    simp [coeff_exp] at this
  have := mul_eq_zero.1 key
  rcases this with h | h
  · rcases mul_eq_zero.1 h with h | h
    · exact absurd h hX
    · exact sub_eq_zero.1 h
  · exact absurd h hE

/-- **Hasse–Sondow at `s = −m`, algebraically**: the truncated Hasse sum equals
`(1 − 2^{m+1}) · (−B'_{m+1}/(m+1))`. -/
theorem hasse_value (m : ℕ) : H m = (1 - 2 ^ (m + 1)) * (-bernoulli' (m + 1) / (m + 1)) := by
  -- `(1 + e^t)(G − S_m) = e^t r^{m+1}` lies in `(t^{m+1})`, and `1 + e^t` is a unit.
  have hdiff : (1 + E) * (G - S m) = E * r ^ (m + 1) := by
    rw [mul_sub, one_add_E_mul_G, one_add_E_mul_S]; ring
  have hr : (X : ℚ⟦X⟧) ∣ r := by
    rw [X_dvd_iff, r, map_mul, map_sub, map_one, constantCoeff_exp]; simp
  have hdvd : (X : ℚ⟦X⟧) ^ (m + 1) ∣ (1 + E) * (G - S m) := by
    rw [hdiff]; exact Dvd.dvd.mul_left (pow_dvd_pow_of_dvd hr _) _
  have hu : IsUnit (1 + E) := by
    rw [isUnit_iff_constantCoeff, map_add, map_one, constantCoeff_exp]
    exact isUnit_iff_ne_zero.2 (by norm_num)
  rw [hu.dvd_mul_left] at hdvd
  have h0 := (X_pow_dvd_iff.1 hdvd) m (Nat.lt_succ_self m)
  rw [map_sub, sub_eq_zero] at h0
  rw [H, ← factorial_mul_coeff_S, ← h0, factorial_mul_coeff_G, target]

/-- Small values by computation: `H(0) = 1/2`, `H(1) = 1/4`. -/
theorem H_zero : H 0 = 1 / 2 := by simp [H, d]

theorem H_one : H 1 = 1 / 4 := by norm_num [H, d, sum_range_succ]

end HasseNewton
