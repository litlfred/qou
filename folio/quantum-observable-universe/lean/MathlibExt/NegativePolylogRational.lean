import Mathlib.NumberTheory.Bernoulli
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic

/-!
# Negative-index polylogarithms as rational functions, and `ζ(−k)` without analytic continuation

Thread "Restate RH inside QOU in Lean" (2026-12-04), step A of the algebraic RH map
(`folio/speculative-open-problems/riemann-hypothesis-framing`). Everything here is over an
arbitrary field `K` of characteristic zero, with formal power series only: no limits, no
`Real.pi`, no analytic continuation, no measured value.

**Human statement.**

1. *Rational polylogarithm.* For every `k`, the formal series `Li_{−k}(X) = Σ_{n ≥ 1} n^k X^n`
   satisfies `(1 − X)^{k+1} · Li_{−k}(X) = X · A_k(X)`, where `A_k` is the Eulerian numerator
   polynomial (`A_0 = 1`, `A_{k+1} = (1 + kX) A_k + X(1 − X) A_k'`). So `Li_{−k}` is the rational
   function `X A_k(X) / (1 − X)^{k+1}` (`negPolylog_rational`).
2. *The `h`-adic constant term.* Put `q = e^{−h}` (the formal series `expNeg`). The Laurent series
   `Li_{−k}(e^{−h})` has a pole of order `k + 1` at `h = 0`; multiplied by `h^{k+1}` it is the
   power series `tower k`, with `(1 − e^{−h})^{k+1} · tower k = h^{k+1} e^{−h} A_k(e^{−h})`
   (`tower_eulerian`). Its `h^{k+1}` coefficient, which is the `h⁰` coefficient of the Laurent
   series, is `(−1)^k B_{k+1}/(k+1)` with Mathlib's `bernoulli` (`tower_constTerm`). That number
   is Mathlib's value of `riemannZeta (−k)` (`riemannZeta_neg_nat_eq_bernoulli`); the bridge is
   `QOU.Transcendental.Zeta.NegativeIntegerAlgebraic`.
3. *Roots of unity.* For a primitive `N`-th root of unity `ζ`, the distribution relation
   `Σ_{a=1}^{N−1} Li_{−k}(ζ^a) = (N^{k+1} − 1) · (−1)^k B_{k+1}/(k+1)` evaluates the same number as
   a finite sum of values of a rational function at roots of unity. It is proved for `k = 0`
   (`distributionRelation_zero`); the general `k` is the named `Prop` `DistributionRelation`,
   the classical relation `Σ_{ζ^N = 1} Li_s(ζ) = N^{1−s} Li_s(1)` at `s = −k` (Lewin,
   *Polylogarithms and Associated Functions*, §7.1.2).

The point for the RH map: the value of `ζ` at every negative integer exists in `ℚ(q) ⊂ ℚ((h))`
and at roots of unity before any archimedean evaluation. Nothing here concerns the critical strip.
-/

namespace QOU.Infra.NegativePolylog

open PowerSeries

variable (K : Type*) [Field K] [CharZero K]

/-- The Eulerian numerator polynomial `A_k`: `A_0 = 1`,
`A_{k+1}(z) = (1 + k z) A_k(z) + z (1 − z) A_k'(z)`. For example `A_1 = 1` and `A_2 = 1 + z`. -/
noncomputable def eulerianNum : ℕ → Polynomial K
  | 0 => 1
  | k + 1 => (1 + Polynomial.C (k : K) * Polynomial.X) * eulerianNum k
      + Polynomial.X * (1 - Polynomial.X) * Polynomial.derivative (eulerianNum k)

/-- The negative-index polylogarithm as a formal power series:
`Li_{−k}(X) = Σ_{n ≥ 1} n^k X^n` (the `n = 0` coefficient is `0`). -/
noncomputable def negPolylog (k : ℕ) : K⟦X⟧ :=
  PowerSeries.mk fun n => if n = 0 then 0 else (n : K) ^ k

