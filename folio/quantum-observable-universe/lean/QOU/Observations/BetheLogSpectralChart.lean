import Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric
import Mathlib.Analysis.SpecialFunctions.Complex.Arctan
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import QOU.BringsSurface.TanhChartGroupLaw

/-!
# The Bethe-log integrand: its hypergeometric factor, its Lerch shift, and its chart variable

Jentschura–Mohr (arXiv quant-ph/0504001, eq. 4–6) write the hydrogen Bethe logarithm as
`ln k₀(n,l) = −(3/4) P.V.∫₀¹ dt [ … P_{nl}(t) … ]`, where `P_{nl}` is rational in `t` plus a rational
multiple of `Φ(n,t) = ₂F₁(1, −nt; 1 − nt; x²)` with `x = (1 − t)/(1 + t)`.
This file proves the algebraic facts about that integrand that need no physics input:

* `hyp_one_coeff`: the coefficients of `₂F₁(1, b; b+1; ·)` are `b/(b+k)`, so `Φ` is a Lerch series
  `b · Σ_k z^k/(k+b)` with `b = −nt`, `z = x²`.
* `lerch_stage`, `lerch_shift`: the Lerch functional equation `L(z,a) = 1/a + z·L(z,a+1)`,
  exactly at every finite stage `N`, and for the sums.
* `chart_ratio`, `chart_one_sub_sq`, `chart_nrm`: `x = (1−t)/(1+t)` is the tanh-chart coordinate
  of `QOU.BringsSurface.TanhChart` with `(1+x)/(1−x) = 1/t`; the Pfaff factor `1 − x²` is the
  chart norm `(1+t)² − (1−t)² = 4t` over `(1+t)²`.
* `cayley_arctan`: on the circular side, `(1 + k i)/(1 − k i) = exp(2 i arctan k)` for real `k`.
* `bound_gap`, `bound_gap_log`: the Lyman gaps `1 − 1/m² = (m−1)(m+1)/m²`, so
  `ln(1 − 1/m²) = ln(1 − 1/m) + ln(1 + 1/m)`.

Scope: algebra only. Which regime of `t` is the continuum, and the Coulomb density itself, are not
proved here. No `sorry`, no axiom, no measured value.
-/

namespace QOU.Observations.BetheLogSpectralChart

open Finset

section Hypergeometric
variable {K : Type*} [Field K] [CharZero K]

omit [CharZero K] in
theorem asc_eval_one (n : ℕ) : (ascPochhammer K n).eval (1 : K) = (n.factorial : K) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [ascPochhammer_succ_eval, ih, Nat.factorial_succ]; push_cast; ring

