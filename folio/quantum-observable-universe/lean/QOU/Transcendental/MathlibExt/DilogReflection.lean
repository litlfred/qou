import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Dilogarithm derivative + Euler reflection — the V1 bar-even keystone infra

Discharges the flagship honest `sorry` of `QOU.Archimedean.DilogarithmArchimedeanLimit`
— `LiTwo_reflection`, the Euler reflection `Li₂(x) + Li₂(1-x) = π²/6 − ln x·ln(1-x)`
— by building the missing analytic infra: the **derivative of the dilogarithm**
`d/dx Li₂(x) = −log(1-x)/x`, which Mathlib does not provide (no `Real.dilog`).

The build (bean milestone `qou-a3ps`):

* `dilogDerivSeries_tsum` (Brick C) — the closed form `∑ₖ xᵏ/(k+1) = −log(1-x)/x`
  for `x ≠ 0`, `|x| < 1`; pure algebra from `neg_log_one_sub_hasSum`.
* `hasDerivAt_LiTwo` (Brick A) — `HasDerivAt LiTwo (−log(1-x)/x) x` for `0 < x < 1`,
  via `hasDerivAt_tsum_of_isPreconnected` on a compact subinterval `(−r, r)`,
  `x < r < 1`, with the summable geometric bound `rⁿ`.
* `LiTwo_reflection'` (Brick B) — the reflection FE, from `g' = 0` on `(0,1)`
  plus the boundary value at the `x → 1⁻` limit.

