import Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric
import Mathlib.Algebra.Polynomial.Derivative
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
* `lerch_stage`: the Lerch functional equation `L(z,a) = 1/a + z·L(z,a+1)`, exactly at every
  finite stage `N`; for the sums (`lerch_shift`) it is the archimedean step of
  `QOU.Transcendental.Observations.BetheLogSpectralChart.LerchShift`.
* `chart_ratio`, `chart_one_sub_sq`, `chart_nrm`: `x = (1−t)/(1+t)` is the tanh-chart coordinate
  of `QOU.BringsSurface.TanhChart` with `(1+x)/(1−x) = 1/t`; the Pfaff factor `1 − x²` is the
  chart norm `(1+t)² − (1−t)² = 4t` over `(1+t)²`.
* `bound_gap`: the Lyman gaps `1 − 1/m² = (m−1)(m+1)/m²`.
* `harmonicStage_shift`, `harmonicStage_succ`: at `z = 1` the Lerch shift becomes the additive
  equation `H_N(a) − H_N(a+1) = 1/a − 1/(a+N)` for `H_N(a) = Σ_{k<N} 1/(k+a)`, exactly.
* `ascPochhammer_logDeriv`: `(a)_N' = (a)_N · H_N(a)`. With the Gauss stage of `Γ` in
  `QOU.Core.GammaStep` this makes `H_N` the finite stage of the digamma function; the `ln N`
  regularisation that gives `ψ` itself is analytic and is not taken here.

The analytic statements live behind the transcendental boundary, one per module, under
`QOU.Transcendental.Observations.BetheLogSpectralChart`: `lerch_shift` (sums), `cayley_arctan`
(on the circular side, `(1 + k i)/(1 − k i) = exp(2 i arctan k)` for real `k`), `chart_on_circle`,
and `bound_gap_log` (`ln(1 − 1/m²) = ln(1 − 1/m) + ln(1 + 1/m)`).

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

/-- Lyman gaps: `1 − 1/m² = (m−1)(m+1)/m²`. -/
theorem bound_gap (m : ℝ) (hm : m ≠ 0) : 1 - 1 / m ^ 2 = (m - 1) * (m + 1) / m ^ 2 := by
  field_simp; ring

section Digamma
variable {K : Type*} [Field K]

/-- The Lerch series at `z = 1`, cut at stage `N`: `H_N(a) = Σ_{k<N} 1/(k+a)`. -/
def harmonicStage (a : K) (N : ℕ) : K := ∑ k ∈ range N, 1 / ((k : K) + a)

/-- The additive functional equation at every stage:
`H_N(a) − H_N(a+1) = 1/a − 1/(a+N)`. In the limit (after the `ln N` regularisation, which is
not done here) it is `ψ(a+1) − ψ(a) = 1/a`, the logarithmic derivative of `Γ(a+1) = a Γ(a)`. -/
theorem harmonicStage_shift (a : K) (N : ℕ) (ha : ∀ k : ℕ, (k : K) + a ≠ 0) :
    harmonicStage a N - harmonicStage (a + 1) N = 1 / a - 1 / (a + N) := by
  induction N with
  | zero => simp [harmonicStage]
  | succ N ih =>
    have hN := ha N
    have hN1 := ha (N + 1)
    have h0 : a ≠ 0 := by simpa using ha 0
    have e1 : ((N : K) + (a + 1)) = ((N + 1 : ℕ) : K) + a := by push_cast; ring
    have e2 : a + ((N + 1 : ℕ) : K) = ((N + 1 : ℕ) : K) + a := by ring
    simp only [harmonicStage, sum_range_succ] at ih ⊢
    rw [show (∑ k ∈ range N, 1 / ((k : K) + a) + 1 / ((N : K) + a)) -
        (∑ k ∈ range N, 1 / ((k : K) + (a + 1)) + 1 / ((N : K) + (a + 1))) =
        (∑ k ∈ range N, 1 / ((k : K) + a) - ∑ k ∈ range N, 1 / ((k : K) + (a + 1))) +
        (1 / ((N : K) + a) - 1 / ((N : K) + (a + 1))) by ring, ih, e1, e2]
    have hNa : a + (N : K) = (N : K) + a := by ring
    rw [hNa]
    ring

/-- The `z = 1` case of the Lerch stage `lerch_stage` is the same shift, read forwards. -/
theorem harmonicStage_succ (a : K) (N : ℕ) :
    harmonicStage a (N + 1) = 1 / a + harmonicStage (a + 1) N := by
  have h := lerch_stage (1 : K) a N
  simp only [one_pow, one_mul] at h
  simp only [harmonicStage, h]
  congr 1
  refine sum_congr rfl fun k _ => ?_
  ring_nf

/-- Logarithmic derivative of the Pochhammer product, exactly: if no `k + a` vanishes for
`k < N`, then `(a)_N' = (a)_N · H_N(a)`. Since the Gauss stage of `Γ` is `N!/(a)_{N+1}`
(`QOU.Core.GammaStep`), `−H_{N+1}(a)` is its logarithmic derivative: the finite stage of
the digamma function, up to the `ln N` term (which is not taken here). -/
theorem ascPochhammer_logDeriv (a : K) (N : ℕ) (hz : ∀ k < N, (k : K) + a ≠ 0) :
    (Polynomial.derivative (ascPochhammer K N)).eval a =
      (ascPochhammer K N).eval a * harmonicStage a N := by
  induction N with
  | zero => simp [harmonicStage]
  | succ N ih =>
    have ih' := ih (fun k hk => hz k (Nat.lt_succ_of_lt hk))
    have hN := hz N (Nat.lt_succ_self N)
    rw [ascPochhammer_succ_right, Polynomial.derivative_mul]
    simp only [Polynomial.derivative_add, Polynomial.derivative_X,
      Polynomial.derivative_natCast, add_zero, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_X, Polynomial.eval_natCast, mul_one, ih',
      harmonicStage, sum_range_succ]
    field_simp
    ring
end Digamma

end QOU.Observations.BetheLogSpectralChart