/-- `(b)_n · (b + n) = b · (b+1)_n`. -/
theorem asc_shift (b : K) (n : ℕ) :
    (ascPochhammer K n).eval b * (b + n) = b * (ascPochhammer K n).eval (b + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [ascPochhammer_succ_eval, ascPochhammer_succ_eval]; push_cast
    calc (ascPochhammer K n).eval b * (b + n) * (b + (n + 1))
        = b * (ascPochhammer K n).eval (b + 1) * (b + (n + 1)) := by rw [ih]
      _ = b * ((ascPochhammer K n).eval (b + 1) * (b + 1 + n)) := by ring

/-- The `k`-th coefficient of `₂F₁(1, b; b+1; z)` is `b/(b+k)`. -/
theorem hyp_one_coeff (b : K) (n : ℕ) (hc : (ascPochhammer K n).eval (b + 1) ≠ 0)
    (hb : b + n ≠ 0) :
    ordinaryHypergeometricCoefficient (1 : K) b (b + 1) n = b / (b + n) := by
  have hf : ((n.factorial : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n)
  have hs := asc_shift b n
  simp only [ordinaryHypergeometricCoefficient, asc_eval_one]
  rw [eq_div_iff hb]
  field_simp
  linear_combination hs
end Hypergeometric

section Lerch
variable {K : Type*} [Field K]

/-- Lerch stage: `Σ_{k<N+1} z^k/(k+a) = 1/a + z · Σ_{k<N} z^k/(k+1+a)`, exactly. -/
theorem lerch_stage (z a : K) (N : ℕ) :
    ∑ k ∈ range (N + 1), z ^ k / (k + a) = 1 / a + z * ∑ k ∈ range N, z ^ k / (k + 1 + a) := by
  rw [sum_range_succ', mul_sum]
  simp only [pow_succ, Nat.cast_succ, pow_zero, Nat.cast_zero, zero_add]
  rw [add_comm]
  congr 1
  refine sum_congr rfl fun k _ => ?_
  ring
/-- The second equation of the Lerch system, at every stage: applying `(k + a)` termwise
(the action of `z d/dz + a` on `z^k`) turns the stage into the geometric stage,
`Σ_{k<N} (k+a) · z^k/(k+a) = Σ_{k<N} z^k`, whenever no `k + a` vanishes. -/
theorem lerch_euler_stage (z a : K) (N : ℕ) (ha : ∀ k : ℕ, (k : K) + a ≠ 0) :
    ∑ k ∈ range N, ((k : K) + a) * (z ^ k / (k + a)) = ∑ k ∈ range N, z ^ k := by
  refine sum_congr rfl fun k _ => ?_
  field_simp [ha k]
end Lerch

/-- Lerch functional equation for the sums: if `Σ z^k/(k+1+a)` has sum `S`,
then `Σ z^k/(k+a)` has sum `1/a + z S`. -/
theorem lerch_shift (z a S : ℂ) (h : HasSum (fun k : ℕ => z ^ k / (k + 1 + a)) S) :
    HasSum (fun k : ℕ => z ^ k / (k + a)) (1 / a + z * S) := by
  refine (hasSum_nat_add_iff' 1).mp ?_
  have e : (1 / a + z * S) - ∑ i ∈ range 1, z ^ i / ((i : ℂ) + a) = z * S := by simp
  rw [e]
  convert h.mul_left z using 1
  funext k; push_cast; ring

section Chart
variable {K : Type*} [Field K]

/-- `x = (1−t)/(1+t)` is the tanh-chart coordinate with `(1+x)/(1−x) = 1/t`. -/
theorem chart_ratio (t : K) (ht : t ≠ 0) (h1 : 1 + t ≠ 0) (h2 : (2 : K) ≠ 0) :
    (1 + (1 - t) / (1 + t)) / (1 - (1 - t) / (1 + t)) = 1 / t := by
  have h3 : 1 - (1 - t) / (1 + t) = 2 * t / (1 + t) := by field_simp; ring
  rw [h3]; field_simp; ring

/-- The Pfaff factor `1 − x²` is `4t/(1+t)²`. -/
theorem chart_one_sub_sq (t : K) (h1 : 1 + t ≠ 0) :
    1 - ((1 - t) / (1 + t)) ^ 2 = 4 * t / (1 + t) ^ 2 := by
  field_simp; ring
end Chart

/-- In the corpus chart (`eps = +1`, tanh law) the pair `(1−t, 1+t)` has norm `4t`. -/
theorem chart_nrm (t : Int) : QOU.BringsSurface.TanhChart.nrm 1 (1 - t, 1 + t) = 4 * t := by
  simp [QOU.BringsSurface.TanhChart.nrm]; ring

open Complex in
/-- Circular side: `(1 + k i)/(1 − k i) = exp(2 i arctan k)` for real `k`. -/
theorem cayley_arctan (k : ℝ) :
    (1 + (k : ℂ) * I) / (1 - (k : ℂ) * I) = exp (2 * (Real.arctan k : ℂ) * I) := by
  have hp : (1 + (k : ℂ) * I) ≠ 0 := by
    intro h; have := congrArg Complex.re h; simp at this
  have hm : (1 - (k : ℂ) * I) ≠ 0 := by
    intro h; have := congrArg Complex.re h; simp at this
  have hw : (1 + (k : ℂ) * I) / (1 - (k : ℂ) * I) ≠ 0 := div_ne_zero hp hm
  rw [ofReal_arctan, Complex.arctan]
  have : 2 * (-I / 2 * log ((1 + (k : ℂ) * I) / (1 - (k : ℂ) * I))) * I
      = log ((1 + (k : ℂ) * I) / (1 - (k : ℂ) * I)) := by
    ring_nf; rw [I_sq]; ring
  rw [this, exp_log hw]

open Complex in
/-- Above threshold `t = i s` is imaginary, and the chart coordinate `x = (1 − t)/(1 + t)` lies on
the unit circle: `x = exp(−2 i arctan s)`. -/
theorem chart_on_circle (s : ℝ) :
    (1 - (s : ℂ) * I) / (1 + (s : ℂ) * I) = exp (-(2 * (Real.arctan s : ℂ) * I)) := by
  have h := cayley_arctan (-s)
  simp only [ofReal_neg, Real.arctan_neg, neg_mul, sub_neg_eq_add] at h
  rw [show (1 : ℂ) + -((s : ℂ) * I) = 1 - (s : ℂ) * I by ring] at h
  rw [h]; congr 1; ring

/-- Lyman gaps: `1 − 1/m² = (m−1)(m+1)/m²`. -/
theorem bound_gap (m : ℝ) (hm : m ≠ 0) : 1 - 1 / m ^ 2 = (m - 1) * (m + 1) / m ^ 2 := by
  field_simp; ring

/-- `ln(1 − 1/m²) = ln(1 − 1/m) + ln(1 + 1/m)` for `m > 1`. -/
theorem bound_gap_log (m : ℝ) (hm : 1 < m) :
    Real.log (1 - 1 / m ^ 2) = Real.log (1 - 1 / m) + Real.log (1 + 1 / m) := by
  have m0 : (0 : ℝ) < m := by linarith
  have h1 : 1 - 1 / m ≠ 0 := by
    have : 1 / m < 1 := by rw [div_lt_one m0]; exact hm
    linarith
  have h2 : 1 + 1 / m ≠ 0 := by
    have : 0 < 1 / m := by positivity
    linarith
  rw [← Real.log_mul h1 h2]
  congr 1; field_simp; ring

end QOU.Observations.BetheLogSpectralChart