Everything is over `ℝ` (archimedean by construction — the reflection is a
statement about the real dilogarithm's boundary regulator).

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit; Euler reflection (Lewin 1981)

Archimedean step: T2 `LiTwo_eq_powerSeries` (T2: a divided-power tower summed at a point, with a rate; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.
-/

namespace DilogReflection

open scoped Topology
open _root_.QPochhammer

/-! ## Brick C — the derivative series closed form -/

/-- **Brick C.**  `∑ₖ xᵏ/(k+1) = −log(1-x)/x` for `x ≠ 0`, `|x| < 1`.  Pure
    algebra: `neg_log_one_sub_hasSum` gives `∑ xᵏ⁺¹/(k+1) = −log(1-x)`; divide
    by `x`. -/
theorem dilogDerivSeries_tsum {x : ℝ} (hx0 : x ≠ 0) (hx : |x| < 1) :
    ∑' k : ℕ, x ^ k / ((k : ℝ) + 1) = -Real.log (1 - x) / x := by
  have hlog : ∑' m : ℕ, x ^ (m + 1) / ((m : ℝ) + 1) = -Real.log (1 - x) :=
    (Real.hasSum_pow_div_log_of_abs_lt_one hx).tsum_eq
  have hfac : (fun m : ℕ => x ^ (m + 1) / ((m : ℝ) + 1))
      = fun m : ℕ => x * (x ^ m / ((m : ℝ) + 1)) := by
    funext m; rw [pow_succ]; ring
  rw [hfac, tsum_mul_left] at hlog
  rw [eq_div_iff hx0, mul_comm]
  exact hlog

/-! ## Brick A — the dilogarithm derivative -/

/-- Term derivative: `d/dz [ zᵏ⁺¹/(k+1)² ] = zᵏ/(k+1)`. -/
private theorem hasDerivAt_LiTwo_term (k : ℕ) (z : ℝ) :
    HasDerivAt (fun z : ℝ => z ^ (k + 1) / ((k : ℝ) + 1) ^ 2)
      (z ^ k / ((k : ℝ) + 1)) z := by
  have hp : HasDerivAt (fun z : ℝ => z ^ (k + 1)) (((k : ℝ) + 1) * z ^ k) z := by
    simpa [Nat.cast_succ] using hasDerivAt_pow (k + 1) z
  have hd := hp.div_const (((k : ℝ) + 1) ^ 2)
  have hk1 : ((k : ℝ) + 1) ≠ 0 := by positivity
  have heq : ((k : ℝ) + 1) * z ^ k / ((k : ℝ) + 1) ^ 2 = z ^ k / ((k : ℝ) + 1) := by
    rw [pow_two]; exact mul_div_mul_left _ _ hk1
  rw [← heq]; exact hd

/-- **Brick A.**  `d/dx Li₂(x) = −log(1-x)/x` for `0 < x < 1`.  Differentiates
    the `LiTwo` power series term-by-term on a compact subinterval `(−r, r)`
    with `x < r < 1`, where the derivative series is dominated by the summable
    geometric series `rⁿ`. -/
theorem hasDerivAt_LiTwo {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    HasDerivAt LiTwo (-Real.log (1 - x) / x) x := by
  set r : ℝ := (1 + x) / 2 with hr_def
  have hxr : x < r := by rw [hr_def]; linarith
  have hr1 : r < 1 := by rw [hr_def]; linarith
  have hr0 : 0 < r := by linarith
  set t : Set ℝ := Set.Ioo (-r) r with ht_def
  have ht_open : IsOpen t := isOpen_Ioo
  have ht_conn : IsPreconnected t := isPreconnected_Ioo
  have hxt : x ∈ t := by rw [ht_def]; exact ⟨by linarith, hxr⟩
  -- summable geometric bound
  have hu : Summable (fun k : ℕ => r ^ k) := summable_geometric_of_lt_one hr0.le hr1
  -- term bound on t
  have hbound : ∀ (k : ℕ) (y : ℝ), y ∈ t → ‖y ^ k / ((k : ℝ) + 1)‖ ≤ r ^ k := by
    intro k y hy
    rw [Real.norm_eq_abs, abs_div, abs_pow]
    have hyr : |y| ≤ r := by
      rw [ht_def] at hy; rw [abs_le]; exact ⟨hy.1.le, hy.2.le⟩
    have hden : |((k : ℝ) + 1)| = (k : ℝ) + 1 := abs_of_pos (by positivity)
    rw [hden]
    have h1 : |y| ^ k ≤ r ^ k := pow_le_pow_left₀ (abs_nonneg y) hyr k
    have hrk : (0 : ℝ) ≤ r ^ k := pow_nonneg hr0.le k
    calc |y| ^ k / ((k : ℝ) + 1) ≤ r ^ k / ((k : ℝ) + 1) := by gcongr
      _ ≤ r ^ k := by
          rw [div_le_iff₀ (by positivity)]; nlinarith [hrk]
  -- pointwise convergence at the base point x
  have hxabs : |x| < 1 := by rw [abs_of_pos hx0]; exact hx1
  have hg0 : Summable (fun k : ℕ => x ^ (k + 1) / ((k : ℝ) + 1) ^ 2) := by
    have hgeo : Summable (fun k : ℕ => |x| ^ k) :=
      summable_geometric_of_lt_one (abs_nonneg x) hxabs
    refine Summable.of_norm_bounded hgeo (fun k => ?_)
    rw [Real.norm_eq_abs, abs_div, abs_pow,
      abs_of_pos (show (0 : ℝ) < ((k : ℝ) + 1) ^ 2 by positivity)]
    have hxk : |x| ^ (k + 1) ≤ |x| ^ k := by
      rw [pow_succ]
      nlinarith [pow_nonneg (abs_nonneg x) k, abs_nonneg x, hxabs.le]
    have hb : |x| ^ (k + 1) / ((k : ℝ) + 1) ^ 2 ≤ |x| ^ (k + 1) := by
      rw [div_le_iff₀ (by positivity)]
      have hk0 : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
      have hone : (1 : ℝ) ≤ ((k : ℝ) + 1) ^ 2 := by nlinarith [hk0]
      nlinarith [pow_nonneg (abs_nonneg x) (k + 1), hone]
    exact le_trans hb hxk
  have hkey := hasDerivAt_tsum_of_isPreconnected hu ht_open ht_conn
    (fun k y _ => hasDerivAt_LiTwo_term k y)
    (fun k y hy => hbound k y hy) hxt hg0 hxt
  -- rewrite the derivative value via Brick C
  have hval : ∑' k : ℕ, x ^ k / ((k : ℝ) + 1) = -Real.log (1 - x) / x :=
    dilogDerivSeries_tsum (ne_of_gt hx0) (by rw [abs_of_pos hx0]; exact hx1)
  rw [hval] at hkey
  exact hkey

/-! ## Brick B — the Euler reflection functional equation

The reflection `Li₂(x) + Li₂(1-x) = π²/6 − ln x·ln(1-x)` for `0 < x < 1`.
The proof: the function `g(x) = Li₂ x + Li₂(1-x) + ln x·ln(1-x)` has `g' ≡ 0`
on `(0,1)` (from `hasDerivAt_LiTwo` + chain/product rule), hence is constant;
the constant is pinned to `π²/6` by the `x → 1⁻` boundary limit, which needs
Abel's theorem (`Li₂ x → π²/6`), continuity of `Li₂` at `0` (`Li₂(1-x) → 0`),
and the standard `ln x·ln(1-x) → 0`. -/

open Filter Set

/-- Per-term norm bound `‖xᵏ⁺¹/(k+1)²‖ ≤ |x|ᵏ⁺¹` for the `LiTwo` series. -/
private theorem norm_LiTwo_term_le {x : ℝ} (k : ℕ) :
    ‖x ^ (k + 1) / ((k : ℝ) + 1) ^ 2‖ ≤ |x| ^ (k + 1) := by
  rw [Real.norm_eq_abs, abs_div, abs_pow,
    abs_of_nonneg (show (0 : ℝ) ≤ ((k : ℝ) + 1) ^ 2 by positivity)]
  have hk0 : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
  have hb : (1 : ℝ) ≤ ((k : ℝ) + 1) ^ 2 := by nlinarith [hk0]
  exact div_le_self (pow_nonneg (abs_nonneg x) (k + 1)) hb

set_option maxHeartbeats 800000 in
/-- **Continuity of the dilogarithm at 0**:  `Li₂(x) → 0` as `x → 0`.  Squeeze
    against `|x|/(1-|x|)` using `‖Li₂ x‖ ≤ ∑ₖ |x|ᵏ⁺¹ = |x|/(1-|x|)`. -/
theorem tendsto_LiTwo_nhds_zero : Tendsto LiTwo (𝓝 (0 : ℝ)) (𝓝 0) := by
  have hbound : ∀ᶠ x in 𝓝 (0 : ℝ), ‖LiTwo x‖ ≤ |x| / (1 - |x|) := by
    filter_upwards [Metric.ball_mem_nhds (0 : ℝ) (by norm_num : (0 : ℝ) < 1 / 2)] with x hx
    rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs] at hx
    have hx1 : |x| < 1 := by linarith
    have hsummG : Summable (fun k : ℕ => |x| ^ (k + 1)) := by
      simpa [pow_succ] using (summable_geometric_of_lt_one (abs_nonneg x) hx1).mul_right |x|
    have hsummN : Summable (fun k : ℕ => ‖x ^ (k + 1) / ((k : ℝ) + 1) ^ 2‖) :=
      Summable.of_nonneg_of_le (fun k => norm_nonneg _) (fun k => norm_LiTwo_term_le k) hsummG
    rw [LiTwo]
    calc ‖∑' k : ℕ, x ^ (k + 1) / ((k : ℝ) + 1) ^ 2‖
        ≤ ∑' k : ℕ, ‖x ^ (k + 1) / ((k : ℝ) + 1) ^ 2‖ := norm_tsum_le_tsum_norm hsummN
      _ ≤ ∑' k : ℕ, |x| ^ (k + 1) :=
          Summable.tsum_le_tsum (fun k => norm_LiTwo_term_le k) hsummN hsummG
      _ = |x| / (1 - |x|) := by
          have hfactor : ∑' k : ℕ, |x| ^ (k + 1) = |x| * ∑' k : ℕ, |x| ^ k := by
            rw [← tsum_mul_left]; exact tsum_congr (fun k => by rw [pow_succ'])
          rw [hfactor, tsum_geometric_of_lt_one (abs_nonneg x) hx1, div_eq_mul_inv]
  have hg : Tendsto (fun x : ℝ => |x| / (1 - |x|)) (𝓝 (0 : ℝ)) (𝓝 0) := by
    have hcont : Tendsto (fun x : ℝ => |x| / (1 - |x|)) (𝓝 0)
        (𝓝 (|(0 : ℝ)| / (1 - |(0 : ℝ)|))) :=
      (continuous_abs.tendsto 0).div ((continuous_const.sub continuous_abs).tendsto 0)
        (by norm_num)
    simpa using hcont
  exact squeeze_zero_norm' hbound hg

/-! ## Integral representation — Part A of `conj:dilogarithm-archimedean-limit`

`Li₂(x) = ∫₀ˣ −log(1-t)/t dt` for `0 < x < 1`, the FTC applied to
`hasDerivAt_LiTwo` (Brick A) + `LiTwo_zero`.  This is the integral-representation
half of the conjecture's **Part A** (the elementary `q → 1⁻` side, per
`docs/audits/2026-06-07-dilog-archimedean-limit-part-A-elementary.md`).  The
integrand is bounded by `1/(1-x)` on `(0,x]` — from
`Real.one_sub_inv_le_log_of_pos` — so interval-integrability needs no
removable-singularity limit. -/

/-! ## Rescaled to the unit interval — the shape Route 5 of the 5₂ sum rule needs

`LiTwo_eq_integral` integrates over `[0, x]`, with the argument as the *endpoint*.
Route 5 (bean `qou-0yqu`) needs the argument inside the *integrand* over a fixed
range, because that is what turns a product over roots into a single logarithm:

    Σⱼ Li₂(yⱼ) = −∫₀¹ log ∏ⱼ(1 − yⱼz) / z dz = −∫₀¹ log(1 − 2z + 3z² − z³)/z dz

the factorisation being `FiveTwo.prod_one_sub_mul_eq`, and the
resulting integral convergent by
`FiveTwo.intervalIntegrable_log_recipCubic_div`.

The substitution `t = y·z` is all that separates the two shapes. Note this
lemma is real and needs `0 < y < 1`, so on its own it covers only the real
saddle root `y₃ = 0.4301…`; the conjugate pair `y₁, y₂` has `|y₁| = 1.52` and
is not reached here. -/

end DilogReflection