omit [CharZero K] in
/-- `Li_{−(k+1)} = X · d/dX Li_{−k}`: the operator `q d/dq` lowers the index by one. -/
theorem negPolylog_succ (k : ℕ) :
    negPolylog K (k + 1) = X * d⁄dX K (negPolylog K k) := by
  ext n
  cases n with
  | zero => simp [negPolylog]
  | succ m =>
    rw [coeff_succ_X_mul, coeff_derivative]
    simp [negPolylog, pow_succ]

omit [CharZero K] in
/-- **Rational form.** `(1 − X)^{k+1} · Σ_{n≥1} n^k X^n = X · A_k(X)` in `K⟦X⟧`, for every `k`. -/
theorem negPolylog_rational (k : ℕ) :
    (1 - X) ^ (k + 1) * negPolylog K k = X * ((eulerianNum K k : Polynomial K) : K⟦X⟧) := by
  induction k with
  | zero =>
    ext n
    rcases n with _ | _ | m
    · simp [negPolylog]
    · simp [negPolylog, sub_mul, eulerianNum]
    · simp [negPolylog, sub_mul, eulerianNum, coeff_X]
  | succ k ih =>
    have h := congrArg (d⁄dX K) ih
    simp only [Derivation.leibniz, Derivation.leibniz_pow, map_sub, Derivation.map_one_eq_zero,
      derivative_X, smul_eq_mul, nsmul_eq_mul, derivative_coe, Nat.add_sub_cancel,
      Nat.cast_add, Nat.cast_one] at h
    have hk : (((k : Polynomial K)) : K⟦X⟧) = (k : K⟦X⟧) := by
      rw [← Polynomial.coeToPowerSeries.ringHom_apply, map_natCast]
    rw [negPolylog_succ, eulerianNum]
    simp only [hk, Polynomial.coe_add, Polynomial.coe_mul, Polynomial.coe_X, Polynomial.coe_one,
      Polynomial.coe_sub, map_natCast]
    linear_combination (X * (1 - X)) * h + ((k : K⟦X⟧) + 1) * X * ih

/-- The formal series `e^{−h} = Σ (−h)^n / n!` (Mathlib `exp` composed with `h ↦ −h`). -/
noncomputable def expNeg : K⟦X⟧ := evalNegHom (exp K)

/-- `d/dh e^{−h} = −e^{−h}` for formal series. -/
theorem derivative_expNeg : d⁄dX K (expNeg K) = -expNeg K := by
  ext n
  simp only [expNeg, evalNegHom, coeff_derivative, coeff_rescale, coeff_exp, map_neg,
    one_div, Nat.factorial_succ, Nat.cast_mul, pow_succ]
  simp only [map_inv₀, map_mul, map_natCast, eq_ratCast, Nat.cast_succ]
  have h1 : ((n : K) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  have h2 : ((n.factorial : ℕ) : K) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero n
  field_simp
  push_cast
  ring

/-- The renormalised tower `G_k(h) = h^{k+1} · Li_{−k}(e^{−h})`, defined without Laurent
series: `G_0 = h/(e^h − 1)` (Mathlib `bernoulliPowerSeries`) and
`G_{k+1} = (k+1) G_k − h G_k'`, which is `h^{k+2} (−d/dh)(h^{−(k+1)} G_k)`. The identity
`tower_eulerian` shows it is `h^{k+1} e^{−h} A_k(e^{−h}) / (1 − e^{−h})^{k+1}`. -/
noncomputable def tower : ℕ → K⟦X⟧
  | 0 => bernoulliPowerSeries K
  | k + 1 => ((k : K⟦X⟧) + 1) * tower k - X * d⁄dX K (tower k)

/-- The coefficient of `h^m` in `G_k` is `∏_{j<k} (j + 1 − m)` times that of `G_0`. -/
theorem coeff_tower (k m : ℕ) :
    coeff m (tower K k) = (∏ j ∈ Finset.range k, ((j : K) + 1 - m)) * coeff m (tower K 0) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hX : coeff m (X * d⁄dX K (tower K k)) = (m : K) * coeff m (tower K k) := by
      rcases m with _ | m
      · simp
      · rw [coeff_succ_X_mul, coeff_derivative]; push_cast; ring
    have ht : tower K (k + 1) = ((k : K⟦X⟧) + 1) * tower K k - X * d⁄dX K (tower K k) := rfl
    rw [ht, map_sub, hX, Finset.prod_range_succ]
    have hc : coeff m (((k : K⟦X⟧) + 1) * tower K k) = ((k : K) + 1) * coeff m (tower K k) := by
      rw [show ((k : K⟦X⟧) + 1) = C ((k : K) + 1) by simp, coeff_C_mul]
    rw [hc, ih]
    ring

omit [CharZero K] in
/-- `∏_{j<k} (j + 1 − (k + 1)) = (−1)^k k!`. -/
theorem prod_shift (k : ℕ) :
    (∏ j ∈ Finset.range k, ((j : K) + 1 - ((k + 1 : ℕ) : K))) = (-1) ^ k * (k.factorial : K) := by
  have : ∀ j ∈ Finset.range k, ((j : K) + 1 - ((k + 1 : ℕ) : K)) =
      -((((k - 1 - j : ℕ) : K)) + 1) := by
    intro j hj
    have hj := Finset.mem_range.mp hj
    rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]
    push_cast; ring
  rw [Finset.prod_congr rfl this, Finset.prod_range_reflect (fun j => -(((j : ℕ) : K) + 1)) k]
  rw [Finset.prod_neg, Finset.card_range]
  congr 1
  rw [← Finset.prod_range_add_one_eq_factorial]
  push_cast; rfl

