import Mathlib.RingTheory.Polynomial.Pochhammer
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.BringsSurface.TanhChartGroupLaw

/-!
# The Bethe-log integrand: its hypergeometric factor, its Lerch shift, and its chart variable

Jentschura–Mohr (arXiv quant-ph/0504001, eq. 4–6) write the hydrogen Bethe logarithm as
`ln k₀(n,l) = −(3/4) P.V.∫₀¹ dt [ … P_{nl}(t) … ]`, where `P_{nl}` is rational in `t` plus a rational
multiple of `Φ(n,t) = ₂F₁(1, −nt; 1 − nt; x²)` with `x = (1 − t)/(1 + t)`.
This file proves the algebraic facts about that integrand that need no physics input. Every
statement is over a commutative ring `R`; a quotient `1/c` is written as a named inverse `w` with
the hypothesis `c * w = 1`, so no field and no `field_simp` is used (ring-first, owner ruling
2026-12-07; owner card 2026-12-19 for this file).

* `asc_shift`, `hyp_one_coeff_cleared`: the coefficients of `₂F₁(1, b; b+1; ·)`, namely
  `(1)_k (b)_k / ((b+1)_k k!)`, equal `b/(b+k)` (denominators cleared), so `Φ` is a Lerch series
  `b · Σ_k z^k/(k+b)` with `b = −nt`, `z = x²`.
* `lerch_stage`: the Lerch functional equation `L(z,a) = 1/a + z·L(z,a+1)`, with `w k = 1/(k+a)`, exactly at every
  finite stage `N`; for the sums (`lerch_shift`) it is the archimedean step of
  `QOU.Transcendental.Observations.BetheLogSpectralChart.LerchShift`.
* `chart_ratio`, `chart_one_sub_sq`, `chart_nrm`: `x = (1−t)·s` with `(1+t)·s = 1` is the tanh-chart coordinate
  of `QOU.BringsSurface.TanhChart` with `(1+x)/(1−x) = 1/t`; the Pfaff factor `1 − x²` is the
  chart norm `(1+t)² − (1−t)² = 4t` over `(1+t)²`.
* `bound_gap`: the Lyman gaps `1 − 1/m² = (m−1)(m+1)/m²`, as `(1 − v²)·m² = (m−1)(m+1)` with `v·m = 1`.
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
variable {R : Type*} [CommRing R]

theorem asc_eval_one (n : ℕ) : (ascPochhammer R n).eval (1 : R) = (n.factorial : R) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [ascPochhammer_succ_eval, ih, Nat.factorial_succ]; push_cast; ring

