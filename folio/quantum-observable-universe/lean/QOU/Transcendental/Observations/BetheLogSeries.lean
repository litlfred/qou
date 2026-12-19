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

/-! ### The comparison error tends to zero

With `q = ((1−y)/(1+y))²`, the 1S term is `g_k = 16 q^k k(1+y²−2ky)/((1−y²)³(k−y))`, and
`g_k − ψ_k = 16 q^k/(1−y²)·(R + 2k(T−y))` with `|R| ≤ 32(y/k + y² + ky³)` and `|T−y| ≤ 2y³`
for `0 ≤ y ≤ 1/2`. Since `1 − q ≥ y`, the geometric sums give `Σ_k |g_k − ψ_k| ≤ 2304` there, so
`Σ_k ∫₀^ε |g_k − ψ_k| ≤ 2304 ε`. -/

open Real Finset intervalIntegral

noncomputable def qq (y : ℝ) : ℝ := ((1 - y) / (1 + y)) ^ 2

theorem exp_T (k : ℕ) {y : ℝ} (h1 : -1 < y) (h2 : y < 1) :
    exp (-4 * ((k : ℝ) * T y)) = qq y ^ k := by
  have a : 0 < 1 + y := by linarith
  have b : 0 < 1 - y := by linarith
  have e : -4 * ((k : ℝ) * T y) = k * (2 * log ((1 - y) / (1 + y))) := by
    rw [log_div b.ne' a.ne']; unfold T; ring
  rw [e, Real.exp_nat_mul, show (2 : ℝ) * log ((1 - y) / (1 + y)) = (2 : ℕ) * log ((1 - y) / (1 + y))
    by norm_num, Real.exp_nat_mul, exp_log (div_pos b a)]
  rfl

theorem qq_bounds {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2) : 0 ≤ qq y ∧ y ≤ 1 - qq y := by
  have a : 0 < 1 + y := by linarith
  refine ⟨by unfold qq; positivity, ?_⟩
  have : 1 - qq y = 4 * y / (1 + y) ^ 2 := by unfold qq; field_simp; ring
  rw [this, le_div_iff₀ (by positivity)]
  have : (1 + y) ^ 2 ≤ 4 := by nlinarith
  nlinarith

theorem geom_part {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) (N : ℕ) :
    ∑ n ∈ range N, r ^ (n + 1) ≤ 1 / (1 - r) := by
  have hs : HasSum (fun n : ℕ => r ^ n) (1 - r)⁻¹ := hasSum_geometric_of_lt_one h0 h1
  calc ∑ n ∈ range N, r ^ (n + 1) ≤ ∑ n ∈ range N, r ^ n := by
        exact sum_le_sum fun n _ => pow_le_pow_of_le_one h0 h1.le (Nat.le_succ n)
    _ ≤ (1 - r)⁻¹ := sum_le_hasSum _ (fun i _ => pow_nonneg h0 i) hs
    _ = 1 / (1 - r) := by rw [one_div]