/-- **Constant term.** The `h⁰` coefficient of the Laurent series `Li_{−k}(e^{−h})`, that is
the `h^{k+1}` coefficient of `G_k`, is `(−1)^k B_{k+1}/(k+1)` (Mathlib `bernoulli`, `B_1 = −1/2`). -/
theorem tower_constTerm (k : ℕ) :
    coeff (k + 1) (tower K k) = (-1) ^ k * (bernoulli (k + 1) : K) / (k + 1) := by
  rw [coeff_tower, prod_shift]
  simp only [tower, bernoulliPowerSeries, coeff_mk, map_div₀, eq_ratCast, Rat.cast_natCast]
  rw [Nat.factorial_succ, Nat.cast_mul]
  have h1 : ((k : K) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero k
  have h2 : ((k.factorial : ℕ) : K) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero k
  push_cast
  field_simp

/-- **The tower is the rational polylog at `q = e^{−h}`.**
`(1 − e^{−h})^{k+1} · G_k(h) = h^{k+1} · e^{−h} · A_k(e^{−h})`, so
`G_k = h^{k+1} · (q A_k(q) / (1 − q)^{k+1})|_{q = e^{−h}}`. -/
theorem tower_eulerian (k : ℕ) :
    (1 - expNeg K) ^ (k + 1) * tower K k =
      X ^ (k + 1) * expNeg K * Polynomial.aeval (expNeg K) (eulerianNum K k) := by
  induction k with
  | zero =>
    have hB := bernoulliPowerSeries_mul_exp_sub_one K
    have hE : exp K * expNeg K = 1 := exp_mul_exp_neg_eq_one
    simp only [tower, eulerianNum, map_one, zero_add, pow_one, mul_one]
    linear_combination expNeg K * hB - bernoulliPowerSeries K * hE
  | succ k ih =>
    have h := congrArg (d⁄dX K) ih
    simp only [Derivation.leibniz, Derivation.leibniz_pow, map_sub, Derivation.map_one_eq_zero,
      derivative_X, smul_eq_mul, nsmul_eq_mul, Derivation.map_aeval, derivative_expNeg,
      Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one] at h
    have ht : tower K (k + 1) = ((k : K⟦X⟧) + 1) * tower K k - X * d⁄dX K (tower K k) := rfl
    rw [ht, eulerianNum]
    simp only [map_add, map_mul, map_sub, map_one, Polynomial.aeval_X,
      map_natCast]
    linear_combination (-(X * (1 - expNeg K))) * h
      + (((k : K⟦X⟧) + 1) * (1 - expNeg K) + ((k : K⟦X⟧) + 1) * X * expNeg K) * ih


/-- The value of the rational function `Li_{−k}(z) = z A_k(z)/(1 − z)^{k+1}` at `z ∈ K`. -/
noncomputable def negPolylogValue (k : ℕ) (z : K) : K :=
  z * (eulerianNum K k).eval z / (1 - z) ^ (k + 1)

/-- **Distribution relation at roots of unity (named `Prop`).** For every `N > 0` and every
primitive `N`-th root of unity `ζ ∈ K`,
`Σ_{a=1}^{N−1} Li_{−k}(ζ^a) = (N^{k+1} − 1) · (−1)^k B_{k+1}/(k+1)`.
Classical (Lewin §7.1.2); proved below for `k = 0`. -/
def DistributionRelation (k : ℕ) : Prop :=
  ∀ (N : ℕ) (ζ : K), 0 < N → IsPrimitiveRoot ζ N →
    ∑ a ∈ Finset.Ico 1 N, negPolylogValue K k (ζ ^ a) =
      ((N : K) ^ (k + 1) - 1) * ((-1) ^ k * (bernoulli (k + 1) : K) / (k + 1))

omit [CharZero K] in
/-- If `y x = 1` and `x ≠ 1` then `x/(1 − x) + y/(1 − y) = −1`. -/
theorem pair_sum {x y : K} (hxy : y * x = 1) (hx : x ≠ 1) :
    x / (1 - x) + y / (1 - y) = -1 := by
  have hx0 : x ≠ 0 := by rintro rfl; simp at hxy
  have hy : y = x⁻¹ := eq_inv_of_mul_eq_one_left hxy
  have h1 : (1 - x) ≠ 0 := sub_ne_zero.mpr (Ne.symm hx)
  have h2 : (x - 1) ≠ 0 := sub_ne_zero.mpr hx
  subst hy
  rw [show (1 : K) - x⁻¹ = (x - 1) / x by field_simp]
  field_simp
  ring

/-- **`k = 0`:** `Σ_{a=1}^{N−1} ζ^a/(1 − ζ^a) = −(N − 1)/2` for a primitive `N`-th root of unity,
which is `(N − 1) · ζ(0)`. Proof: pair `a` with `N − a`. -/
theorem distributionRelation_zero : DistributionRelation K 0 := by
  intro N ζ hN hζ
  simp only [negPolylogValue, eulerianNum, Polynomial.eval_one, mul_one, zero_add, pow_one,
    pow_zero, one_mul, bernoulli_one]
  set f : ℕ → K := fun a => ζ ^ a / (1 - ζ ^ a) with hf
  have hrefl : ∑ a ∈ Finset.Ico 1 N, f a = ∑ a ∈ Finset.Ico 1 N, f (N - a) := by
    refine Finset.sum_nbij' (fun a => N - a) (fun a => N - a) ?_ ?_ ?_ ?_ ?_
    · intro a ha; simp only [Finset.mem_Ico] at ha ⊢; omega
    · intro a ha; simp only [Finset.mem_Ico] at ha ⊢; omega
    · intro a ha; simp only [Finset.mem_Ico] at ha
      show N - (N - a) = a; omega
    · intro a ha; simp only [Finset.mem_Ico] at ha
      show N - (N - a) = a; omega
    · intro a ha
      simp only [Finset.mem_Ico] at ha
      show f a = f (N - (N - a))
      rw [Nat.sub_sub_self (by omega)]
  have hpair : ∀ a ∈ Finset.Ico 1 N, f a + f (N - a) = -1 := by
    intro a ha
    simp only [Finset.mem_Ico] at ha
    apply pair_sum
    · rw [pow_sub_mul_pow ζ (by omega : a ≤ N), hζ.pow_eq_one]
    · exact hζ.pow_ne_one_of_pos_of_lt (by omega) ha.2
  have h2 : 2 * ∑ a ∈ Finset.Ico 1 N, f a = -((N : K) - 1) := by
    rw [two_mul]
    nth_rewrite 2 [hrefl]
    rw [← Finset.sum_add_distrib, Finset.sum_congr rfl hpair, Finset.sum_const, Nat.card_Ico]
    rw [nsmul_eq_mul, Nat.cast_sub (by omega)]
    push_cast; ring
  have : ∑ a ∈ Finset.Ico 1 N, ζ ^ a / (1 - ζ ^ a) = ∑ a ∈ Finset.Ico 1 N, f a := rfl
  rw [this]
  push_cast
  linear_combination (1 / 2 : K) * h2

end QOU.Infra.NegativePolylog
