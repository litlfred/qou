import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The polylogarithm `Li_s(z) = ∑_{n ≥ 1} zⁿ / nˢ` — analytic core

Mathlib has no polylogarithm. This file defines, for a natural weight `s`,

    polylog s z = ∑' n : ℕ, z ^ (n + 1) / (n + 1) ^ s

and proves the analytic basics on the unit disc, using Mathlib only:

* **Convergence.** The series converges for `‖z‖ < 1` (every `s`) and for
  `‖z‖ ≤ 1` when `s ≥ 2`, with the closed-form bounds
  `‖Li_s z‖ ≤ ‖z‖ / (1 - ‖z‖)` and `‖Li_s z‖ ≤ ζ(s)`.
* **Special values.** `Li_s 0 = 0`, `Li_0 z = z / (1 - z)`,
  `Li_1 z = -log (1 - z)`, `Li_s 1 = ζ(s)` for `s ≥ 2`.
* **Analyticity.** `Li_s` is given by a power series of radius `≥ 1`
  around `0`, and `z · Li_s'(z) = Li_{s-1}(z)` on the open disc.
* **Continuity** on the closed unit disc for `s ≥ 2` (Weierstrass M-test).
* **Real restriction** `realPolylog`, its derivative, monotonicity on
  `[0,1]` and value `ζ(s)` at `1`.
* **Duplication** `Li_s z + Li_s (-z) = 2^{1-s} Li_s (z²)` and
  **distribution** `∑_{j<N} Li_s (ζ^j z) = N^{1-s} Li_s (z^N)` for a primitive
  `N`-th root of unity `ζ`.

Outside its region of convergence the `tsum` takes Mathlib's junk value `0`;
every statement below carries the relevant disc hypothesis.

Namespace `Polylog`, as Mathlib would name it (MathlibExt namespace ruling,
2026-11-29). The located cuts of `polylog` and `realPolylog` (coev routing) are in
`QOU.Transcendental.Core.PolylogLocatedCut`.

-- Ref: [lewin1981] Lewin, *Polylogarithms and Associated Functions* (1981)
-/

namespace Polylog

open Complex

/-! ### Definitions -/

/-- The `n`-th term `z^(n+1) / (n+1)^s` of the polylogarithm series. -/
noncomputable def term (s : ℕ) (z : ℂ) (n : ℕ) : ℂ :=
  z ^ (n + 1) / ((n + 1 : ℕ) : ℂ) ^ s

/-- The `n`-th term `x^(n+1) / (n+1)^s` of the real polylogarithm series. -/
noncomputable def realTerm (s : ℕ) (x : ℝ) (n : ℕ) : ℝ :=
  x ^ (n + 1) / ((n + 1 : ℕ) : ℝ) ^ s

/-- The polylogarithm of natural weight `s`: `Li_s(z) = ∑_{n ≥ 1} zⁿ / nˢ`,
indexed from `n = 0` with numerator `z^(n+1)`. -/
noncomputable def polylog (s : ℕ) (z : ℂ) : ℂ :=
  ∑' n : ℕ, z ^ (n + 1) / ((n + 1 : ℕ) : ℂ) ^ s

/-- The real polylogarithm `∑_{n ≥ 1} xⁿ / nˢ` for real `x`. -/
noncomputable def realPolylog (s : ℕ) (x : ℝ) : ℝ :=
  ∑' n : ℕ, x ^ (n + 1) / ((n + 1 : ℕ) : ℝ) ^ s

/-- `Li_s z` is the sum of its terms `term s z n`. -/
theorem polylog_eq_tsum_term (s : ℕ) (z : ℂ) : polylog s z = ∑' n, term s z n := rfl

/-- The real polylogarithm is the sum of its terms `realTerm s x n`. -/
theorem realPolylog_eq_tsum_realTerm (s : ℕ) (x : ℝ) :
    realPolylog s x = ∑' n, realTerm s x n := rfl

/-! ### Elementary term estimates -/

/-- `1 ≤ (n+1)^s` for all naturals `n, s`. -/
theorem one_le_succ_pow (s n : ℕ) : (1 : ℝ) ≤ ((n + 1 : ℕ) : ℝ) ^ s :=
  one_le_pow₀ (by exact_mod_cast Nat.succ_pos n)

/-- The norm of a complex term is the real term at `‖z‖`:
`‖z^(n+1)/(n+1)^s‖ = ‖z‖^(n+1)/(n+1)^s`. -/
theorem norm_term (s : ℕ) (z : ℂ) (n : ℕ) : ‖term s z n‖ = realTerm s ‖z‖ n := by
  rw [term, realTerm, norm_div, norm_pow, norm_pow, Complex.norm_natCast]