theorem arith_geom_part {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) (N : ℕ) :
    ∑ n ∈ range N, ((n : ℝ) + 1) * r ^ (n + 1) ≤ 1 / (1 - r) ^ 2 := by
  have hs : HasSum (fun n : ℕ => (n : ℝ) * r ^ n) (r / (1 - r) ^ 2) :=
    hasSum_coe_mul_geometric_of_norm_lt_one (by rw [Real.norm_eq_abs, abs_of_nonneg h0]; exact h1)
  have e : ∑ n ∈ range N, ((n : ℝ) + 1) * r ^ (n + 1) = ∑ m ∈ range (N + 1), (m : ℝ) * r ^ m := by
    rw [sum_range_succ']; simp
  rw [e]
  have hp : 0 < 1 - r := by linarith
  calc ∑ m ∈ range (N + 1), (m : ℝ) * r ^ m ≤ r / (1 - r) ^ 2 :=
        sum_le_hasSum _ (fun i _ => mul_nonneg (Nat.cast_nonneg i) (pow_nonneg h0 i)) hs
    _ ≤ 1 / (1 - r) ^ 2 := by gcongr

theorem weighted_sum_le {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2) (N : ℕ) :
    ∑ n ∈ range N, qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3) ≤ 3 := by
  rcases eq_or_lt_of_le hy0 with h | hy
  · subst h; simp
  obtain ⟨q0, hq⟩ := qq_bounds hy0 hy1
  have q1 : qq y < 1 := by linarith
  have hp : 0 < 1 - qq y := by linarith
  have e : ∑ n ∈ range N, qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3)
      = (y + y ^ 2) * ∑ n ∈ range N, qq y ^ (n + 1)
        + y ^ 3 * ∑ n ∈ range N, ((n : ℝ) + 1) * qq y ^ (n + 1) := by
    rw [mul_sum, mul_sum, ← sum_add_distrib]; congr 1; ext n; ring
  rw [e]
  have s1 := geom_part q0 q1 N
  have s2 := arith_geom_part q0 q1 N
  have b1 : 1 / (1 - qq y) ≤ 1 / y := one_div_le_one_div_of_le hy hq
  have b2 : 1 / (1 - qq y) ^ 2 ≤ 1 / y ^ 2 :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_left₀ hy0 hq 2)
  have t1 : (y + y ^ 2) * ∑ n ∈ range N, qq y ^ (n + 1) ≤ (y + y ^ 2) * (1 / y) :=
    mul_le_mul_of_nonneg_left (s1.trans b1) (by positivity)
  have t2 : y ^ 3 * ∑ n ∈ range N, ((n : ℝ) + 1) * qq y ^ (n + 1) ≤ y ^ 3 * (1 / y ^ 2) :=
    mul_le_mul_of_nonneg_left (s2.trans b2) (by positivity)
  have c1 : (y + y ^ 2) * (1 / y) = 1 + y := by field_simp
  have c2 : y ^ 3 * (1 / y ^ 2) = y := by field_simp
  linarith
theorem num_bound {k y : ℝ} (hk : 1 ≤ k) (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2) :
    |y + k * y ^ 2 - (4 * k ^ 2 + 2) * y ^ 3 + 3 * k * y ^ 4
    + (2 * k ^ 2 + 1) * y ^ 5 - 2 * k * y ^ 6|
      ≤ y + k * y ^ 2 + 9 * k ^ 2 * y ^ 3 := by
  have hk0 : 0 < k := by linarith
  -- monomial facts
  have y3 : 0 ≤ y ^ 3 := by positivity
  have e4 : y ^ 4 ≤ y ^ 3 / 2 := by
    have : y ^ 4 = y ^ 3 * y := by ring
    rw [this]; nlinarith
  have e5 : y ^ 5 ≤ y ^ 3 / 4 := by
    have : y ^ 5 = y ^ 3 * (y * y) := by ring
    rw [this]; nlinarith [mul_le_mul hy1 hy1 hy0 (by norm_num : (0:ℝ) ≤ 1/2)]
  have e6 : y ^ 6 ≤ y ^ 2 / 16 := by
    have : y ^ 6 = y ^ 2 * (y ^ 2 * y ^ 2) := by ring
    have h4 : y ^ 2 ≤ 1 / 4 := by nlinarith
    rw [this]; nlinarith [mul_le_mul h4 h4 (by positivity) (by norm_num : (0:ℝ) ≤ 1/4)]
  have p4 : 0 ≤ y ^ 4 := by positivity
  have p5 : 0 ≤ y ^ 5 := by positivity
  have p6 : 0 ≤ y ^ 6 := by positivity
  have k2 : 1 ≤ k ^ 2 := by nlinarith
  rw [abs_le]; constructor
  · nlinarith [mul_le_mul_of_nonneg_left e6 hk0.le, mul_nonneg hk0.le p4,
        mul_nonneg (by positivity : (0:ℝ) ≤ 2 * k ^ 2 + 1) p5,
        mul_nonneg (by nlinarith : (0:ℝ) ≤ 5 * k ^ 2 - 2) y3]
  · nlinarith [mul_le_mul_of_nonneg_left e4 hk0.le,
        mul_le_mul_of_nonneg_left e5 (by positivity : (0:ℝ) ≤ 2 * k ^ 2 + 1),
        mul_nonneg hk0.le p6, mul_nonneg hk0.le y3]