/-- `(b)_n · (b + n) = b · (b+1)_n`. -/
theorem asc_shift (b : R) (n : ℕ) :
    (ascPochhammer R n).eval b * (b + n) = b * (ascPochhammer R n).eval (b + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [ascPochhammer_succ_eval, ascPochhammer_succ_eval]; push_cast
    calc (ascPochhammer R n).eval b * (b + n) * (b + (n + 1))
        = b * (ascPochhammer R n).eval (b + 1) * (b + (n + 1)) := by rw [ih]
      _ = b * ((ascPochhammer R n).eval (b + 1) * (b + 1 + n)) := by ring

/-- The `n`-th coefficient of `₂F₁(1, b; b+1; z)` is `b/(b+n)`, with denominators cleared:
`(1)_n (b)_n · (b+n) = b · ((b+1)_n · n!)`. -/
theorem hyp_one_coeff_cleared (b : R) (n : ℕ) :
    (ascPochhammer R n).eval 1 * (ascPochhammer R n).eval b * (b + n) =
      b * ((ascPochhammer R n).eval (b + 1) * (n.factorial : R)) := by
  rw [asc_eval_one, mul_assoc, asc_shift]; ring
end Hypergeometric

section Lerch
variable {R : Type*} [CommRing R]

/-- Lerch stage, with `w k` standing for `1/(k+a)`: `Σ_{k<N+1} z^k w_k = w_0 + z · Σ_{k<N} z^k w_{k+1}`.
Since `w_{k+1}` is the inverse of `k + (a+1)`, this is `L_{N+1}(z,a) = 1/a + z·L_N(z,a+1)`. -/
theorem lerch_stage (z : R) (w : ℕ → R) (N : ℕ) :
    ∑ k ∈ range (N + 1), z ^ k * w k = w 0 + z * ∑ k ∈ range N, z ^ k * w (k + 1) := by
  rw [sum_range_succ', mul_sum, add_comm]
  congr 1
  · simp
  · refine sum_congr rfl fun k _ => ?_
    ring

/-- The second equation of the Lerch system, at every stage: applying `(k + a)` termwise
(the action of `z d/dz + a` on `z^k`) turns the stage into the geometric stage,
`Σ_{k<N} (k+a) · z^k w_k = Σ_{k<N} z^k`, where `(k + a) w_k = 1`. -/
theorem lerch_euler_stage (z a : R) (w : ℕ → R) (N : ℕ) (hw : ∀ k : ℕ, ((k : R) + a) * w k = 1) :
    ∑ k ∈ range N, ((k : R) + a) * (z ^ k * w k) = ∑ k ∈ range N, z ^ k := by
  refine sum_congr rfl fun k _ => ?_
  linear_combination z ^ k * hw k
end Lerch

section Chart
variable {R : Type*} [CommRing R]

/-- `x = (1−t)·s` with `(1+t)·s = 1` is the tanh-chart coordinate: `t·(1+x) = 1 − x`,
i.e. `(1+x)/(1−x) = 1/t`. -/
theorem chart_ratio (t s : R) (hs : (1 + t) * s = 1) :
    t * (1 + (1 - t) * s) = 1 - (1 - t) * s := by
  linear_combination (1 - t) * hs

/-- The Pfaff factor `1 − x²` is `4t·s²`, i.e. `4t/(1+t)²`. -/
theorem chart_one_sub_sq (t s : R) (hs : (1 + t) * s = 1) :
    1 - ((1 - t) * s) ^ 2 = 4 * t * s ^ 2 := by
  linear_combination (-(1 + (1 + t) * s)) * hs
end Chart

/-- In the corpus chart (`eps = +1`, tanh law) the pair `(1−t, 1+t)` has norm `4t`. -/
theorem chart_nrm (t : Int) : QOU.BringsSurface.TanhChart.nrm 1 (1 - t, 1 + t) = 4 * t := by
  simp [QOU.BringsSurface.TanhChart.nrm]; ring

/-- Lyman gaps: `1 − 1/m² = (m−1)(m+1)/m²`, cleared: `(1 − v²)·m² = (m−1)(m+1)` when `v·m = 1`. -/
theorem bound_gap {R : Type*} [CommRing R] (m v : R) (hv : v * m = 1) :
    (1 - v ^ 2) * m ^ 2 = (m - 1) * (m + 1) := by
  linear_combination (-(v * m + 1)) * hv

section Digamma
variable {R : Type*} [CommRing R]

/-- The Lerch series at `z = 1`, cut at stage `N`: `H_N(a) = Σ_{k<N} w_k`, where `w_k = 1/(k+a)`. -/
def harmonicStage (w : ℕ → R) (N : ℕ) : R := ∑ k ∈ range N, w k

/-- The additive functional equation at every stage: `H_N(a) − H_N(a+1) = 1/a − 1/(a+N)`.
With `w_k = 1/(k+a)` the family for `a+1` is `k ↦ w_{k+1}`, so the statement is the telescoping
`H_N(w) − H_N(w ∘ succ) = w_0 − w_N`. In the limit (after the `ln N` regularisation, which is not
done here) it is `ψ(a+1) − ψ(a) = 1/a`, the logarithmic derivative of `Γ(a+1) = a Γ(a)`. -/
theorem harmonicStage_shift (w : ℕ → R) (N : ℕ) :
    harmonicStage w N - harmonicStage (fun k => w (k + 1)) N = w 0 - w N := by
  induction N with
  | zero => simp [harmonicStage]
  | succ N ih =>
    simp only [harmonicStage, sum_range_succ] at ih ⊢
    linear_combination ih

/-- The `z = 1` case of the Lerch stage `lerch_stage` is the same shift, read forwards. -/
theorem harmonicStage_succ (w : ℕ → R) (N : ℕ) :
    harmonicStage w (N + 1) = w 0 + harmonicStage (fun k => w (k + 1)) N := by
  have h := lerch_stage (1 : R) w N
  simp only [one_pow, one_mul] at h
  simpa only [harmonicStage] using h

/-- Logarithmic derivative of the Pochhammer product, exactly: if `(k + a) w_k = 1` for `k < N`,
then `(a)_N' = (a)_N · H_N(a)`. Since the Gauss stage of `Γ` is `N!/(a)_{N+1}`
(`QOU.Core.GammaStep`), `−H_{N+1}(a)` is its logarithmic derivative: the finite stage of
the digamma function, up to the `ln N` term (which is not taken here). -/
theorem ascPochhammer_logDeriv (a : R) (w : ℕ → R) (N : ℕ)
    (hw : ∀ k < N, ((k : R) + a) * w k = 1) :
    (Polynomial.derivative (ascPochhammer R N)).eval a =
      (ascPochhammer R N).eval a * harmonicStage w N := by
  induction N with
  | zero => simp [harmonicStage]
  | succ N ih =>
    have ih' := ih (fun k hk => hw k (Nat.lt_succ_of_lt hk))
    have hN := hw N (Nat.lt_succ_self N)
    rw [ascPochhammer_succ_right, Polynomial.derivative_mul]
    simp only [Polynomial.derivative_add, Polynomial.derivative_X,
      Polynomial.derivative_natCast, add_zero, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_X, Polynomial.eval_natCast, mul_one, ih',
      harmonicStage, sum_range_succ]
    linear_combination (-Polynomial.eval a (ascPochhammer R N)) * hN
end Digamma

end QOU.Observations.BetheLogSpectralChart
