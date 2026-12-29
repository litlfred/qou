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
   a finite sum of values of a rational function at roots of unity. This is the classical
   relation `Σ_{ζ^N = 1} Li_s(ζ) = N^{1−s} Li_s(1)` at `s = −k` (Lewin, *Polylogarithms and
   Associated Functions*, §7.1.2). It is proved for every `k` (`distributionRelation`), by the
   orthogonality `Σ_{a<N} ζ^{aj} = N·[N ∣ j]` that underlies relation (f) of Bost–Connes
   (Selecta Math. 1 (1995), Prop. 18) and an induction on `k` through `−d/dh`; the pairing proof
   of `k = 0` (`distributionRelation_zero`) is kept as a second proof of that case.

The point for the RH map: the value of `ζ` at every negative integer exists in `ℚ(q) ⊂ ℚ((h))`
and at roots of unity before any archimedean evaluation. Nothing here concerns the critical strip.
-/

namespace NegativePolylog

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
    negPolylog K (k + 1) = X * d⁄dX (negPolylog K k) := by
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
    have h := congrArg ((PowerSeries.derivative (R := K))) ih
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
theorem derivative_expNeg : d⁄dX (expNeg K) = -expNeg K := by
  ext n
  simp only [expNeg, evalNegHom, coeff_derivative, coeff_rescale, coeff_exp, map_neg,
    one_div, Nat.factorial_succ, Nat.cast_mul, pow_succ]
  simp only [map_inv₀, map_mul, map_natCast, eq_ratCast, Nat.cast_succ]
  have h1 : ((n : K) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  have h2 : ((n.factorial : ℕ) : K) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero n
  push_cast
  rw [mul_inv]
  linear_combination (-((-1 : K) ^ n * ((n.factorial : ℕ) : K)⁻¹)) * mul_inv_cancel₀ h1

/-- The renormalised tower `G_k(h) = h^{k+1} · Li_{−k}(e^{−h})`, defined without Laurent
series: `G_0 = h/(e^h − 1)` (Mathlib `bernoulliPowerSeries`) and
`G_{k+1} = (k+1) G_k − h G_k'`, which is `h^{k+2} (−d/dh)(h^{−(k+1)} G_k)`. The identity
`tower_eulerian` shows it is `h^{k+1} e^{−h} A_k(e^{−h}) / (1 − e^{−h})^{k+1}`. -/
noncomputable def tower : ℕ → K⟦X⟧
  | 0 => bernoulliPowerSeries K
  | k + 1 => ((k : K⟦X⟧) + 1) * tower k - X * d⁄dX (tower k)

/-- The coefficient of `h^m` in `G_k` is `∏_{j<k} (j + 1 − m)` times that of `G_0`. -/
theorem coeff_tower (k m : ℕ) :
    coeff m (tower K k) = (∏ j ∈ Finset.range k, ((j : K) + 1 - m)) * coeff m (tower K 0) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hX : coeff m (X * d⁄dX (tower K k)) = (m : K) * coeff m (tower K k) := by
      rcases m with _ | m
      · simp
      · rw [coeff_succ_X_mul, coeff_derivative]; push_cast; ring
    have ht : tower K (k + 1) = ((k : K⟦X⟧) + 1) * tower K k - X * d⁄dX (tower K k) := rfl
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
  simp only [div_eq_mul_inv, mul_inv]
  linear_combination ((-1 : K) ^ k * (bernoulli (k + 1) : K) * ((k : K) + 1)⁻¹)
    * mul_inv_cancel₀ h2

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
    have h := congrArg ((PowerSeries.derivative (R := K))) ih
    simp only [Derivation.leibniz, Derivation.leibniz_pow, map_sub, Derivation.map_one_eq_zero,
      derivative_X, smul_eq_mul, nsmul_eq_mul, Derivation.map_aeval, derivative_expNeg,
      Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one] at h
    have ht : tower K (k + 1) = ((k : K⟦X⟧) + 1) * tower K k - X * d⁄dX (tower K k) := rfl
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
Classical (Lewin §7.1.2); proved below for every `k` (`distributionRelation`). -/
def DistributionRelation (k : ℕ) : Prop :=
  ∀ (N : ℕ) (ζ : K), 0 < N → IsPrimitiveRoot ζ N →
    ∑ a ∈ Finset.Ico 1 N, negPolylogValue K k (ζ ^ a) =
      ((N : K) ^ (k + 1) - 1) * ((-1) ^ k * (bernoulli (k + 1) : K) / (k + 1))

omit [CharZero K] in
/-- If `y x = 1` and `x ≠ 1` then `x/(1 − x) + y/(1 − y) = −1`. -/
theorem pair_sum {x y : K} (hxy : y * x = 1) (hx : x ≠ 1) :
    x / (1 - x) + y / (1 - y) = -1 := by
  have h1 : (1 - x) ≠ 0 := sub_ne_zero.mpr (Ne.symm hx)
  have h1y : (1 - y) ≠ 0 := by
    intro h
    apply hx
    linear_combination hxy + x * h
  have e1 := mul_inv_cancel₀ h1
  have e2 := mul_inv_cancel₀ h1y
  simp only [div_eq_mul_inv]
  linear_combination (-1 - y * (1 - y)⁻¹) * e1 + (-x * y * (1 - x)⁻¹) * e2
    + (-y * (1 - x)⁻¹ * (1 - y)⁻¹ - (1 - x)⁻¹) * hxy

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

/-! ## The distribution relation for every `k` (Bost–Connes route)

The proof follows the orthogonality behind relation (f) of Bost–Connes, *Hecke algebras, type III
factors and phase transitions with spontaneous symmetry breaking in number theory*
(Selecta Math. 1 (1995)), Prop. 18: `μ_n e(γ) μ_n* = (1/n) Σ_{nδ=γ} e(δ)`. Read through a
character of `ℚ/ℤ` it is `Σ_{a<N} ζ^{a j} = N · [N ∣ j]`.

All of it lives in `K⟦h⟧` with `q = e^{−h}` (`expNeg`):

* `P_a = Σ_{j<N} (ζ^a q)^j` satisfies `(1 − ζ^a q) P_a = 1 − q^N` and `Σ_{a<N} P_a = N`
  (orthogonality). This is the `k = 0` case: `h Σ_{a=1}^{N−1} Li_0(ζ^a q) = G_0(Nh) − G_0(h)`.
* `Li_{−k}(ζ^a e^{−h})` for `1 ≤ a < N` is a genuine power series (`twistLi`), because
  `1 − ζ^a` is a unit; `−d/dh` raises `k` by one, and `h^{k+2}(−d/dh)(h^{−(k+1)}·)` is the
  recursion of `tower`. So `h^{k+1} Σ_{a=1}^{N−1} Li_{−k}(ζ^a e^{−h}) = G_k(Nh) − G_k(h)` for
  every `k`, by induction.
* The `h^{k+1}` coefficient of the left side is `Σ_{a=1}^{N−1} Li_{−k}(ζ^a)`, and that of the
  right side is `(N^{k+1} − 1)(−1)^k B_{k+1}/(k+1)` (`tower_constTerm`).
-/

section Distribution

/-- `y_z = z e^{−h}`. -/
noncomputable def twistExp (z : K) : K⟦X⟧ := C z * expNeg K

theorem constantCoeff_expNeg : constantCoeff (expNeg K) = 1 := by
  simp [expNeg, evalNegHom, ← coeff_zero_eq_constantCoeff, coeff_rescale]

theorem derivative_twistExp (z : K) : d⁄dX (twistExp K z) = -twistExp K z := by
  simp [twistExp, Derivation.leibniz, derivative_expNeg, derivative_C]

/-- `Li_{−k}(z e^{−h})` as a power series in `h`, for `z ≠ 1`:
`Li_0 = y/(1 − y)` with `y = z e^{−h}`, and `Li_{−(k+1)} = −d/dh Li_{−k}`. -/
noncomputable def twistLi (z : K) : ℕ → K⟦X⟧
  | 0 => twistExp K z * (1 - twistExp K z)⁻¹
  | k + 1 => -d⁄dX (twistLi z k)

theorem constantCoeff_one_sub_twistExp (z : K) :
    constantCoeff (1 - twistExp K z) = 1 - z := by
  simp [twistExp, constantCoeff_expNeg]

/-- **Rational form of the twisted polylog.** `(1 − y)^{k+1} Li_{−k}(y) = y A_k(y)`,
`y = z e^{−h}`, `z ≠ 1`. -/
theorem twistLi_eulerian (z : K) (hz : z ≠ 1) (k : ℕ) :
    (1 - twistExp K z) ^ (k + 1) * twistLi K z k =
      twistExp K z * Polynomial.aeval (twistExp K z) (eulerianNum K k) := by
  have hD : constantCoeff (1 - twistExp K z) ≠ 0 := by
    rw [constantCoeff_one_sub_twistExp]; exact sub_ne_zero.mpr (Ne.symm hz)
  induction k with
  | zero =>
    have hinv := PowerSeries.mul_inv_cancel _ hD
    simp only [twistLi, eulerianNum, map_one, zero_add, pow_one, mul_one]
    linear_combination twistExp K z * hinv
  | succ k ih =>
    have h := congrArg ((PowerSeries.derivative (R := K))) ih
    simp only [Derivation.leibniz, Derivation.leibniz_pow, map_sub, Derivation.map_one_eq_zero,
      derivative_twistExp, smul_eq_mul, nsmul_eq_mul, Derivation.map_aeval,
      Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one] at h
    have ht : twistLi K z (k + 1) = -d⁄dX (twistLi K z k) := rfl
    rw [ht, eulerianNum]
    simp only [map_add, map_mul, map_sub, map_one, Polynomial.aeval_X, map_natCast]
    linear_combination (-(1 - twistExp K z)) * h
      + (((k : K⟦X⟧) + 1) * twistExp K z) * ih

/-- The constant term of `Li_{−k}(z e^{−h})` is the value `Li_{−k}(z) = z A_k(z)/(1 − z)^{k+1}`. -/
theorem constantCoeff_twistLi (z : K) (hz : z ≠ 1) (k : ℕ) :
    constantCoeff (twistLi K z k) = negPolylogValue K k z := by
  have h := congrArg constantCoeff (twistLi_eulerian K z hz k)
  have hc : constantCoeff (twistExp K z) = z := by simp [twistExp, constantCoeff_expNeg]
  have hpoly : constantCoeff (Polynomial.aeval (twistExp K z) (eulerianNum K k)) =
      (eulerianNum K k).eval z := by
    have hcomp : (constantCoeff (R := K)).comp (algebraMap K K⟦X⟧) = RingHom.id K := by
      ext; simp
    rw [Polynomial.aeval_def, Polynomial.hom_eval₂, hcomp, hc]
    rfl
  simp only [map_mul, map_pow, constantCoeff_one_sub_twistExp, hc, hpoly] at h
  have h1 : (1 - z) ^ (k + 1) ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr (Ne.symm hz))
  rw [negPolylogValue, eq_div_iff h1, ← h]
  ring