theorem bracket_bound {k y : ℝ} (hk : 1 ≤ k) (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2) :
    |k * (1 + y ^ 2 - 2 * k * y) / ((1 - y ^ 2) ^ 2 * (k - y)) - (1 - 2 * k * y)|
      ≤ 32 * (y / k + y ^ 2 + k * y ^ 3) := by
  have hk0 : 0 < k := by linarith
  have hky : k / 2 ≤ k - y := by linarith
  have hy2 : 3 / 4 ≤ 1 - y ^ 2 := by nlinarith
  have hy2' : 9 / 16 ≤ (1 - y ^ 2) ^ 2 := by nlinarith
  have hd : 9 * k / 32 ≤ (1 - y ^ 2) ^ 2 * (k - y) := by nlinarith
  have hdpos : 0 < (1 - y ^ 2) ^ 2 * (k - y) := by linarith
  set num := y + k * y ^ 2 - (4 * k ^ 2 + 2) * y ^ 3 + 3 * k * y ^ 4
    + (2 * k ^ 2 + 1) * y ^ 5 - 2 * k * y ^ 6 with hnum_def
  have hR : k * (1 + y ^ 2 - 2 * k * y) / ((1 - y ^ 2) ^ 2 * (k - y)) - (1 - 2 * k * y)
      = num / ((1 - y ^ 2) ^ 2 * (k - y)) := by
    rw [eq_div_iff hdpos.ne', sub_mul, div_mul_cancel₀ _ hdpos.ne']
    rw [hnum_def]; ring
  have hnum := num_bound hk hy0 hy1
  have y3 : 0 ≤ y ^ 3 := by positivity
  rw [hR, abs_div, abs_of_pos hdpos, div_le_iff₀ hdpos]
  have hb : 0 ≤ y / k + y ^ 2 + k * y ^ 3 := by positivity
  calc |num| ≤ y + k * y ^ 2 + 9 * k ^ 2 * y ^ 3 := hnum
    _ ≤ 32 * (y / k + y ^ 2 + k * y ^ 3) * (9 * k / 32) := by
        have : y = y / k * k := by field_simp
        nlinarith [mul_nonneg y3 hk0.le, mul_nonneg (mul_nonneg y3 hk0.le) hk0.le,
          mul_nonneg (div_nonneg hy0 hk0.le) hk0.le, mul_nonneg (div_nonneg hy0 hk0.le) (by linarith : (0:ℝ) ≤ k - 1)]
    _ ≤ 32 * (y / k + y ^ 2 + k * y ^ 3) * ((1 - y ^ 2) ^ 2 * (k - y)) := by
        gcongr
theorem abs_T_sub_le {y : ℝ} (h : |y| < 1) : |T y - y| ≤ |y| ^ 3 / (1 - |y|) := by
  have a := Real.abs_log_sub_add_sum_range_le h 2
  have b := Real.abs_log_sub_add_sum_range_le (x := -y) (by rwa [abs_neg]) 2
  simp only [sum_range_succ, sum_range_zero, abs_neg, sub_neg_eq_add] at a b
  norm_num at a b
  have e : T y - y = ((-y + y ^ 2 / 2 + log (1 + y)) - (y + y ^ 2 / 2 + log (1 - y))) / 2 := by
    unfold T; ring
  rw [e, abs_div, abs_two]
  have := abs_sub (-y + y ^ 2 / 2 + log (1 + y)) (y + y ^ 2 / 2 + log (1 - y))
  have hb : |-y + y ^ 2 / 2 + log (1 + y)| ≤ |y| ^ 3 / (1 - |y|) := by
    convert b using 2
  have ha : |y + y ^ 2 / 2 + log (1 - y)| ≤ |y| ^ 3 / (1 - |y|) := by
    convert a using 2
  linarith
noncomputable def gq (k : ℕ) (y : ℝ) : ℝ :=
  16 * qq y ^ k * k * (1 + y ^ 2 - 2 * k * y) / ((1 - y ^ 2) ^ 3 * (k - y))