/-- The absolute value of a real term is the real term at `|x|`. -/
theorem abs_realTerm (s : ℕ) (x : ℝ) (n : ℕ) : |realTerm s x n| = realTerm s |x| n := by
  rw [realTerm, realTerm, abs_div, abs_pow,
    abs_of_pos (show (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ s by positivity)]

/-- For `x ≥ 0`, the real term is nonnegative. -/
theorem realTerm_nonneg {x : ℝ} (hx : 0 ≤ x) (s n : ℕ) : 0 ≤ realTerm s x n := by
  unfold realTerm; positivity

/-- For `x ≥ 0`, the real term is at most `x^(n+1)`. -/
theorem realTerm_le_pow {x : ℝ} (hx : 0 ≤ x) (s n : ℕ) : realTerm s x n ≤ x ^ (n + 1) :=
  div_le_self (pow_nonneg hx _) (one_le_succ_pow s n)

/-- For `0 ≤ x ≤ 1`, the real term is at most `1/(n+1)^s`. -/
theorem realTerm_le_inv {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (s n : ℕ) :
    realTerm s x n ≤ 1 / ((n + 1 : ℕ) : ℝ) ^ s := by
  unfold realTerm
  gcongr
  exact pow_le_one₀ hx0 hx1

/-- The real term is monotone in `x ≥ 0`. -/
theorem realTerm_mono {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) (s n : ℕ) :
    realTerm s x n ≤ realTerm s y n := by
  unfold realTerm
  gcongr

/-- The shifted geometric series: `∑_{n ≥ 0} x^(n+1) = x / (1 - x)` for `‖x‖ < 1`. -/
theorem hasSum_pow_succ {K : Type*} [NormedDivisionRing K] {x : K} (hx : ‖x‖ < 1) :
    HasSum (fun n : ℕ => x ^ (n + 1)) (x * (1 - x)⁻¹) := by
  have h := (hasSum_geometric_of_norm_lt_one hx).mul_left x
  convert h using 1
  funext n
  rw [pow_succ']

/-- The tail `ζ`-series `∑_{n ≥ 0} 1/(n+1)^s` converges for `s ≥ 2`. -/
theorem summable_one_div_succ_pow {s : ℕ} (hs : 2 ≤ s) :
    Summable fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ) ^ s :=
  (summable_nat_add_iff 1 (f := fun n : ℕ => 1 / (n : ℝ) ^ s)).mpr
    (Real.summable_one_div_nat_pow.mpr (by omega))

/-! ### Summability -/

/-- The real series `∑ x^(n+1)/(n+1)^s` converges for `|x| < 1`, any `s`. -/
theorem summable_realTerm_of_abs_lt {x : ℝ} (hx : |x| < 1) (s : ℕ) :
    Summable (realTerm s x) := by
  have hg : Summable fun n : ℕ => |x| ^ (n + 1) :=
    (hasSum_pow_succ (x := |x|) (by rwa [Real.norm_eq_abs, abs_abs])).summable
  refine Summable.of_norm_bounded hg fun n => ?_
  rw [Real.norm_eq_abs, abs_realTerm]
  exact realTerm_le_pow (abs_nonneg x) s n

/-- The real series `∑ x^(n+1)/(n+1)^s` converges for `|x| ≤ 1` when `s ≥ 2`. -/
theorem summable_realTerm_of_abs_le {x : ℝ} (hx : |x| ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    Summable (realTerm s x) := by
  refine Summable.of_norm_bounded (summable_one_div_succ_pow hs) fun n => ?_
  rw [Real.norm_eq_abs, abs_realTerm]
  exact realTerm_le_inv (abs_nonneg x) hx s n

/-- The complex series converges exactly when the real series of norms does:
summability of `∑ z^(n+1)/(n+1)^s` depends only on `‖z‖`. -/
theorem summable_term_iff (s : ℕ) (z : ℂ) :
    Summable (term s z) ↔ Summable (realTerm s ‖z‖) := by
  rw [← summable_norm_iff]
  simp only [norm_term]

/-- `Li_s` converges on the open unit disc, for every weight `s`. -/
theorem summable_term_of_norm_lt {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) : Summable (term s z) :=
  (summable_term_iff s z).mpr
    (summable_realTerm_of_abs_lt (by rwa [abs_of_nonneg (norm_nonneg z)]) s)

/-- `Li_s` converges on the closed unit disc when `s ≥ 2`. -/
theorem summable_term_of_norm_le {z : ℂ} (hz : ‖z‖ ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    Summable (term s z) :=
  (summable_term_iff s z).mpr
    (summable_realTerm_of_abs_le (by rwa [abs_of_nonneg (norm_nonneg z)]) hs)

/-! ### Closed-form bounds -/

/-- On the open unit disc, `‖Li_s z‖ ≤ ‖z‖ / (1 - ‖z‖)` for every weight `s`. -/
theorem norm_polylog_le_of_norm_lt {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) :
    ‖polylog s z‖ ≤ ‖z‖ / (1 - ‖z‖) := by
  have h := hasSum_pow_succ (x := ‖z‖) (by rwa [norm_norm])
  rw [← div_eq_mul_inv] at h
  exact tsum_of_norm_bounded h fun n =>
    (norm_term s z n).trans_le (realTerm_le_pow (norm_nonneg z) s n)

/-- On the closed unit disc, for `s ≥ 2`, `‖Li_s z‖ ≤ ∑_{n ≥ 1} 1/nˢ`. -/
theorem norm_polylog_le_tsum {z : ℂ} (hz : ‖z‖ ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    ‖polylog s z‖ ≤ ∑' n : ℕ, 1 / ((n + 1 : ℕ) : ℝ) ^ s :=
  tsum_of_norm_bounded (summable_one_div_succ_pow hs).hasSum fun n =>
    (norm_term s z n).trans_le (realTerm_le_inv (norm_nonneg z) hz s n)

/-! ### Special values -/

/-- `Li_s 0 = 0`. -/
@[simp] theorem polylog_zero_right (s : ℕ) : polylog s 0 = 0 := by
  simp [polylog]

/-- `Li_0 z = z / (1 - z)` on the open unit disc. -/
theorem polylog_zero {z : ℂ} (hz : ‖z‖ < 1) : polylog 0 z = z / (1 - z) := by
  rw [div_eq_mul_inv, ← (hasSum_pow_succ hz).tsum_eq, polylog]
  simp only [pow_zero, div_one]

/-- `Li_1 z = -log (1 - z)` on the open unit disc (principal branch). -/
theorem polylog_one {z : ℂ} (hz : ‖z‖ < 1) : polylog 1 z = -Complex.log (1 - z) := by
  have h := Complex.hasSum_taylorSeries_neg_log hz
  have h2 := h.tsum_eq
  rw [h.summable.tsum_eq_zero_add] at h2
  rw [← h2, polylog]
  simp

/-- `Li_s 1 = ζ(s)` for `s ≥ 2`. -/
theorem polylog_one_right {s : ℕ} (hs : 2 ≤ s) : polylog s 1 = riemannZeta s := by
  rw [zeta_nat_eq_tsum_of_gt_one (by omega : 1 < s)]
  have hsum : Summable fun n : ℕ => 1 / ((n + 1 : ℕ) : ℂ) ^ s := by
    exact (summable_term_of_norm_le (z := 1) (by simp) hs).congr fun n => by simp [term]
  rw [tsum_eq_zero_add' (f := fun n : ℕ => 1 / (n : ℂ) ^ s) hsum, polylog]
  have : (s : ℕ) ≠ 0 := by omega
  simp [this]

/-! ### Power series and analyticity -/

/-- The coefficients of `Li_s` in standard indexing: `c₀ = 0`, `cₙ = 1/nˢ`. -/
noncomputable def coeff (s : ℕ) (n : ℕ) : ℂ := if n = 0 then 0 else 1 / (n : ℂ) ^ s

/-- Every coefficient of `Li_s` has norm at most `1`. -/
theorem norm_coeff_le_one (s n : ℕ) : ‖coeff s n‖ ≤ 1 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [coeff]
  · have h1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    simp only [coeff, hn.ne', if_false, norm_div, norm_one, norm_pow, Complex.norm_natCast]
    exact div_le_one_of_le₀ (one_le_pow₀ h1) (by positivity)

/-- In standard indexing, `Li_s z = ∑_{n ≥ 0} cₙ zⁿ` wherever the series converges. -/
theorem polylog_eq_tsum_coeff {s : ℕ} {z : ℂ} (h : Summable (term s z)) :
    polylog s z = ∑' n : ℕ, coeff s n * z ^ n := by
  rw [tsum_eq_zero_add' (f := fun n => coeff s n * z ^ n)]
  · simp only [coeff, if_true, zero_mul, zero_add, Nat.succ_ne_zero, if_false]
    refine tsum_congr fun n => ?_
    simp [div_eq_mul_inv, mul_comm]
  · refine h.congr fun n => ?_
    simp [term, coeff, div_eq_mul_inv, mul_comm]

/-- The power series `∑ cₙ zⁿ` of `Li_s` has radius of convergence at least `1`. -/
theorem radius_coeff_ge_one (s : ℕ) :
    1 ≤ (FormalMultilinearSeries.ofScalars ℂ (coeff s)).radius := by
  have h : ∀ n : ℕ,
      ‖FormalMultilinearSeries.ofScalars ℂ (coeff s) n‖ * ((1 : NNReal) : ℝ) ^ n ≤ 1 := by
    intro n
    rw [FormalMultilinearSeries.ofScalars_norm]
    simpa using norm_coeff_le_one s n
  simpa using FormalMultilinearSeries.le_radius_of_bound _ 1 h

/-- `Li_s` is represented on the open unit ball by its power series `∑ zⁿ/nˢ`. -/
theorem hasFPowerSeriesOnBall_polylog (s : ℕ) :
    HasFPowerSeriesOnBall (polylog s)
      (FormalMultilinearSeries.ofScalars ℂ (coeff s)) 0 1 := by
  have hrad : 0 < (FormalMultilinearSeries.ofScalars ℂ (coeff s)).radius :=
    lt_of_lt_of_le (by norm_num) (radius_coeff_ge_one s)
  refine (((FormalMultilinearSeries.ofScalars ℂ (coeff s)).hasFPowerSeriesOnBall
    hrad).mono (by norm_num) (radius_coeff_ge_one s)).congr ?_
  intro z hz
  rw [mem_emetric_ball_zero_iff] at hz
  have hz' : ‖z‖ < 1 := by
    rw [show (1 : ENNReal) = ((1 : NNReal) : ENNReal) by simp, enorm_lt_coe] at hz
    exact_mod_cast hz
  have hsum : (FormalMultilinearSeries.ofScalars ℂ (coeff s)).sum z
      = ∑' n : ℕ, coeff s n * z ^ n := by
    simpa [smul_eq_mul] using
      congrFun (FormalMultilinearSeries.ofScalarsSum_eq_tsum (coeff s)) z
  rw [hsum, ← polylog_eq_tsum_coeff (summable_term_of_norm_lt hz' s)]

/-- `Li_s` is analytic on the open unit disc. -/
theorem analyticOnNhd_polylog (s : ℕ) :
    AnalyticOnNhd ℂ (polylog s) (EMetric.ball (0 : ℂ) 1) :=
  (hasFPowerSeriesOnBall_polylog s).analyticOnNhd

/-- `Li_s` is analytic at every point of the open unit disc. -/
theorem analyticAt_polylog (s : ℕ) {z : ℂ} (hz : ‖z‖ < 1) : AnalyticAt ℂ (polylog s) z :=
  analyticOnNhd_polylog s z (by
    rw [mem_emetric_ball_zero_iff, ← ofReal_norm_eq_enorm]
    exact_mod_cast (ENNReal.ofReal_lt_one).mpr hz)

/-! ### The derivative law `z · Li_s' = Li_{s-1}` -/

/-- Termwise differentiated series converges on the open disc:
`Li_s'(z) = ∑_{n ≥ 0} (n+1) zⁿ / (n+1)^s` for `‖z‖ < 1`. -/
theorem hasDerivAt_polylog_tsum (s : ℕ) {z : ℂ} (hz : ‖z‖ < 1) :
    HasDerivAt (polylog s)
      (∑' n : ℕ, ((n + 1 : ℕ) : ℂ) * z ^ n / ((n + 1 : ℕ) : ℂ) ^ s) z := by
  set r : ℝ := (1 + ‖z‖) / 2 with hr
  have hr1 : r < 1 := by rw [hr]; linarith
  have hzr : ‖z‖ < r := by rw [hr]; linarith
  have hr0 : 0 ≤ r := (norm_nonneg z).trans hzr.le
  have hrn : ‖r‖ < 1 := by rwa [Real.norm_eq_abs, abs_of_nonneg hr0]
  have hu : Summable fun n : ℕ => ((n + 1 : ℕ) : ℝ) * r ^ n := by
    have := (hasSum_coe_mul_geometric_of_norm_lt_one hrn).summable.add
      (summable_geometric_of_lt_one hr0 hr1)
    refine this.congr fun n => ?_
    push_cast; ring
  have key := hasDerivAt_tsum_of_isPreconnected (u := fun n : ℕ => ((n + 1 : ℕ) : ℝ) * r ^ n)
    (g := fun n y => term s y n)
    (g' := fun n y => ((n + 1 : ℕ) : ℂ) * y ^ n / ((n + 1 : ℕ) : ℂ) ^ s)
    (t := Metric.ball (0 : ℂ) r) (y₀ := 0) (y := z) hu Metric.isOpen_ball
    (convex_ball (0 : ℂ) r).isPreconnected ?_ ?_ (Metric.mem_ball_self ((norm_nonneg z).trans_lt hzr))
    ?_ (by rwa [mem_ball_zero_iff])
  · exact key
  · intro n y _
    have := (hasDerivAt_pow (n + 1) y).div_const (((n + 1 : ℕ) : ℂ) ^ s)
    simpa [term] using this
  · intro n y hy
    rw [mem_ball_zero_iff] at hy
    rw [norm_div, norm_mul, norm_pow, norm_pow, Complex.norm_natCast]
    calc ((n + 1 : ℕ) : ℝ) * ‖y‖ ^ n / ((n + 1 : ℕ) : ℝ) ^ s
        ≤ ((n + 1 : ℕ) : ℝ) * ‖y‖ ^ n :=
          div_le_self (by positivity) (one_le_succ_pow s n)
      _ ≤ ((n + 1 : ℕ) : ℝ) * r ^ n := by gcongr
  · simpa [term] using (summable_zero : Summable fun _ : ℕ => (0 : ℂ))

/-- For `s ≥ 1`, `z` times the differentiated series is `Li_{s-1} z`. -/
theorem mul_tsum_deriv_eq (s : ℕ) (hs : 1 ≤ s) (z : ℂ) :
    z * ∑' n : ℕ, ((n + 1 : ℕ) : ℂ) * z ^ n / ((n + 1 : ℕ) : ℂ) ^ s = polylog (s - 1) z := by
  rw [← tsum_mul_left, polylog]
  refine tsum_congr fun n => ?_
  obtain ⟨t, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
  have hc : ((n + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  rw [Nat.add_sub_cancel, pow_succ]
  field_simp
  ring

/-- **Derivative law.** For `s ≥ 1` and `0 < ‖z‖ < 1`,
`Li_s'(z) = Li_{s-1}(z) / z`. -/
theorem hasDerivAt_polylog {s : ℕ} (hs : 1 ≤ s) {z : ℂ} (hz : ‖z‖ < 1) (hz0 : z ≠ 0) :
    HasDerivAt (polylog s) (polylog (s - 1) z / z) z := by
  have h := hasDerivAt_polylog_tsum s hz
  rwa [← mul_tsum_deriv_eq s hs z, mul_div_cancel_left₀ _ hz0]

/-- **Derivative law, multiplied out.** For `s ≥ 1` and `‖z‖ < 1`,
`z · Li_s'(z) = Li_{s-1}(z)` (including `z = 0`). -/
theorem mul_deriv_polylog {s : ℕ} (hs : 1 ≤ s) {z : ℂ} (hz : ‖z‖ < 1) :
    z * deriv (polylog s) z = polylog (s - 1) z := by
  rw [(hasDerivAt_polylog_tsum s hz).deriv, mul_tsum_deriv_eq s hs z]

/-- `Li_s'(0) = 1` for every weight `s`. -/
theorem hasDerivAt_polylog_zero (s : ℕ) : HasDerivAt (polylog s) 1 0 := by
  have h := hasDerivAt_polylog_tsum s (z := 0) (by simp)
  rw [tsum_eq_single 0 (fun n hn => by simp [hn])] at h
  simpa using h

/-! ### Continuity on the closed disc -/

/-- For `s ≥ 2`, `Li_s` is continuous on the closed unit disc `‖z‖ ≤ 1`. -/
theorem continuousOn_polylog_closedBall {s : ℕ} (hs : 2 ≤ s) :
    ContinuousOn (polylog s) (Metric.closedBall (0 : ℂ) 1) := by
  have := continuousOn_tsum (f := fun n z => term s z n) (s := Metric.closedBall (0 : ℂ) 1)
    (fun n => ((continuous_pow (n + 1)).div_const _).continuousOn)
    (summable_one_div_succ_pow hs) (fun n z hz => (norm_term s z n).trans_le
      (realTerm_le_inv (norm_nonneg z) (mem_closedBall_zero_iff.mp hz) s n))
  exact this

/-! ### The real polylogarithm -/

/-- On real arguments `Li_s` is real: `Li_s(x) = realPolylog s x` for every real `x`. -/
theorem polylog_ofReal (s : ℕ) (x : ℝ) : polylog s (x : ℂ) = (realPolylog s x : ℂ) := by
  rw [realPolylog, Complex.ofReal_tsum, polylog]
  refine tsum_congr fun n => ?_
  push_cast
  rfl

/-- The real part of `Li_s` at a real argument is the real polylogarithm. -/
theorem re_polylog_ofReal (s : ℕ) (x : ℝ) : (polylog s (x : ℂ)).re = realPolylog s x := by
  rw [polylog_ofReal, Complex.ofReal_re]

/-- `realPolylog s 0 = 0`. -/
@[simp] theorem realPolylog_zero_right (s : ℕ) : realPolylog s 0 = 0 := by
  simp [realPolylog]

/-- For `s ≥ 2`, `realPolylog s 1 = ζ(s)` (as complex numbers). -/
theorem realPolylog_one_right {s : ℕ} (hs : 2 ≤ s) :
    (realPolylog s 1 : ℂ) = riemannZeta s := by
  rw [← polylog_ofReal, Complex.ofReal_one, polylog_one_right hs]

/-- For `s ≥ 2`, `realPolylog s 1 = Re ζ(s)`. -/
theorem realPolylog_one_right_eq_re {s : ℕ} (hs : 2 ≤ s) :
    realPolylog s 1 = (riemannZeta s).re := by
  rw [← realPolylog_one_right hs, Complex.ofReal_re]

/-- For `s ≥ 2` and `‖z‖ ≤ 1`, `‖Li_s z‖ ≤ ζ(s)`. -/
theorem norm_polylog_le_zeta {z : ℂ} (hz : ‖z‖ ≤ 1) {s : ℕ} (hs : 2 ≤ s) :
    ‖polylog s z‖ ≤ (riemannZeta s).re := by
  rw [← realPolylog_one_right_eq_re hs, realPolylog]
  simpa using norm_polylog_le_tsum hz hs

/-- **Real derivative law.** For `s ≥ 1`, `|x| < 1`, `x ≠ 0`:
`d/dx realPolylog s x = realPolylog (s-1) x / x`. -/
theorem hasDerivAt_realPolylog {s : ℕ} (hs : 1 ≤ s) {x : ℝ} (hx : |x| < 1) (hx0 : x ≠ 0) :
    HasDerivAt (realPolylog s) (realPolylog (s - 1) x / x) x := by
  have h := (hasDerivAt_polylog hs (z := (x : ℂ)) (by rwa [Complex.norm_real, Real.norm_eq_abs])
    (by exact_mod_cast hx0)).real_of_complex
  have hf : (fun t : ℝ => (polylog s (t : ℂ)).re) = realPolylog s := by
    funext t; exact re_polylog_ofReal s t
  rw [hf, polylog_ofReal, ← Complex.ofReal_div, Complex.ofReal_re] at h
  exact h

/-- For `0 ≤ x`, `realPolylog s x ≥ 0`. -/
theorem realPolylog_nonneg (s : ℕ) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ realPolylog s x :=
  tsum_nonneg fun n => realTerm_nonneg hx s n

/-- `realPolylog s` is monotone on `[0, 1)`, for every weight `s`. -/
theorem monotoneOn_realPolylog_Ico (s : ℕ) : MonotoneOn (realPolylog s) (Set.Ico 0 1) := by
  intro x hx y hy hxy
  have habs : ∀ t ∈ Set.Ico (0 : ℝ) 1, |t| < 1 := fun t ht => by
    rw [abs_of_nonneg ht.1]; exact ht.2
  exact Summable.tsum_le_tsum (fun n => realTerm_mono hx.1 hxy s n)
    (summable_realTerm_of_abs_lt (habs x hx) s) (summable_realTerm_of_abs_lt (habs y hy) s)

/-- For `s ≥ 2`, `realPolylog s` is monotone on `[0, 1]`. -/
theorem monotoneOn_realPolylog_Icc {s : ℕ} (hs : 2 ≤ s) :
    MonotoneOn (realPolylog s) (Set.Icc 0 1) := by
  intro x hx y hy hxy
  have habs : ∀ t ∈ Set.Icc (0 : ℝ) 1, |t| ≤ 1 := fun t ht => by
    rw [abs_of_nonneg ht.1]; exact ht.2
  exact Summable.tsum_le_tsum (fun n => realTerm_mono hx.1 hxy s n)
    (summable_realTerm_of_abs_le (habs x hx) hs) (summable_realTerm_of_abs_le (habs y hy) hs)

/-- For `s ≥ 2` and `0 ≤ x ≤ 1`, `0 ≤ realPolylog s x ≤ ζ(s)`. -/
theorem realPolylog_le_zeta {s : ℕ} (hs : 2 ≤ s) {x : ℝ} (hx : x ∈ Set.Icc (0 : ℝ) 1) :
    realPolylog s x ≤ (riemannZeta s).re := by
  rw [← realPolylog_one_right_eq_re hs]
  exact monotoneOn_realPolylog_Icc hs hx ⟨zero_le_one, le_rfl⟩ hx.2

/-! ### Duplication -/

/-- **Duplication, series form.** Whenever the series for `Li_s` converge at
`z`, `-z` and `z²`: `2^s · (Li_s z + Li_s (-z)) = 2 · Li_s (z²)`. -/
theorem two_pow_mul_polylog_add_polylog_neg_of_summable (s : ℕ) {z : ℂ}
    (h1 : Summable (term s z)) (h2 : Summable (term s (-z)))
    (h3 : Summable (term s (z ^ 2))) :
    2 ^ s * (polylog s z + polylog s (-z)) = 2 * polylog s (z ^ 2) := by
  set b : ℕ → ℂ := fun n => term s z n + term s (-z) n with hb
  have hA : HasSum b (polylog s z + polylog s (-z)) := h1.hasSum.add h2.hasSum
  have h2s : (2 : ℂ) ^ s ≠ 0 := pow_ne_zero _ two_ne_zero
  have he : HasSum (fun k => b (2 * k)) 0 := by
    convert (hasSum_zero : HasSum (fun _ : ℕ => (0 : ℂ)) 0) using 1
    funext k
    simp only [hb, term]
    rw [Odd.neg_pow ⟨k, rfl⟩]
    ring
  have ho : HasSum (fun k => b (2 * k + 1)) (2 * ((2 : ℂ) ^ s)⁻¹ * polylog s (z ^ 2)) := by
    convert h3.hasSum.mul_left (2 * ((2 : ℂ) ^ s)⁻¹) using 1
    funext k
    simp only [hb, term]
    have hev : Even (2 * k + 1 + 1) := ⟨k + 1, by ring⟩
    have hpow : z ^ (2 * k + 1 + 1) = (z ^ 2) ^ (k + 1) := by
      rw [← pow_mul, show 2 * (k + 1) = 2 * k + 1 + 1 by ring]
    have hcast : ((2 * k + 1 + 1 : ℕ) : ℂ) = 2 * ((k + 1 : ℕ) : ℂ) := by push_cast; ring
    have hc : ((k + 1 : ℕ) : ℂ) ^ s ≠ 0 := pow_ne_zero _ (by exact_mod_cast Nat.succ_ne_zero k)
    rw [hev.neg_pow, hpow, hcast, mul_pow]
    field_simp
    ring
  have hB := he.even_add_odd ho
  rw [zero_add] at hB
  rw [hA.unique hB]
  field_simp

/-- **Duplication on the open disc.** For `‖z‖ < 1`:
`2^s · (Li_s z + Li_s (-z)) = 2 · Li_s (z²)`. -/
theorem two_pow_mul_polylog_add_polylog_neg {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) :
    2 ^ s * (polylog s z + polylog s (-z)) = 2 * polylog s (z ^ 2) := by
  have hz2 : ‖z ^ 2‖ < 1 := by
    rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg z) hz two_ne_zero
  exact two_pow_mul_polylog_add_polylog_neg_of_summable s (summable_term_of_norm_lt hz s)
    (summable_term_of_norm_lt (by rwa [norm_neg]) s) (summable_term_of_norm_lt hz2 s)

/-- **Duplication on the closed disc** for `s ≥ 2`. For `‖z‖ ≤ 1`:
`2^s · (Li_s z + Li_s (-z)) = 2 · Li_s (z²)`. -/
theorem two_pow_mul_polylog_add_polylog_neg_of_norm_le {z : ℂ} (hz : ‖z‖ ≤ 1) {s : ℕ}
    (hs : 2 ≤ s) :
    2 ^ s * (polylog s z + polylog s (-z)) = 2 * polylog s (z ^ 2) := by
  have hz2 : ‖z ^ 2‖ ≤ 1 := by
    rw [norm_pow]; exact pow_le_one₀ (norm_nonneg z) hz
  exact two_pow_mul_polylog_add_polylog_neg_of_summable s (summable_term_of_norm_le hz hs)
    (summable_term_of_norm_le (by rwa [norm_neg]) hs) (summable_term_of_norm_le hz2 hs)

/-- **Duplication, `2^{1-s}` form.** For `‖z‖ < 1`:
`Li_s z + Li_s (-z) = 2^{1-s} · Li_s (z²)`. -/
theorem polylog_add_polylog_neg {z : ℂ} (hz : ‖z‖ < 1) (s : ℕ) :
    polylog s z + polylog s (-z) = (2 : ℂ) ^ ((1 : ℤ) - s) * polylog s (z ^ 2) := by
  have h := two_pow_mul_polylog_add_polylog_neg hz s
  have h2s : (2 : ℂ) ^ s ≠ 0 := pow_ne_zero _ two_ne_zero
  rw [zpow_sub₀ two_ne_zero, zpow_one, zpow_natCast]
  field_simp
  rw [mul_comm, h]

/-! ### Distribution over roots of unity -/

/-- Geometric sums of a primitive `N`-th root of unity:
`∑_{j<N} (ζ^m)^j = N` if `N ∣ m`, and `0` otherwise. -/
theorem sum_range_pow_pow_eq {N : ℕ} {ζ : ℂ} (hζ : IsPrimitiveRoot ζ N) (m : ℕ) :
    ∑ j ∈ Finset.range N, (ζ ^ m) ^ j = if N ∣ m then (N : ℂ) else 0 := by
  split_ifs with h
  · have : ζ ^ m = 1 := (hζ.pow_eq_one_iff_dvd m).mpr h
    simp [this]
  · have hne : ζ ^ m ≠ 1 := fun h' => h ((hζ.pow_eq_one_iff_dvd m).mp h')
    rw [geom_sum_eq hne, ← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow, sub_self,
      zero_div]

/-- **Distribution relation, series form.** For a primitive `N`-th root of unity `ζ`
(`N ≥ 1`), whenever the series for `Li_s` converge at `z` and at `z^N`:
`N^s · ∑_{j<N} Li_s(ζ^j z) = N · Li_s(z^N)`. -/
theorem natCast_pow_mul_sum_polylog_of_summable (s : ℕ) {N : ℕ} (hN : 0 < N) {ζ z : ℂ}
    (hζ : IsPrimitiveRoot ζ N) (hz : Summable (term s z)) (hzN : Summable (term s (z ^ N))) :
    (N : ℂ) ^ s * ∑ j ∈ Finset.range N, polylog s (ζ ^ j * z) = N * polylog s (z ^ N) := by
  have hζn : ‖ζ‖ = 1 := hζ.norm'_eq_one hN.ne'
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hsj : ∀ j, Summable (term s (ζ ^ j * z)) := fun j => by
    rw [summable_term_iff, norm_mul, norm_pow, hζn, one_pow, one_mul]
    exact (summable_term_iff s z).mp hz
  set b : ℕ → ℂ := fun n => ∑ j ∈ Finset.range N, term s (ζ ^ j * z) n with hb
  have hA : HasSum b (∑ j ∈ Finset.range N, polylog s (ζ ^ j * z)) :=
    hasSum_sum fun j _ => (hsj j).hasSum
  have hbn : ∀ n, b n = (if N ∣ n + 1 then (N : ℂ) else 0) * term s z n := by
    intro n
    rw [← sum_range_pow_pow_eq hζ (n + 1), Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [term]
    rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm j (n + 1)]
    ring
  set g : ℕ → ℕ := fun k => N * k + (N - 1) with hg
  have e : ∀ k, g k + 1 = N * (k + 1) := fun k => by
    simp only [hg]
    rw [Nat.mul_succ]
    generalize N * k = t
    omega
  have hginj : Function.Injective g := fun a c h => by
    have h' : N * (a + 1) = N * (c + 1) := by rw [← e, ← e, h]
    have := Nat.eq_of_mul_eq_mul_left hN h'
    omega
  have hoff : ∀ x ∉ Set.range g, b x = 0 := by
    intro x hx
    rw [hbn, if_neg, zero_mul]
    rintro ⟨m, hm⟩
    apply hx
    rcases m with _ | m'
    · omega
    · refine ⟨m', ?_⟩
      have := e m'
      omega
  have hB : HasSum b ((N : ℂ) * ((N : ℂ) ^ s)⁻¹ * polylog s (z ^ N)) := by
    rw [← hginj.hasSum_iff hoff]
    convert hzN.hasSum.mul_left ((N : ℂ) * ((N : ℂ) ^ s)⁻¹) using 1
    funext k
    have hdvd : N ∣ g k + 1 := ⟨k + 1, e k⟩
    have hc : ((k + 1 : ℕ) : ℂ) ^ s ≠ 0 := pow_ne_zero _ (by exact_mod_cast Nat.succ_ne_zero k)
    simp only [Function.comp, hbn, if_pos hdvd, term]
    rw [e k, pow_mul, Nat.cast_mul, mul_pow]
    field_simp
  rw [hA.unique hB]
  field_simp

/-- **Distribution relation on the open disc.** For a primitive `N`-th root of unity
`ζ` (`N ≥ 1`) and `‖z‖ < 1`: `N^s · ∑_{j<N} Li_s(ζ^j z) = N · Li_s(z^N)`. -/
theorem natCast_pow_mul_sum_polylog (s : ℕ) {N : ℕ} (hN : 0 < N) {ζ z : ℂ}
    (hζ : IsPrimitiveRoot ζ N) (hz : ‖z‖ < 1) :
    (N : ℂ) ^ s * ∑ j ∈ Finset.range N, polylog s (ζ ^ j * z) = N * polylog s (z ^ N) := by
  have hzN : ‖z ^ N‖ < 1 := by
    rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg z) hz hN.ne'
  exact natCast_pow_mul_sum_polylog_of_summable s hN hζ (summable_term_of_norm_lt hz s)
    (summable_term_of_norm_lt hzN s)

/-- **Distribution relation on the closed disc** for `s ≥ 2`. For a primitive `N`-th
root of unity `ζ` (`N ≥ 1`) and `‖z‖ ≤ 1`:
`N^s · ∑_{j<N} Li_s(ζ^j z) = N · Li_s(z^N)`. -/
theorem natCast_pow_mul_sum_polylog_of_norm_le {s : ℕ} (hs : 2 ≤ s) {N : ℕ} (hN : 0 < N)
    {ζ z : ℂ} (hζ : IsPrimitiveRoot ζ N) (hz : ‖z‖ ≤ 1) :
    (N : ℂ) ^ s * ∑ j ∈ Finset.range N, polylog s (ζ ^ j * z) = N * polylog s (z ^ N) := by
  have hzN : ‖z ^ N‖ ≤ 1 := by
    rw [norm_pow]; exact pow_le_one₀ (norm_nonneg z) hz
  exact natCast_pow_mul_sum_polylog_of_summable s hN hζ (summable_term_of_norm_le hz hs)
    (summable_term_of_norm_le hzN hs)

/-- **Distribution relation, `N^{1-s}` form.** For a primitive `N`-th root of unity `ζ`
(`N ≥ 1`) and `‖z‖ < 1`: `∑_{j<N} Li_s(ζ^j z) = N^{1-s} · Li_s(z^N)`. -/
theorem sum_polylog_rootsOfUnity (s : ℕ) {N : ℕ} (hN : 0 < N) {ζ z : ℂ}
    (hζ : IsPrimitiveRoot ζ N) (hz : ‖z‖ < 1) :
    ∑ j ∈ Finset.range N, polylog s (ζ ^ j * z)
      = (N : ℂ) ^ ((1 : ℤ) - s) * polylog s (z ^ N) := by
  have h := natCast_pow_mul_sum_polylog s hN hζ hz
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hNs : (N : ℂ) ^ s ≠ 0 := pow_ne_zero _ hNc
  rw [zpow_sub₀ hNc, zpow_one, zpow_natCast]
  field_simp
  rw [mul_comm, h]

end Polylog