omit [CharZero K] in
/-- `d/dh (G(c h)) = c · G'(c h)`. -/
theorem derivative_rescale (c : K) (f : K⟦X⟧) :
    d⁄dX (rescale c f) = C c * rescale c (d⁄dX f) := by
  ext n
  simp only [coeff_derivative, coeff_rescale, coeff_C_mul]
  ring

omit [CharZero K] in
/-- `h · d/dh` commutes with `h ↦ c h`. -/
theorem rescale_X_mul_derivative (c : K) (f : K⟦X⟧) :
    rescale c (X * d⁄dX f) = X * d⁄dX (rescale c f) := by
  rw [map_mul, rescale_X, derivative_rescale]
  ring

/-- `e^{−N h} = (e^{−h})^N`. -/
theorem rescale_expNeg (N : ℕ) : rescale (N : K) (expNeg K) = expNeg K ^ N := by
  simp only [expNeg, evalNegHom]
  rw [← map_pow, exp_pow_eq_rescale_exp, rescale_rescale, rescale_rescale, mul_comm]

variable {K}

omit [CharZero K] in
/-- **Orthogonality** (relation (f) of Bost–Connes through a character):
for a primitive `N`-th root of unity, `Σ_{a<N} Σ_{j<N} (ζ^a y)^j = N`. -/
theorem sum_geom_twist (N : ℕ) (ζ : K) (hN : 0 < N) (hζ : IsPrimitiveRoot ζ N) (y : K⟦X⟧) :
    ∑ a ∈ Finset.range N, ∑ j ∈ Finset.range N, (C (ζ ^ a) * y) ^ j = (N : K⟦X⟧) := by
  rw [Finset.sum_comm]
  have hj : ∀ j ∈ Finset.range N, ∑ a ∈ Finset.range N, (C (ζ ^ a) * y) ^ j =
      if j = 0 then (N : K⟦X⟧) else 0 := by
    intro j hj
    have hj := Finset.mem_range.mp hj
    simp_rw [mul_pow, ← map_pow, ← pow_mul, mul_comm _ j, pow_mul, ← Finset.sum_mul,
      ← map_sum]
    split_ifs with h0
    · subst h0; simp
    · have hne : ζ ^ j ≠ 1 := hζ.pow_ne_one_of_pos_of_lt h0 hj
      have hroot : (ζ ^ j) ^ N = 1 := by rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow]
      have : ∑ a ∈ Finset.range N, (ζ ^ j) ^ a = 0 := by
        have := mul_neg_geom_sum (ζ ^ j) N
        rw [hroot, sub_self] at this
        exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr (Ne.symm hne))
      rw [this, map_zero, zero_mul]
  rw [Finset.sum_congr rfl hj, Finset.sum_ite_eq' (Finset.range N) 0]
  simp [Finset.mem_range.mpr hN]

variable (K)

/-- `H_k = h^{k+1} Σ_{a=1}^{N−1} Li_{−k}(ζ^a e^{−h})`. -/
noncomputable def distSum (N : ℕ) (ζ : K) (k : ℕ) : K⟦X⟧ :=
  X ^ (k + 1) * ∑ a ∈ Finset.Ico 1 N, twistLi K (ζ ^ a) k

/-- **Base case `k = 0`.** `h Σ_{a=1}^{N−1} Li_0(ζ^a q) = G_0(Nh) − G_0(h)`, `q = e^{−h}`. -/
theorem distSum_zero (N : ℕ) (ζ : K) (hN : 0 < N) (hζ : IsPrimitiveRoot ζ N) :
    distSum K N ζ 0 = rescale (N : K) (tower K 0) - tower K 0 := by
  set E := expNeg K with hEdef
  -- `B (1 − q) = h q` and `B(Nh) (1 − q^N) = N h q^N`
  have hB : tower K 0 * (1 - E) = X * E := by
    have h1 := bernoulliPowerSeries_mul_exp_sub_one K
    have hE : exp K * E = 1 := exp_mul_exp_neg_eq_one
    simp only [tower]
    linear_combination E * h1 - bernoulliPowerSeries K * hE
  have hBN : rescale (N : K) (tower K 0) * (1 - E ^ N) = C (N : K) * X * E ^ N := by
    have := congrArg (rescale (N : K)) hB
    simpa [map_mul, map_sub, rescale_X, rescale_expNeg, hEdef, mul_assoc] using this
  -- geometric factors
  set P : ℕ → K⟦X⟧ := fun a => ∑ j ∈ Finset.range N, (C (ζ ^ a) * E) ^ j with hP
  have hPa : ∀ a, (1 - twistExp K (ζ ^ a)) * P a = 1 - E ^ N := by
    intro a
    have := mul_neg_geom_sum (C (ζ ^ a) * E) N
    rw [mul_pow, ← map_pow, ← pow_mul, mul_comm a N, pow_mul, hζ.pow_eq_one, one_pow, map_one,
      one_mul] at this
    simpa [twistExp, hP] using this
  have hsum : ∑ a ∈ Finset.range N, P a = (N : K⟦X⟧) := sum_geom_twist N ζ hN hζ E
  -- each twisted term times `1 − q^N`
  have hterm : ∀ a ∈ Finset.Ico 1 N,
      (1 - E ^ N) * twistLi K (ζ ^ a) 0 = P a - (1 - E ^ N) := by
    intro a ha
    have ha := Finset.mem_Ico.mp ha
    have hz : ζ ^ a ≠ 1 := hζ.pow_ne_one_of_pos_of_lt (by omega) ha.2
    have hD : constantCoeff (1 - twistExp K (ζ ^ a)) ≠ 0 := by
      rw [constantCoeff_one_sub_twistExp]; exact sub_ne_zero.mpr (Ne.symm hz)
    have hinv := PowerSeries.mul_inv_cancel _ hD
    simp only [twistLi]
    rw [← hPa a]
    linear_combination (twistExp K (ζ ^ a) * P a) * hinv
  have hP0 : P 0 * (1 - E) = 1 - E ^ N := by
    have := hPa 0; simp only [pow_zero, twistExp, map_one, one_mul] at this
    rw [mul_comm]; exact this
  have hsplit : ∑ a ∈ Finset.range N, P a = P 0 + ∑ a ∈ Finset.Ico 1 N, P a := by
    rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot hN]
  have hS : (1 - E ^ N) * ∑ a ∈ Finset.Ico 1 N, twistLi K (ζ ^ a) 0 =
      ∑ a ∈ Finset.Ico 1 N, P a - ((N : K⟦X⟧) - 1) * (1 - E ^ N) := by
    rw [Finset.mul_sum, Finset.sum_congr rfl hterm, Finset.sum_sub_distrib, Finset.sum_const,
      Nat.card_Ico, nsmul_eq_mul, Nat.cast_sub (by omega)]
    push_cast; ring
  -- cancel the nonzero factor `1 − q^N`
  have hne : (1 - E ^ N : K⟦X⟧) ≠ 0 := by
    intro h0
    have := congrArg (coeff 1) h0
    rw [← rescale_expNeg] at this
    simp [coeff_rescale, expNeg, evalNegHom, coeff_exp] at this
    exact (Nat.cast_ne_zero.mpr hN.ne') this
  apply mul_left_cancel₀ hne
  simp only [distSum, zero_add, pow_one]
  have hCN : C (N : K) = (N : K⟦X⟧) := map_natCast _ _
  rw [hCN] at hBN
  linear_combination X * hS + X * hsum - X * hsplit - hBN - tower K 0 * hP0 + P 0 * hB
    - X * hP0
/-- `h^{k+2}(−d/dh)(h^{−(k+1)} H) = (k+1) H − h H'`: the recursion of `tower`. -/
theorem distSum_succ (N : ℕ) (ζ : K) (k : ℕ) :
    distSum K N ζ (k + 1) = ((k : K⟦X⟧) + 1) * distSum K N ζ k - X * d⁄dX (distSum K N ζ k) := by
  have hT : ∑ a ∈ Finset.Ico 1 N, twistLi K (ζ ^ a) (k + 1) =
      -d⁄dX (∑ a ∈ Finset.Ico 1 N, twistLi K (ζ ^ a) k) := by
    rw [map_sum, ← Finset.sum_neg_distrib]; rfl
  simp only [distSum, hT, Derivation.leibniz, Derivation.leibniz_pow, derivative_X,
    smul_eq_mul, nsmul_eq_mul, Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
  ring

/-- `Δ_k = G_k(Nh) − G_k(h)` obeys the same recursion. -/
theorem rescale_tower_succ (c : K) (k : ℕ) :
    rescale c (tower K (k + 1)) =
      ((k : K⟦X⟧) + 1) * rescale c (tower K k) - X * d⁄dX (rescale c (tower K k)) := by
  have ht : tower K (k + 1) = ((k : K⟦X⟧) + 1) * tower K k - X * d⁄dX (tower K k) := rfl
  rw [ht, map_sub, map_mul, rescale_X_mul_derivative, map_add, map_natCast, map_one]

/-- **The tower identity.** For every `k`,
`h^{k+1} Σ_{a=1}^{N−1} Li_{−k}(ζ^a e^{−h}) = G_k(Nh) − G_k(h)`. -/
theorem distSum_eq (N : ℕ) (ζ : K) (hN : 0 < N) (hζ : IsPrimitiveRoot ζ N) (k : ℕ) :
    distSum K N ζ k = rescale (N : K) (tower K k) - tower K k := by
  induction k with
  | zero => exact distSum_zero K N ζ hN hζ
  | succ k ih =>
    rw [distSum_succ, ih, rescale_tower_succ]
    have ht : tower K (k + 1) = ((k : K⟦X⟧) + 1) * tower K k - X * d⁄dX (tower K k) := rfl
    rw [ht, map_sub]
    ring

/-- **Distribution relation, every `k`.** For a primitive `N`-th root of unity `ζ`,
`Σ_{a=1}^{N−1} Li_{−k}(ζ^a) = (N^{k+1} − 1) · (−1)^k B_{k+1}/(k+1)`. This discharges the
named `Prop` `DistributionRelation`. -/
theorem distributionRelation (k : ℕ) : DistributionRelation K k := by
  intro N ζ hN hζ
  have h := congrArg (coeff (k + 1)) (distSum_eq K N ζ hN hζ k)
  have hL : coeff (k + 1) (distSum K N ζ k) =
      ∑ a ∈ Finset.Ico 1 N, negPolylogValue K k (ζ ^ a) := by
    rw [distSum, show k + 1 = 0 + (k + 1) from (zero_add _).symm, coeff_X_pow_mul',
      if_pos le_rfl, Nat.sub_self, coeff_zero_eq_constantCoeff_apply, map_sum]
    refine Finset.sum_congr rfl fun a ha => ?_
    have ha := Finset.mem_Ico.mp ha
    exact constantCoeff_twistLi K _ (hζ.pow_ne_one_of_pos_of_lt (by omega) ha.2) k
  rw [hL, map_sub, coeff_rescale, tower_constTerm] at h
  rw [h]
  ring

end Distribution

end NegativePolylog