theorem diff_bound (n : ℕ) {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2) :
    |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|
      ≤ 768 * (qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3)) := by
  set K : ℝ := ((n + 1 : ℕ) : ℝ) with hKdef
  have hK : 1 ≤ K := by rw [hKdef]; push_cast; linarith [(Nat.cast_nonneg n : (0:ℝ) ≤ n)]
  have hKn : K = (n : ℝ) + 1 := by rw [hKdef]; push_cast; ring
  have hy2 : 3 / 4 ≤ 1 - y ^ 2 := by nlinarith
  have hy2p : 0 < 1 - y ^ 2 := by linarith
  have hKy : 0 < K - y := by linarith
  have hq0 : 0 ≤ qq y := (qq_bounds hy0 hy1).1
  have hpsi : psi K y = 16 * qq y ^ (n + 1) * (1 - 2 * (K * T y)) / (1 - y ^ 2) := by
    unfold psi; rw [hKdef, exp_T (n + 1) (by linarith) (by linarith)]
  have hg : gq (n + 1) y = 16 * qq y ^ (n + 1) * K * (1 + y ^ 2 - 2 * K * y)
      / ((1 - y ^ 2) ^ 3 * (K - y)) := by unfold gq; rw [hKdef]
  set Rb := K * (1 + y ^ 2 - 2 * K * y) / ((1 - y ^ 2) ^ 2 * (K - y)) - (1 - 2 * K * y) with hRb
  have hid : gq (n + 1) y - psi K y
      = 16 * qq y ^ (n + 1) / (1 - y ^ 2) * (Rb + 2 * K * (T y - y)) := by
    rw [hg, hpsi, hRb]; field_simp; ring
  have hR := bracket_bound hK hy0 hy1
  have hT : |T y - y| ≤ 2 * y ^ 3 := by
    have h := abs_T_sub_le (y := y) (by rw [abs_of_nonneg hy0]; linarith)
    rw [abs_of_nonneg hy0] at h
    calc |T y - y| ≤ y ^ 3 / (1 - y) := h
      _ ≤ y ^ 3 / (1 / 2) := by gcongr; linarith
      _ = 2 * y ^ 3 := by ring
  have hinner : |Rb + 2 * K * (T y - y)| ≤ 36 * (y + y ^ 2 + K * y ^ 3) := by
    have hyK : y / K ≤ y := div_le_self hy0 hK
    calc |Rb + 2 * K * (T y - y)| ≤ |Rb| + |2 * K * (T y - y)| := abs_add_le _ _
      _ = |Rb| + 2 * K * |T y - y| := by
          rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2), abs_of_pos (by linarith : 0 < K)]
      _ ≤ 32 * (y / K + y ^ 2 + K * y ^ 3) + 2 * K * (2 * y ^ 3) := by
          gcongr
      _ ≤ 36 * (y + y ^ 2 + K * y ^ 3) := by nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ K) (pow_nonneg hy0 3)]
  have hfac : |16 * qq y ^ (n + 1) / (1 - y ^ 2)| ≤ 16 * qq y ^ (n + 1) * (4 / 3) := by
    rw [abs_of_nonneg (by positivity), div_le_iff₀ hy2p]
    have : 0 ≤ 16 * qq y ^ (n + 1) := by positivity
    nlinarith
  rw [hid, abs_mul, ← hKn]
  calc |16 * qq y ^ (n + 1) / (1 - y ^ 2)| * |Rb + 2 * K * (T y - y)|
      ≤ (16 * qq y ^ (n + 1) * (4 / 3)) * (36 * (y + y ^ 2 + K * y ^ 3)) :=
        mul_le_mul hfac hinner (abs_nonneg _) (by positivity)
    _ = 768 * (qq y ^ (n + 1) * (y + y ^ 2 + K * y ^ 3)) := by ring

theorem cont_diff (n : ℕ) {ε : ℝ} (hε0 : 0 ≤ ε) (hε1 : ε ≤ 1 / 2) :
    ContinuousOn (fun y => |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|) (Set.uIcc 0 ε) := by
  intro y hy
  rw [Set.uIcc_of_le hε0] at hy
  have h1 : 0 < 1 + y := by linarith [hy.1]
  have h2 : 0 < 1 - y := by linarith [hy.2]
  have h3 : 1 - y ^ 2 ≠ 0 := by nlinarith [hy.1, hy.2]
  have h4 : (1 - y ^ 2) ^ 3 * (((n + 1 : ℕ) : ℝ) - y) ≠ 0 := by
    apply mul_ne_zero (pow_ne_zero _ h3)
    push_cast; linarith [hy.2, (Nat.cast_nonneg n : (0:ℝ) ≤ n)]
  apply ContinuousAt.continuousWithinAt
  unfold gq psi qq T
  fun_prop (disch := first | exact h1.ne' | exact h2.ne' | exact h3 | exact h4)

