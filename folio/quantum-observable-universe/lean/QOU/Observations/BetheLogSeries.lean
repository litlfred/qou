import Mathlib.Algebra.Field.GeomSum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace QOU.Observations.BetheLogSeries

/-- The substitution `y = (1-w)/(1+w)` turns the k-th term of the 1S Bethe-log series
(k = n + 2) into `K w^(2n+1) (1+w)^3 ((K+1) w^2 - (K-1)) / ((K-1) + (K+1) w)`. -/
theorem term_substitution {F : Type*} [Field F] (n : ℕ) (K w : F)
    (hw : 1 + w ≠ 0) (hd : (K - 1) + (K + 1) * w ≠ 0) (h2 : (2 : F) ≠ 0) :
    let y := (1 - w) / (1 + w)
    16 * K * (y - 1) ^ (2 * n + 1) * (y ^ 2 - 2 * K * y + 1)
        / ((y + 1) ^ (2 * n + 7) * (y - K)) * (2 / (1 + w) ^ 2)
      = K * w ^ (2 * n + 1) * (1 + w) ^ 3 * ((K + 1) * w ^ 2 - (K - 1))
        / ((K - 1) + (K + 1) * w) := by
  intro y
  have hy1 : y - 1 = -(2 * w) / (1 + w) := by simp only [y]; field_simp; ring
  have hy2 : y + 1 = 2 / (1 + w) := by simp only [y]; field_simp; ring
  have hyq : y ^ 2 - 2 * K * y + 1 = 2 * ((1 - K) + (1 + K) * w ^ 2) / (1 + w) ^ 2 := by
    simp only [y]; field_simp; ring
  have hyk : y - K = -((K - 1) + (K + 1) * w) / (1 + w) := by simp only [y]; field_simp; ring
  rw [hy1, hy2, hyq, hyk, div_pow, div_pow, neg_pow, mul_pow]
  have h2w : (2 : F) ^ (2 * n + 7) = 2 ^ (2 * n + 1) * 64 := by rw [show 2 * n + 7 = 2 * n + 1 + 6 by ring, pow_add]; norm_num
  have hw' : (1 + w) ^ (2 * n + 7) = (1 + w) ^ (2 * n + 1) * (1 + w) ^ 6 := by rw [← pow_add]
  have hneg : (-1 : F) ^ (2 * n + 1) = -1 := by rw [pow_succ, pow_mul]; simp
  rw [h2w, hw', hneg]
  have h2p : (2 : F) ^ (2 * n + 1) ≠ 0 := pow_ne_zero _ h2
  have hwp : (1 + w) ^ (2 * n + 1) ≠ 0 := pow_ne_zero _ hw
  have h64 : (64 : F) ≠ 0 := by
    have := pow_ne_zero 6 h2; norm_num at this; exact this
  have hd' : -(K - 1 + (K + 1) * w) ≠ 0 := neg_ne_zero.mpr hd
  field_simp
  ring

/-- Division with remainder: `(w^2 - a)/(w + a) = (w - a) + a(a-1)/(w + a)`. -/
theorem division_step {F : Type*} [Field F] (a w : F) (h : w + a ≠ 0) :
    (w ^ 2 - a) / (w + a) = (w - a) + a * (a - 1) / (w + a) := by
  field_simp; ring

/-- The geometric division that makes `∫₀¹ w^m/(w+a) dw` a polynomial in `a` plus
`(-a)^m ln((1+a)/a)`: `w^m = (w+a) Σ_{i<m} w^(m-1-i) (-a)^i + (-a)^m`. -/
theorem power_over_linear {R : Type*} [CommRing R] (m : ℕ) (a w : R) :
    w ^ m = (w + a) * (∑ i ∈ Finset.range m, w ^ i * (-a) ^ (m - 1 - i)) + (-a) ^ m := by
  have := (Commute.all w (-a)).geom_sum₂_mul m
  rw [sub_neg_eq_add] at this
  rw [mul_comm, this]; ring

/-! ### `r_N` for every `N` as a polynomial integral

Substituting `t = u/(1-u)` in `r_N = ½ ∫₀^∞ (4N/(1+t) − M_N(t)/t) dt` (prose, findings doc) gives
`r_N = 2 ∫₀¹ (N Σ_{i<2N-1} uⁱ − Σ_{j<N-1} C(N,j) C(N-1,j) u^{2j+1} (1-u)^{2N-3-2j}) du`, a polynomial
integral: the `j = N-1` term of `M_N` combines with `4N/(1+t)` into the geometric sum. Below,
`betaPoly` is the polynomial Beta integral and `rIntegral_eq_rClosed` proves the closed form
for every `N`. -/

open intervalIntegral in
theorem betaPoly (k : ℕ) : ∀ m : ℕ,
    ∫ u in (0:ℝ)..1, u ^ m * (1 - u) ^ k
      = (m.factorial * k.factorial : ℝ) / (m + k + 1).factorial := by
  induction k with
  | zero =>
    intro m
    simp only [pow_zero, mul_one, integral_pow, one_pow, zero_pow (Nat.succ_ne_zero m), Nat.factorial_zero, Nat.cast_one, add_zero]
    rw [Nat.factorial_succ]; push_cast
    have : (m.factorial : ℝ) ≠ 0 := by positivity
    field_simp
    norm_num
  | succ k ih =>
    intro m
    have hsplit : (fun u : ℝ => u ^ m * (1 - u) ^ (k + 1))
        = fun u => u ^ m * (1 - u) ^ k - u ^ (m + 1) * (1 - u) ^ k := by
      funext u; ring
    rw [hsplit, integral_sub (by apply Continuous.intervalIntegrable; fun_prop)
      (by apply Continuous.intervalIntegrable; fun_prop), ih m, ih (m + 1)]
    have e1 : m + 1 + k + 1 = (m + k + 1) + 1 := by ring
    have e2 : m + (k + 1) + 1 = (m + k + 1) + 1 := by ring
    rw [e1, e2, Nat.factorial_succ (m + k + 1), Nat.factorial_succ m, Nat.factorial_succ k]
    push_cast
    have h1 : ((m + k + 1).factorial : ℝ) ≠ 0 := by positivity
    have h2 : ((m + k + 1 : ℕ) : ℝ) + 1 ≠ 0 := by positivity
    field_simp
    push_cast
    ring



/-! ### The constant r_N of the nS series

The small-`y` Laplace limit is `M(t) = 4 t² Σ_{j<N} C(N,j) C(N-1,j) t^{2j} / (1+t)^{2N}` and
`r_N = ½ ∫₀^∞ (4N/(1+t) − M(t)/t) dt`. Expanding the numerator over `(1+t)^{2N}` and using
`∫₀^∞ t^m/(1+t)^{2N} dt = m! (2N−2−m)! / (2N−1)!` gives the finite closed form `rClosed`.
The beta-integral step itself is analysis and is not formalised here; `beta_coeff` is the
algebraic identity that turns the `4N/(1+t)` part into a harmonic number. -/

/-- `C(n,m) · m! · (n-1-m)! · (n-m) = n!` for `m < n`: so
`C(n,m) m! (n-1-m)! / n! = 1/(n-m)`, the step that makes `Σ_m C(2N-1,m) m!(2N-2-m)!/(2N-1)!`
equal to the harmonic number `H_{2N-1}`. -/
theorem beta_coeff (n m : ℕ) (h : m < n) :
    n.choose m * m.factorial * (n - 1 - m).factorial * (n - m) = n.factorial := by
  have hnm : n - m = (n - 1 - m) + 1 := by omega
  have key := Nat.choose_mul_factorial_mul_factorial h.le
  rw [hnm, Nat.factorial_succ] at key
  rw [hnm, ← key]; ring

/-- Closed form of the nS constant: `r_N = 2N H_{2N-1} − 2 Σ_{j ≤ N-2} C(N,j) C(N-1,j)
(2j+1)! (2N-3-2j)! / (2N-1)!`. -/
def rClosed (N : ℕ) : ℚ :=
  2 * N * ∑ i ∈ Finset.range (2 * N - 1), (1 : ℚ) / (i + 1)
    - 2 * ∑ j ∈ Finset.range (N - 1),
        ((N.choose j * (N - 1).choose j * (2 * j + 1).factorial * (2 * N - 3 - 2 * j).factorial : ℕ) : ℚ)
          / ((2 * N - 1).factorial : ℚ)

open intervalIntegral in
/-- The polynomial integrand of `r_N` after `t = u/(1-u)`. -/
noncomputable def rIntegrand (N : ℕ) (u : ℝ) : ℝ :=
  N * ∑ i ∈ Finset.range (2 * N - 1), u ^ i
    - ∑ j ∈ Finset.range (N - 1),
        ((N.choose j * (N - 1).choose j : ℕ) : ℝ) * (u ^ (2 * j + 1) * (1 - u) ^ (2 * N - 3 - 2 * j))

open intervalIntegral in
theorem rIntegral_eq_rClosed (N : ℕ) :
    2 * ∫ u in (0:ℝ)..1, rIntegrand N u = ((rClosed N : ℚ) : ℝ) := by
  unfold rIntegrand
  rw [integral_sub (by apply Continuous.intervalIntegrable; fun_prop)
      (by apply Continuous.intervalIntegrable; fun_prop),
    integral_const_mul, integral_finset_sum (fun i _ => by
      apply Continuous.intervalIntegrable; fun_prop),
    integral_finset_sum (fun j _ => by apply Continuous.intervalIntegrable; fun_prop)]
  simp_rw [integral_const_mul, integral_pow, betaPoly]
  unfold rClosed
  push_cast
  rw [mul_sub, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
  congr 1
  · refine Finset.sum_congr rfl fun i _ => ?_
    simp; ring
  · refine Finset.sum_congr rfl fun j hj => ?_
    have hj' : j < N - 1 := Finset.mem_range.mp hj
    have e : 2 * j + 1 + (2 * N - 3 - 2 * j) + 1 = 2 * N - 1 := by omega
    rw [e]; ring


theorem rClosed_one : rClosed 1 = 2 := by
  norm_num [rClosed, Finset.sum_range_succ, Nat.choose, Nat.factorial]
theorem rClosed_two : rClosed 2 = 7 := by
  norm_num [rClosed, Finset.sum_range_succ, Nat.choose, Nat.factorial]
theorem rClosed_three : rClosed 3 = 13 := by
  norm_num [rClosed, Finset.sum_range_succ, Nat.choose, Nat.factorial]
theorem rClosed_four : rClosed 4 = 59 / 3 := by
  norm_num [rClosed, Finset.sum_range_succ, Nat.choose, Nat.factorial]

/-! ### Term-by-term integration of the 1S series away from `y = 0`

For 1S, `f_k(y)/y = 16 k (1-y²) (1-y)^{2k-4} (y²-2ky+1) / ((1+y)^{2k+4} (k-y))` (checked equal to
the closed form in sympy for k = 2..6). With `k = n + 2` and `q = ((1-y)/(1+y))²` this is `f1S n`.
On `[ε, 1]` with `ε > 0` it is bounded by `32 (2n+6) ρⁿ`, `ρ = ((1-ε)/(1+ε))² < 1`, a summable
majorant, so the integral and the sum may be exchanged (`termwise_on_eps`). The `ε → 0` limit,
which produces the constant `2 + 4 ln 2`, is not proved here. -/

open MeasureTheory in
/-- `f_{n+2}(y)/y` for 1S, written with `q(y) = ((1-y)/(1+y))²`. -/
noncomputable def f1S (n : ℕ) (y : ℝ) : ℝ :=
  16 * ((n + 2) / (n + 2 - y)) * (1 - y ^ 2) * ((1 - y) / (1 + y)) ^ (2 * n)
    * (y ^ 2 - 2 * (n + 2) * y + 1) / (1 + y) ^ 8

open MeasureTheory in
lemma ratio_le {ε y : ℝ} (hε : 0 < ε) (hy : ε ≤ y) :
    (1 - y) / (1 + y) ≤ (1 - ε) / (1 + ε) := by
  rw [div_le_div_iff₀ (by linarith) (by linarith)]; nlinarith

lemma f1S_bound {ε y : ℝ} (hε : 0 < ε) (hy : y ∈ Set.Icc ε 1) (n : ℕ) :
    ‖f1S n y‖ ≤ 32 * (2 * (n : ℝ) + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n := by
  obtain ⟨h1, h2⟩ := hy
  have y0 : 0 ≤ y := by linarith
  have hr0 : 0 ≤ (1 - y) / (1 + y) := div_nonneg (by linarith) (by linarith)
  have hr : (1 - y) / (1 + y) ≤ (1 - ε) / (1 + ε) := ratio_le hε h1
  have hpow : ((1 - y) / (1 + y)) ^ (2 * n) ≤ (((1 - ε) / (1 + ε)) ^ 2) ^ n := by
    rw [← pow_mul]; exact pow_le_pow_left₀ hr0 hr _
  have hq0 : 0 ≤ ((1 - y) / (1 + y)) ^ (2 * n) := pow_nonneg hr0 _
  have hd : (n : ℝ) + 1 ≤ n + 2 - y := by linarith
  have hfrac0 : 0 ≤ ((n : ℝ) + 2) / (n + 2 - y) := div_nonneg (by positivity) (by linarith)
  have hfrac : ((n : ℝ) + 2) / (n + 2 - y) ≤ 2 := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  have hs0 : 0 ≤ 1 - y ^ 2 := by nlinarith
  have hs1 : 1 - y ^ 2 ≤ 1 := by nlinarith
  have hP : |y ^ 2 - 2 * ((n : ℝ) + 2) * y + 1| ≤ 2 * (n : ℝ) + 6 := by
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    rw [abs_le]; constructor <;> nlinarith
  have hden : 1 ≤ (1 + y) ^ 8 := one_le_pow₀ (by linarith)
  rw [Real.norm_eq_abs, f1S, abs_div, abs_of_pos (by positivity : (0:ℝ) < (1 + y) ^ 8)]
  rw [div_le_iff₀ (by positivity)]
  rw [abs_mul, abs_mul, abs_mul, abs_mul, abs_of_nonneg hfrac0, abs_of_nonneg hs0,
    abs_of_nonneg hq0, abs_of_pos (by norm_num : (0:ℝ) < 16)]
  have hρ0 : 0 ≤ (((1 - ε) / (1 + ε)) ^ 2) ^ n := by positivity
  calc 16 * (((n:ℝ) + 2) / (n + 2 - y)) * (1 - y ^ 2) * ((1 - y) / (1 + y)) ^ (2 * n)
        * |y ^ 2 - 2 * (n + 2) * y + 1|
      ≤ 16 * 2 * 1 * (((1 - ε) / (1 + ε)) ^ 2) ^ n * (2 * n + 6) := by gcongr
    _ ≤ 32 * (2 * n + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n * (1 + y) ^ 8 := by
        have : 0 ≤ 32 * (2 * (n:ℝ) + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n := by positivity
        nlinarith

lemma bound_summable {ε : ℝ} (hε : 0 < ε) :
    Summable fun n : ℕ => 32 * (2 * (n : ℝ) + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n := by
  set ρ := ((1 - ε) / (1 + ε)) ^ 2
  have hρ : ‖ρ‖ < 1 := by
    have habs : |(1 - ε) / (1 + ε)| < 1 := by
      rw [abs_lt, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]; constructor <;> linarith
    rw [Real.norm_eq_abs, abs_pow]
    calc |(1 - ε) / (1 + ε)| ^ 2 < 1 ^ 2 := by gcongr
      _ = 1 := one_pow _
  have h1 : Summable fun n : ℕ => (n : ℝ) * ρ ^ n := by
    simpa using summable_pow_mul_geometric_of_norm_lt_one 1 hρ
  have h2 : Summable fun n : ℕ => ρ ^ n := summable_geometric_of_norm_lt_one hρ
  have := (h1.mul_left 64).add (h2.mul_left 192)
  refine this.congr fun n => ?_
  ring

open MeasureTheory intervalIntegral in
/-- Term-by-term integration of the 1S series on `[ε, 1]` (`ε > 0`), `k ≥ 2`. -/
theorem termwise_on_eps {ε : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) :
    HasSum (fun n => ∫ y in ε..1, f1S n y) (∫ y in ε..1, ∑' n, f1S n y) := by
  have hsub : ∀ t ∈ Set.uIoc ε 1, t ∈ Set.Icc ε 1 := by
    intro t ht; rw [Set.uIoc_of_le hε1] at ht; exact ⟨ht.1.le, ht.2⟩
  have hmeas : ∀ n, Measurable (f1S n) := fun n => by unfold f1S; fun_prop
  refine intervalIntegral.hasSum_integral_of_dominated_convergence
    (fun n _ => 32 * (2 * (n : ℝ) + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n)
    (fun n => (hmeas n).aestronglyMeasurable)
    (fun n => Filter.Eventually.of_forall fun t ht => f1S_bound hε (hsub t ht) n)
    (Filter.Eventually.of_forall fun t _ => bound_summable hε)
    intervalIntegral.intervalIntegrable_const
    (Filter.Eventually.of_forall fun t ht =>
      (Summable.of_norm_bounded (bound_summable hε) (fun n => f1S_bound hε (hsub t ht) n)).hasSum)

/-! ### `I_k` for 1S as an exact integral (every `k`)

`J m a = ∫₀¹ wᵐ/(w+a) dw`, and `Ik_integral` evaluates `∫₀¹ wⁿ (1+w)³ (w²−a)/(w+a) dw` in closed form;
with `n = 2k−3`, `a = (k−1)/(k+1)` this is `I_k / k`, and `ln((1+a)/a) = ln(2k/(k−1))`. -/

/-- `J m a = Σ_{i<m} (−a)^{m−1−i}/(i+1) + (−a)^m ln((1+a)/a)`. -/
noncomputable def J (m : ℕ) (a : ℝ) : ℝ :=
  ∑ i ∈ Finset.range m, (-a) ^ (m - 1 - i) / (i + 1) + (-a) ^ m * Real.log ((1 + a) / a)

open intervalIntegral Real in
theorem inv_shift {a : ℝ} (ha : 0 < a) : ∫ w in (0:ℝ)..1, (w + a)⁻¹ = log ((1 + a) / a) := by
  rw [intervalIntegral.integral_comp_add_right (fun x => x⁻¹) a, zero_add,
    integral_inv_of_pos ha (by linarith)]

open intervalIntegral Real in
theorem pow_div_linear (m : ℕ) {a : ℝ} (ha : 0 < a) :
    ∫ w in (0:ℝ)..1, w ^ m / (w + a) = J m a := by
  have hpt : ∀ w ∈ Set.uIcc (0:ℝ) 1, w ^ m / (w + a)
      = ∑ i ∈ Finset.range m, w ^ i * (-a) ^ (m - 1 - i) + (-a) ^ m * (w + a)⁻¹ := by
    intro w hw
    rw [Set.uIcc_of_le zero_le_one] at hw
    have : w + a ≠ 0 := by linarith [hw.1]
    rw [power_over_linear m a w]; field_simp
  rw [integral_congr hpt, integral_add (by apply Continuous.intervalIntegrable; fun_prop)
    ((intervalIntegrable_inv (fun x hx => by
        rw [Set.uIcc_of_le zero_le_one] at hx; linarith [hx.1]) (by fun_prop)).const_mul _),
    integral_finset_sum (fun i _ => by apply Continuous.intervalIntegrable; fun_prop),
    integral_const_mul, inv_shift ha, J]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [integral_mul_const, integral_pow]; simp; ring


open intervalIntegral Real in
/-- The 1S series term in closed form: with `n = 2k − 3`, `a = (k−1)/(k+1)`,
`I_k = k · ∫₀¹ wⁿ (1+w)³ (w² − a)/(w + a) dw`. -/
theorem Ik_integral (n : ℕ) {a : ℝ} (ha : 0 < a) :
    ∫ w in (0:ℝ)..1, w ^ n * (1 + w) ^ 3 * (w ^ 2 - a) / (w + a)
      = ∑ j ∈ Finset.range 4, ((Nat.choose 3 j : ℕ) : ℝ) *
          (1 / ((n + j : ℕ) + 2 : ℝ) - a / ((n + j : ℕ) + 1 : ℝ) + a * (a - 1) * J (n + j) a) := by
  have hpt : ∀ w ∈ Set.uIcc (0:ℝ) 1, w ^ n * (1 + w) ^ 3 * (w ^ 2 - a) / (w + a)
      = ∑ j ∈ Finset.range 4, ((Nat.choose 3 j : ℕ) : ℝ) *
          (w ^ (n + j) * w - a * w ^ (n + j) + a * (a - 1) * (w ^ (n + j) / (w + a))) := by
    intro w hw
    rw [Set.uIcc_of_le zero_le_one] at hw
    have : w + a ≠ 0 := by linarith [hw.1]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, pow_add]
    norm_num [Nat.choose]
    field_simp; ring
  have hint : ∀ m : ℕ, IntervalIntegrable (fun x : ℝ => x ^ m / (x + a)) MeasureTheory.volume 0 1 :=
    fun m => ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by fun_prop)
      (fun x hx => by rw [Set.uIcc_of_le zero_le_one] at hx; linarith [hx.1]))
  rw [integral_congr hpt, integral_finset_sum (fun j _ => by
    apply IntervalIntegrable.const_mul
    exact ((Continuous.intervalIntegrable (by fun_prop) _ _).sub
      (Continuous.intervalIntegrable (by fun_prop) _ _)).add ((hint _).const_mul _))]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [integral_const_mul, integral_add ((Continuous.intervalIntegrable (by fun_prop) _ _).sub
      (Continuous.intervalIntegrable (by fun_prop) _ _)) ((hint _).const_mul _),
    integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    integral_const_mul, integral_const_mul, pow_div_linear _ ha]
  simp_rw [← pow_succ, integral_pow]
  congr 1
  simp only [one_pow, zero_pow (Nat.succ_ne_zero _), sub_zero]
  push_cast; ring

/-! ### Change of variables `y = (1−w)/(1+w)` and the closed form of `I_k` (1S, every `k`)

`g1S n` is `f_k(y)/y` for 1S with `k = n + 2` (the same function as `f1S n`, written without
`q`). `g1S_cov` is the substitution, and `I1S_closed` combines it with `Ik_integral`:
`I_k = ∫₀¹ f_k(y) dy/y` equals `k · Σ_{j≤3} C(3,j)[…]` with `a = (k−1)/(k+1)`. -/

open intervalIntegral in
/-- `f_k(y)/y` for 1S with `k = n + 2`. -/
noncomputable def g1S (n : ℕ) (y : ℝ) : ℝ :=
  16 * (n + 2) * (1 - y) ^ (2 * n + 1) * (y ^ 2 - 2 * (n + 2) * y + 1)
    / ((1 + y) ^ (2 * n + 7) * (n + 2 - y))

open intervalIntegral in
theorem g1S_cov (n : ℕ) :
    ∫ y in (0:ℝ)..1, g1S n y = (n + 2) * ∫ w in (0:ℝ)..1,
      w ^ (2 * n + 1) * (1 + w) ^ 3 * (w ^ 2 - (n + 1) / (n + 3)) / (w + (n + 1) / (n + 3)) := by
  set φ : ℝ → ℝ := fun w => (1 - w) / (1 + w)
  set φ' : ℝ → ℝ := fun w => -2 / (1 + w) ^ 2
  have hφ : ∀ x ∈ Set.uIcc (0:ℝ) 1, HasDerivAt φ (φ' x) x := by
    intro x hx
    rw [Set.uIcc_of_le zero_le_one] at hx
    have h1 : (1 + x) ≠ 0 := by linarith [hx.1]
    have := ((hasDerivAt_id x).const_sub 1).div ((hasDerivAt_id x).const_add 1) h1
    convert this using 1; simp [φ']; field_simp; ring
  have hφ' : ContinuousOn φ' (Set.uIcc 0 1) := by
    apply ContinuousOn.div continuousOn_const (by fun_prop)
    intro x hx; rw [Set.uIcc_of_le zero_le_one] at hx
    have : 0 < 1 + x := by linarith [hx.1]
    positivity
  have himg : φ '' Set.uIcc 0 1 ⊆ Set.Icc 0 1 := by
    rintro _ ⟨x, hx, rfl⟩
    rw [Set.uIcc_of_le zero_le_one] at hx
    have : 0 < 1 + x := by linarith [hx.1]
    constructor
    · exact div_nonneg (by linarith [hx.2]) this.le
    · rw [div_le_one this]; linarith [hx.1]
  have hG : ContinuousOn (g1S n) (φ '' Set.uIcc 0 1) := by
    refine ContinuousOn.mono ?_ himg
    unfold g1S
    apply ContinuousOn.div (by fun_prop) (by fun_prop)
    intro y hy
    have : 0 < 1 + y := by linarith [hy.1]
    have : 0 < (n : ℝ) + 2 - y := by have := hy.2; have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n; linarith
    positivity
  have hcov := integral_comp_mul_deriv' hφ hφ' hG
  have e0 : φ 0 = 1 := by simp [φ]
  have e1 : φ 1 = 0 := by simp [φ]
  rw [e0, e1] at hcov
  have hflip : ∫ y in (0:ℝ)..1, g1S n y = -∫ x in (0:ℝ)..1, (g1S n ∘ φ) x * φ' x := by
    rw [hcov, integral_symm]
  rw [hflip, ← integral_neg, ← integral_const_mul]
  apply integral_congr
  intro w hw
  rw [Set.uIcc_of_le zero_le_one] at hw
  have hw0 := hw.1
  have h1 : (1 + w) ≠ 0 := by linarith
  have h3 : ((n : ℝ) + 3) ≠ 0 := by positivity
  have hwa : w + (n + 1) / (n + 3) ≠ 0 := by
    have : 0 < ((n : ℝ) + 1) / (n + 3) := by positivity
    linarith
  have hy1 : 1 + (1 - w) / (1 + w) = 2 / (1 + w) := by field_simp; ring
  have hyK : (n : ℝ) + 2 - (1 - w) / (1 + w) = ((n + 1) + (n + 3) * w) / (1 + w) := by
    field_simp; ring
  have hm : 1 - (1 - w) / (1 + w) = 2 * w / (1 + w) := by field_simp; ring
  have hK : ((n : ℝ) + 1) + (n + 3) * w ≠ 0 := by positivity
  simp only [Function.comp, g1S, φ, φ', hy1, hyK, hm, div_pow, mul_pow]
  field_simp
  ring

/-- `I_k` for 1S in closed form, every `k = n + 2 ≥ 2`. -/
theorem I1S_closed (n : ℕ) :
    ∫ y in (0:ℝ)..1, g1S n y = (n + 2) * ∑ j ∈ Finset.range 4, ((Nat.choose 3 j : ℕ) : ℝ) *
      (1 / ((2 * n + 1 + j : ℕ) + 2 : ℝ) - ((n + 1) / (n + 3)) / ((2 * n + 1 + j : ℕ) + 1 : ℝ)
        + ((n + 1) / (n + 3)) * ((n + 1) / (n + 3) - 1) * J (2 * n + 1 + j) ((n + 1) / (n + 3))) := by
  rw [g1S_cov, Ik_integral (2 * n + 1) (by positivity)]

/-! ### The small-`y` Riemann sum in closed form

Near `y = 0` the 1S terms scale as `f_k(y)/y ≈ 16 e^{−4ky}(1 − 2ky)`, whose integral over `[0, ε]` is
`Gs(kε)/k`. The sum `Σ_k (2 − Gs(kε))/k` is exact: `−2 ln(1 − e^{−4ε}) − 8ε e^{−4ε}/(1 − e^{−4ε})`
(`riemann_sum_closed`), and it equals `−2 ln(4ε) − 2 + o(1)` (`riemann_sum_limit`). This is where the
constant `2 + 4 ln 2` of the 1S series comes from. The remaining step, that the true terms differ from
the scaled ones by a sum that vanishes as `ε → 0`, is not proved here. -/

open Real in
/-- `G(t) = 2 − 2e^{−4t} + 8t e^{−4t} = ∫₀ᵗ 16 e^{−4s}(1 − 2s) ds`, the scaled small-`y` mass. -/
noncomputable def Gs (t : ℝ) : ℝ := 2 - 2 * exp (-4 * t) + 8 * t * exp (-4 * t)

open Real in
theorem riemann_sum_closed {ε : ℝ} (hε : 0 < ε) :
    HasSum (fun n : ℕ => (2 - Gs ((n + 1) * ε)) / (n + 1))
      (-2 * log (1 - exp (-4 * ε)) - 8 * ε * (exp (-4 * ε) / (1 - exp (-4 * ε)))) := by
  set r := exp (-4 * ε) with hr
  have r0 : 0 ≤ r := (exp_pos _).le
  have r1 : r < 1 := by
    have := Real.exp_lt_exp.mpr (show -4 * ε < 0 by linarith); simpa [hr] using this
  have hlog := (hasSum_pow_div_log_of_abs_lt_one (by rw [abs_of_nonneg r0]; exact r1)).mul_left 2
  have hgeo := ((hasSum_geometric_of_lt_one r0 r1).mul_left r).mul_left (8 * ε)
  have := hlog.sub hgeo
  convert this using 1
  · funext n
    have hn : ((n : ℝ) + 1) ≠ 0 := by positivity
    have e : exp (-4 * ((n + 1) * ε)) = r ^ (n + 1) := by
      rw [hr, ← exp_nat_mul]; push_cast; ring_nf
    unfold Gs; rw [e]; field_simp; ring
  · have : 1 - r ≠ 0 := by linarith
    field_simp

open Real Filter Topology in
/-- `(1 − e^{−x})/x → 1` as `x → 0⁺`. -/
lemma one_sub_exp_div : Tendsto (fun x : ℝ => (1 - exp (-x)) / x) (𝓝[>] 0) (𝓝 1) := by
  have h : HasDerivAt (fun x : ℝ => exp (-x)) (exp (-0) * -1) 0 := (hasDerivAt_neg 0).exp
  have h2 := h.tendsto_slope_zero_right
  simp only [neg_zero, exp_zero, zero_add, one_mul, smul_eq_mul] at h2
  have h3 := h2.neg
  simp only [neg_neg] at h3
  refine h3.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  field_simp; ring

open Real Filter Topology in
/-- The closed-form Riemann sum behaves like `−2 ln(4ε) − 2` as `ε → 0⁺`. -/
theorem riemann_sum_limit :
    Tendsto (fun ε : ℝ => -2 * log (1 - exp (-4 * ε)) - 8 * ε * (exp (-4 * ε) / (1 - exp (-4 * ε)))
      + 2 * log (4 * ε)) (𝓝[>] 0) (𝓝 (-2)) := by
  have h4 : Tendsto (fun ε : ℝ => 4 * ε) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have : Tendsto (fun ε : ℝ => 4 * ε) (𝓝 0) (𝓝 (4 * 0)) := (continuous_mul_left 4).tendsto 0
      simpa using this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with ε hε
      show (0:ℝ) < 4 * ε; exact mul_pos (by norm_num) hε
  have hu : Tendsto (fun ε : ℝ => (1 - exp (-(4 * ε))) / (4 * ε)) (𝓝[>] 0) (𝓝 1) :=
    one_sub_exp_div.comp h4
  have he : Tendsto (fun ε : ℝ => exp (-4 * ε)) (𝓝[>] 0) (𝓝 1) := by
    have : Tendsto (fun ε : ℝ => exp (-4 * ε)) (𝓝 0) (𝓝 (exp (-4 * 0))) :=
      (continuous_exp.comp (continuous_mul_left (-4))).tendsto 0
    simpa using this.mono_left nhdsWithin_le_nhds
  have hlim : Tendsto (fun ε : ℝ => -2 * log ((1 - exp (-(4 * ε))) / (4 * ε))
      - 2 * exp (-4 * ε) * ((1 - exp (-(4 * ε))) / (4 * ε))⁻¹) (𝓝[>] 0) (𝓝 (-2)) := by
    have hl := (Real.continuousAt_log one_ne_zero).tendsto.comp hu
    have hi := hu.inv₀ one_ne_zero
    have := ((hl.const_mul (-2)).sub ((he.const_mul 2).mul hi))
    simpa using this
  refine hlim.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with ε hε
  have hε' : (0:ℝ) < ε := hε
  have hpos : 0 < 1 - exp (-(4 * ε)) := by
    have := Real.exp_lt_exp.mpr (show -(4 * ε) < 0 by linarith); simp at this ⊢; linarith
  have h4e : (0:ℝ) < 4 * ε := by linarith
  have hneg : -(4 * ε) = -4 * ε := by ring
  rw [hneg] at hpos ⊢
  rw [Real.log_div hpos.ne' h4e.ne']
  field_simp
  ring

/-! ### A comparison model in `q = ((1−y)/(1+y))²`

With `T(y) = (ln(1+y) − ln(1−y))/2` one has `q = e^{−4T}` and `T' = 1/(1−y²)`, so the term
`16 q^k (1 − 2kT)/(1 − y²)` is an exact derivative: its integral over `[0, ε]` is `Gs(k T(ε))/k`.
The Riemann sum above then appears with `T(ε)` in place of `ε`. -/

open Real in
/-- `T(y) = (ln(1+y) − ln(1−y))/2`, so `q = ((1−y)/(1+y))² = e^{−4T}` and `T' = 1/(1−y²)`. -/
noncomputable def T (y : ℝ) : ℝ := (log (1 + y) - log (1 - y)) / 2

open Real in
/-- The comparison term `16 q^k (1 − 2kT)/(1 − y²)`, written with `q^k = e^{−4kT}`. -/
noncomputable def psi (k : ℝ) (y : ℝ) : ℝ :=
  16 * exp (-4 * (k * T y)) * (1 - 2 * (k * T y)) / (1 - y ^ 2)

open Real in
lemma hasDerivAt_T {y : ℝ} (h1 : -1 < y) (h2 : y < 1) : HasDerivAt T (1 / (1 - y ^ 2)) y := by
  have a : HasDerivAt (fun y => log (1 + y)) (1 / (1 + y)) y := by
    have := ((hasDerivAt_id y).const_add 1).log (by simp; linarith)
    simpa using this
  have b : HasDerivAt (fun y => log (1 - y)) (-1 / (1 - y)) y := by
    have := ((hasDerivAt_id y).const_sub 1).log (by simp; linarith)
    simpa [div_eq_mul_inv] using this
  have := (a.sub b).div_const 2
  convert this using 1
  have : 1 + y ≠ 0 := by linarith
  have : 1 - y ≠ 0 := by linarith
  have : 1 - y ^ 2 ≠ 0 := by nlinarith
  field_simp; ring

open Real in
lemma hasDerivAt_Gs (t : ℝ) : HasDerivAt Gs (16 * exp (-4 * t) * (1 - 2 * t)) t := by
  have e : HasDerivAt (fun t => exp (-4 * t)) (exp (-4 * t) * (-4)) t := by
    have := ((hasDerivAt_id t).const_mul (-4)).exp; simpa using this
  have := ((e.const_mul 2).const_sub 2).add (((hasDerivAt_id t).const_mul 8).mul e)
  convert this using 1
  simp; ring

open Real intervalIntegral in
/-- `∫₀^ε psi_k = Gs(k T(ε))/k`: the comparison term integrates exactly. -/
theorem integral_psi {k ε : ℝ} (hk : 0 < k) (hε0 : 0 ≤ ε) (hε1 : ε < 1) :
    ∫ y in (0:ℝ)..ε, psi k y = Gs (k * T ε) / k := by
  have hT0 : T 0 = 0 := by simp [T]
  have hG0 : Gs 0 = 0 := by simp [Gs]
  have hderiv : ∀ y ∈ Set.uIcc 0 ε, HasDerivAt (fun y => Gs (k * T y) / k) (psi k y) y := by
    intro y hy
    rw [Set.uIcc_of_le hε0] at hy
    have h1 : -1 < y := by linarith [hy.1]
    have h2 : y < 1 := by linarith [hy.2]
    have := (((hasDerivAt_Gs (k * T y)).comp y ((hasDerivAt_T h1 h2).const_mul k))).div_const k
    convert this using 1
    have : 1 - y ^ 2 ≠ 0 := by nlinarith
    simp only [psi]; field_simp
  have hcont : ContinuousOn (psi k) (Set.uIcc 0 ε) := by
    intro y hy
    rw [Set.uIcc_of_le hε0] at hy
    have h1 : 0 < 1 + y := by linarith [hy.1]
    have h2 : 0 < 1 - y := by linarith [hy.2]
    have h3 : 1 - y ^ 2 ≠ 0 := by nlinarith
    apply ContinuousAt.continuousWithinAt
    unfold psi T
    fun_prop (disch := first | exact h1.ne' | exact h2.ne' | exact h3)
  rw [integral_eq_sub_of_hasDerivAt hderiv (hcont.intervalIntegrable), hT0]
  simp [hG0]

end QOU.Observations.BetheLogSeries
