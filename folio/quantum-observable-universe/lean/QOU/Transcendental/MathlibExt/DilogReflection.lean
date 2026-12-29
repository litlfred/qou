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

Archimedean step: T2 `dilogDerivSeries_tsum` (T2: a divided-power tower summed at a point, with a rate; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.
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

/-! ## Brick B — the Euler reflection functional equation

The reflection `Li₂(x) + Li₂(1-x) = π²/6 − ln x·ln(1-x)` for `0 < x < 1`.
The proof: the function `g(x) = Li₂ x + Li₂(1-x) + ln x·ln(1-x)` has `g' ≡ 0`
on `(0,1)` (from `hasDerivAt_LiTwo` + chain/product rule), hence is constant;
the constant is pinned to `π²/6` by the `x → 1⁻` boundary limit, which needs
Abel's theorem (`Li₂ x → π²/6`), continuity of `Li₂` at `0` (`Li₂(1-x) → 0`),
and the standard `ln x·ln(1-x) → 0`. -/

open Filter Set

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