theorem sum_integral_le {ε : ℝ} (hε0 : 0 ≤ ε) (hε1 : ε ≤ 1 / 2) (N : ℕ) :
    ∑ n ∈ range N, ∫ y in (0:ℝ)..ε, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y| ≤ 2304 * ε := by
  rw [← integral_finset_sum (fun n _ => (cont_diff n hε0 hε1).intervalIntegrable)]
  have hc : ContinuousOn (fun y => ∑ n ∈ range N, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|)
      (Set.uIcc 0 ε) := continuousOn_finset_sum _ (fun n _ => cont_diff n hε0 hε1)
  calc ∫ y in (0:ℝ)..ε, ∑ n ∈ range N, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|
      ≤ ∫ y in (0:ℝ)..ε, (2304 : ℝ) := by
        apply integral_mono_on hε0 hc.intervalIntegrable intervalIntegral.intervalIntegrable_const
        intro y hy
        calc ∑ n ∈ range N, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|
            ≤ ∑ n ∈ range N, 768 * (qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3)) :=
              sum_le_sum fun n _ => diff_bound n hy.1 (hy.2.trans hε1)
          _ = 768 * ∑ n ∈ range N, qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3) := by
              rw [mul_sum]
          _ ≤ 768 * 3 := by gcongr; exact weighted_sum_le hy.1 (hy.2.trans hε1) N
          _ = 2304 := by norm_num
    _ = 2304 * ε := by simp; ring

open Filter Topology in
/-- The comparison error `Σ_k ∫₀^ε (g_k − ψ_k)` is summable and tends to `0` as `ε → 0⁺`. -/
theorem error_tendsto_zero :
    Tendsto (fun ε => ∑' n : ℕ, ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y))
      (𝓝[>] 0) (𝓝 0) := by
  have hb : ∀ᶠ ε in 𝓝[>] (0:ℝ),
      ‖∑' n : ℕ, ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y)‖ ≤ 2304 * ε := by
    filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < 1 / 2 by norm_num)] with ε hε
    have h0 : 0 ≤ ε := hε.1.le
    have h1 : ε ≤ 1 / 2 := hε.2.le
    have hnn : ∀ n : ℕ, 0 ≤ ∫ y in (0:ℝ)..ε, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y| :=
      fun n => integral_nonneg h0 (fun y _ => abs_nonneg _)
    have hs := summable_of_sum_range_le hnn (sum_integral_le h0 h1)
    calc ‖∑' n : ℕ, ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y)‖
        ≤ ∑' n : ℕ, ∫ y in (0:ℝ)..ε, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y| :=
          tsum_of_norm_bounded hs.hasSum (fun n => by
            rw [Real.norm_eq_abs]; exact abs_integral_le_integral_abs h0)
      _ ≤ 2304 * ε := tsum_le_of_sum_range_le hnn (sum_integral_le h0 h1)
  have ht : Tendsto (fun ε : ℝ => 2304 * ε) (𝓝[>] 0) (𝓝 0) := by
    have : Tendsto (fun ε : ℝ => 2304 * ε) (𝓝 0) (𝓝 (2304 * 0)) :=
      (continuous_const.mul continuous_id).tendsto 0
    simpa using this.mono_left nhdsWithin_le_nhds
  exact squeeze_zero_norm' hb ht

open Filter Topology in
/-- `T(ε)/ε → 1` as `ε → 0⁺` (`T'(0) = 1`, `T(0) = 0`). -/
lemma T_div_tendsto : Tendsto (fun ε : ℝ => T ε / ε) (𝓝[>] 0) (𝓝 1) := by
  have hd := hasDerivAt_T (y := 0) (by norm_num) (by norm_num)
  have hs := hd.tendsto_slope_zero_right
  have hT0 : T 0 = 0 := by simp [T]
  simp only [zero_add, hT0, sub_zero, smul_eq_mul] at hs
  norm_num at hs
  refine hs.congr fun ε => ?_
  rw [div_eq_inv_mul]

open Filter Topology in
/-- `T` maps `(0, ε₀)` into `(0, ∞)` and tends to `0`. -/
lemma T_tendsto : Tendsto T (𝓝[>] 0) (𝓝[>] 0) := by
  refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
  · have hc : ContinuousAt T 0 := (hasDerivAt_T (y := 0) (by norm_num) (by norm_num)).continuousAt
    have hT0 : T 0 = 0 := by simp [T]
    have := hc.tendsto
    rw [hT0] at this
    exact this.mono_left nhdsWithin_le_nhds
  · filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < 1 by norm_num)] with ε hε
    show 0 < T ε
    unfold T
    have h1 : 1 - ε < 1 + ε := by linarith [hε.1]
    have := Real.log_lt_log (by linarith [hε.2]) h1
    linarith

open Filter Topology in
/-- The Riemann sum at the comparison scale `T(ε)`, regularised with `2 ln(4ε)`, still tends to `−2`. -/
theorem riemann_sum_limit_T :
    Tendsto (fun ε : ℝ => -2 * log (1 - exp (-4 * T ε))
        - 8 * T ε * (exp (-4 * T ε) / (1 - exp (-4 * T ε))) + 2 * log (4 * ε))
      (𝓝[>] 0) (𝓝 (-2)) := by
  have hA := riemann_sum_limit.comp T_tendsto
  have hB : Tendsto (fun ε : ℝ => -2 * log (T ε / ε)) (𝓝[>] 0) (𝓝 0) := by
    have := ((Real.continuousAt_log (by norm_num : (1:ℝ) ≠ 0)).tendsto.comp T_div_tendsto).const_mul (-2)
    simpa using this
  have hsum := hA.add hB
  rw [show (-2 : ℝ) + 0 = -2 by norm_num] at hsum
  refine hsum.congr' ?_
  filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < 1 by norm_num),
    T_tendsto.eventually self_mem_nhdsWithin] with ε hε hT
  have hε0 : 0 < ε := hε.1
  have hT0 : 0 < T ε := hT
  simp only [Function.comp]
  rw [Real.log_div hT0.ne' hε0.ne', Real.log_mul (by norm_num) hT0.ne',
    Real.log_mul (by norm_num) hε0.ne']
  ring

/-! ### The 1S series identity

Splitting `∫₀¹ g_k = ∫₀^ε g_k + ∫_ε^1 g_k` and comparing with `ψ_k` on `[0, ε]`:
`2/k − I_k = (2/k − ∫₀^ε ψ_k) − ∫₀^ε (g_k − ψ_k) − ∫_ε^1 g_k`. The first sums to the Riemann sum at
`T(ε)`, the second to the comparison error, and the third is the cut-off tail. Letting `ε → 0⁺`
gives `Σ_k (2/k − I_k) = −2 − lim (Σ_k ∫_ε^1 g_k + 2 ln(4ε))`, i.e.
`2 + 4 ln 2 + Σ_k (2/k − I_k) = lim_{ε→0⁺} (−Σ_k ∫_ε^1 g_k − 2 ln ε)`. -/

lemma T_pos {y : ℝ} (h0 : 0 < y) (h1 : y < 1) : 0 < T y := by
  unfold T
  have := Real.log_lt_log (by linarith) (show 1 - y < 1 + y by linarith)
  linarith

lemma gq_succ_succ_eq (n : ℕ) {y : ℝ} (h0 : 0 ≤ y) (h1 : y < 1) : gq (n + 2) y = f1S n y := by
  have a : 0 < 1 + y := by linarith
  have b : 0 < 1 - y := by linarith
  have c : (n : ℝ) + 2 - y ≠ 0 := by have := (Nat.cast_nonneg n : (0:ℝ) ≤ n); linarith
  have d : 1 - y ^ 2 ≠ 0 := by nlinarith
  unfold gq f1S qq
  simp only [div_pow, ← pow_mul]
  push_cast
  field_simp
  ring

lemma gq_one_eq {y : ℝ} (h0 : 0 ≤ y) (h1 : y < 1) : gq 1 y = 16 / (1 + y) ^ 5 := by
  have a : 0 < 1 + y := by linarith
  have b : 0 < 1 - y := by linarith
  have d : 1 - y ^ 2 ≠ 0 := by nlinarith
  unfold gq qq
  push_cast
  field_simp
  ring

lemma ae_ne_one : ∀ᵐ x : ℝ, x ≠ 1 := by
  rw [MeasureTheory.ae_iff]; simp

lemma gq_intervalIntegrable_left (n : ℕ) {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1 / 2) :
    IntervalIntegrable (gq (n + 1)) MeasureTheory.volume 0 ε := by
  refine ContinuousOn.intervalIntegrable ?_
  intro y hy
  rw [Set.uIcc_of_le h0] at hy
  have h4 : (1 - y ^ 2) ^ 3 * (((n + 1 : ℕ) : ℝ) - y) ≠ 0 := by
    have h3 : 1 - y ^ 2 ≠ 0 := by nlinarith [hy.1, hy.2]
    apply mul_ne_zero (pow_ne_zero _ h3)
    push_cast; linarith [hy.2, (Nat.cast_nonneg n : (0:ℝ) ≤ n)]
  have h1' : 0 < 1 + y := by linarith [hy.1]
  apply ContinuousAt.continuousWithinAt
  unfold gq qq
  fun_prop (disch := first | exact h1'.ne' | exact h4)

lemma psi_intervalIntegrable (k : ℝ) {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε < 1) :
    IntervalIntegrable (psi k) MeasureTheory.volume 0 ε := by
  refine ContinuousOn.intervalIntegrable ?_
  intro y hy
  rw [Set.uIcc_of_le h0] at hy
  have a : 0 < 1 + y := by linarith [hy.1]
  have b : 0 < 1 - y := by linarith [hy.2]
  have c : 1 - y ^ 2 ≠ 0 := by nlinarith [hy.1, hy.2]
  apply ContinuousAt.continuousWithinAt
  unfold psi T
  fun_prop (disch := first | exact a.ne' | exact b.ne' | exact c)

lemma gq_intervalIntegrable_right (n : ℕ) {ε : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1) :
    IntervalIntegrable (gq (n + 1)) MeasureTheory.volume ε 1 := by
  have hae : ∀ {g : ℝ → ℝ}, (∀ y, ε ≤ y → y < 1 → gq (n + 1) y = g y) →
      IntervalIntegrable g MeasureTheory.volume ε 1 →
      IntervalIntegrable (gq (n + 1)) MeasureTheory.volume ε 1 := by
    intro g hg hgi
    refine hgi.congr_ae ?_
    rw [Filter.EventuallyEq, MeasureTheory.ae_restrict_iff' measurableSet_uIoc]
    filter_upwards [ae_ne_one] with x hx hxI
    rw [Set.uIoc_of_le h1] at hxI
    exact (hg x hxI.1.le (lt_of_le_of_ne hxI.2 hx)).symm
  rcases n with _ | m
  · refine hae (g := fun y => 16 / (1 + y) ^ 5) (fun y hy0 hy1 => gq_one_eq (by linarith) hy1) ?_
    refine ContinuousOn.intervalIntegrable ?_
    intro y hy
    rw [Set.uIcc_of_le h1] at hy
    have : 0 < 1 + y := by linarith [hy.1]
    apply ContinuousAt.continuousWithinAt
    fun_prop (disch := exact (pow_pos this 5).ne')
  · refine hae (g := f1S m) (fun y hy0 hy1 => gq_succ_succ_eq m (by linarith) hy1) ?_
    refine ContinuousOn.intervalIntegrable ?_
    intro y hy
    rw [Set.uIcc_of_le h1] at hy
    have a : 0 < 1 + y := by linarith [hy.1]
    have c : (m : ℝ) + 2 - y ≠ 0 := by have := (Nat.cast_nonneg m : (0:ℝ) ≤ m); linarith [hy.2]
    apply ContinuousAt.continuousWithinAt
    unfold f1S
    fun_prop (disch := first | exact a.ne' | exact c | exact (pow_pos a 8).ne')

/-- The tail on `[ε, 1]`: `Σ_{k≥1} ∫_ε^1 g_k = ∫_ε^1 g_1 + ∫_ε^1 Σ_{k≥2} g_k`. -/
theorem hasSum_tail {ε : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) :
    HasSum (fun n : ℕ => ∫ y in ε..1, gq (n + 1) y)
      ((∫ y in ε..1, gq 1 y) + ∫ y in ε..1, ∑' n, f1S n y) := by
  have e : ∀ n : ℕ, ∫ y in ε..1, gq (n + 1 + 1) y = ∫ y in ε..1, f1S n y := by
    intro n
    refine integral_congr_ae ?_
    filter_upwards [ae_ne_one] with x hx hxI
    rw [Set.uIoc_of_le hε1] at hxI
    exact gq_succ_succ_eq n (by linarith [hxI.1]) (lt_of_le_of_ne hxI.2 hx)
  refine (hasSum_nat_add_iff' 1).mp ?_
  have h1 : ((∫ y in ε..1, gq 1 y) + ∫ y in ε..1, ∑' n, f1S n y)
      - ∑ i ∈ range 1, ∫ y in ε..1, gq (i + 1) y = ∫ y in ε..1, ∑' n, f1S n y := by simp
  rw [h1]
  convert termwise_on_eps hε hε1 using 1
  funext n; exact e n

/-- The comparison error is summable on `[0, ε]`, `ε ≤ 1/2`. -/
theorem error_summable {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1 / 2) :
    Summable fun n : ℕ => ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y) := by
  have hnn : ∀ n : ℕ, 0 ≤ ∫ y in (0:ℝ)..ε, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y| :=
    fun n => integral_nonneg h0 (fun y _ => abs_nonneg _)
  have hs := summable_of_sum_range_le hnn (sum_integral_le h0 h1)
  refine Summable.of_norm_bounded hs (fun n => ?_)
  rw [Real.norm_eq_abs]; exact abs_integral_le_integral_abs h0

/-- The Riemann sum at the scale `T(ε)`, read as `Σ_k (2/k − ∫₀^ε ψ_k)`. -/
theorem hasSum_riemann_psi {ε : ℝ} (h0 : 0 < ε) (h1 : ε < 1) :
    HasSum (fun n : ℕ => 2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..ε, psi ((n + 1 : ℕ) : ℝ) y)
      (-2 * log (1 - exp (-4 * T ε)) - 8 * T ε * (exp (-4 * T ε) / (1 - exp (-4 * T ε)))) := by
  convert riemann_sum_closed (T_pos h0 h1) using 1
  funext n
  rw [integral_psi (by positivity) h0.le h1]
  push_cast
  ring

/-- The termwise decomposition of the 1S series at a cut-off `ε ∈ (0, 1/2]`. -/
theorem hasSum_decomp {ε : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 2) :
    HasSum (fun n : ℕ => 2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y)
      ((-2 * log (1 - exp (-4 * T ε)) - 8 * T ε * (exp (-4 * T ε) / (1 - exp (-4 * T ε))))
        - (∑' n : ℕ, ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y))
        - ∑' n : ℕ, ∫ y in ε..1, gq (n + 1) y) := by
  have hR := hasSum_riemann_psi h0 (by linarith)
  have hE := (error_summable h0.le h1).hasSum
  have hW := (hasSum_tail h0 (by linarith)).summable.hasSum
  convert (hR.sub hE).sub hW using 1
  funext n
  have hl := gq_intervalIntegrable_left n h0.le h1
  have hr := gq_intervalIntegrable_right n h0 (by linarith)
  rw [← integral_add_adjacent_intervals hl hr,
    integral_sub hl (psi_intervalIntegrable _ h0.le (by linarith))]
  ring

/-- `Σ_{k≥1} (2/k − I_k)` converges, `I_k = ∫₀¹ g_k`. -/
theorem series_summable :
    Summable fun n : ℕ => 2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y :=
  (hasSum_decomp (ε := 1 / 4) (by norm_num) (by norm_num)).summable

open Filter Topology in
/-- **The 1S series identity.** With `g_k` the 1S terms and `I_k = ∫₀¹ g_k`,
`lim_{ε→0⁺} (−Σ_{k≥1} ∫_ε^1 g_k − 2 ln ε) = 2 + 4 ln 2 + Σ_{k≥1} (2/k − I_k)`.
This is the regularisation that produces the constant `2 + 4 ln 2`. -/
theorem one_s_series_identity :
    Tendsto (fun ε : ℝ => -(∑' n : ℕ, ∫ y in ε..1, gq (n + 1) y) - 2 * log ε) (𝓝[>] 0)
      (𝓝 (2 + 4 * log 2 + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y))) := by
  set S := ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y)
  have hlim := (riemann_sum_limit_T.sub error_tendsto_zero).sub (tendsto_const_nhds (x := S))
  have hlim' := hlim.neg.add (tendsto_const_nhds (x := 4 * log 2))
  have hval : -((-2 : ℝ) - 0 - S) + 4 * log 2 = 2 + 4 * log 2 + S := by ring
  rw [hval] at hlim'
  refine hlim'.congr' ?_
  filter_upwards [Ioo_mem_nhdsGT (show (0:ℝ) < 1 / 2 by norm_num)] with ε hε
  have h0 : 0 < ε := hε.1
  have hS := (hasSum_decomp h0 hε.2.le).tsum_eq
  have h4 : log (4:ℝ) = 2 * log 2 := by
    rw [show (4:ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; push_cast; ring
  rw [show S = _ from hS, Real.log_mul (by norm_num) h0.ne', h4]
  ring

/-- The same identity with the tail written as one integral of the `k ≥ 2` series:
`Σ_{k≥1} ∫_ε^1 g_k = ∫_ε^1 g_1 + ∫_ε^1 Σ_{k≥2} g_k`, and `g_1 = 16/(1+y)⁵` on `[0, 1)`. -/
theorem tail_eq {ε : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) :
    ∑' n : ℕ, ∫ y in ε..1, gq (n + 1) y
      = (∫ y in ε..1, gq 1 y) + ∫ y in ε..1, ∑' n, f1S n y :=
  (hasSum_tail hε hε1).tsum_eq

end QOU.Observations.BetheLogSeries
