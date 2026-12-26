/-
# The complex dilogarithm `Li₂ : ℂ → ℂ` — the Mathlib gap, filled on the disc

**Mathlib has no polylogarithm at all** (checked 2026-08-06: no `Polylog`, no
`dilog`, no `Real.dilog`). QOU already carries a *real* one —
`QPochhammer.LiTwo : ℝ → ℝ` with `LiTwo_reflection'` proved sorry-free on
`(0,1)` — but the 5₂ saddle sum rule needs `Li₂` at **complex** arguments, and
that is what this file starts.

## Why the complex case is needed

The three roots of the 5₂ saddle cubic `y³ − 2y² + 3y − 1` are

    y₃ = 0.4301597…          real, in (0,1)   — covered by the real `LiTwo`
    y₁ = 0.78492 + 1.30714i  complex, |y₁| = 1.52 > 1
    y₂ = conj y₁

so exactly one of the three is in reach of the existing real theory. See bean
`qou-ph1k`.

## Scope of THIS file — honest

Defines `cLiTwo` by its defining power series and proves, all sorry-free:

* **convergence** — `cLiTwo_term_norm_le`, `cLiTwo_summable`: the series
  converges on the open unit disc;
* **analyticity** — `cLiTwo_radius_ge_one`, `cLiTwo_hasFPowerSeriesOnBall`,
  `cLiTwo_analyticOnNhd`: it *is* a power series there, so `cLiTwo` is
  analytic on the open unit disc;
* **the reflection identity's domain** — `norm_lt_one_of_mem_ball_half`,
  `one_sub_mem_ball_half`, `re_pos_of_mem_ball_half`,
  `mem_slitPlane_of_mem_ball_half`, and the four `…_ball_half` analyticity
  lemmas: on `Metric.ball (1/2) (1/2)` all four ingredients of the reflection
  identity are simultaneously analytic;
* **the integral representation** — `cLiTwo_eq_intervalIntegral`:
  `Li₂(y) = −∫₀¹ log(1 − yz)/z dz` on the disc, by termwise integration
  (dominated convergence with the geometric bound `‖y‖^(k+1)`). This is the
  form that continues past `‖y‖ = 1`, since the integral converges for every
  `y ∉ [1,∞)` while the series does not.

and finally `cLiTwoExt`, the integral *as a definition*, which is what reaches
past the disc.

It does **not** provide:

* agreement with the real `QPochhammer.LiTwo` on ℝ (deliberately: that
  import would tie this file to QOU and defeat the upstreaming goal below —
  it lives in `QOU.Archimedean.ComplexDilogBridge` instead, together with the
  complex Euler reflection identity `cLiTwo_reflection`, proved there on
  `ball(½,½)`);
* **analyticity of `cLiTwoExt` on `ℂ ∖ [1,∞)`** — so calling it "the analytic
  continuation" is, in this file, a name backed by agreement on the disc plus
  the standard definition, not a theorem. Needs differentiation under the
  integral sign;
* the inversion formula `Li₂ z + Li₂ (1/z) = −π²/6 − ½·log(−z)²`. Note this is
  **false** for `cLiTwo` at `‖z‖ > 1` (junk-valued `0` there), which is
  precisely why `cLiTwoExt` exists.

**None of those is stubbed** — no `sorry`, no `True`-valued placeholder, no
axiom. The file asserts only what it proves. Remaining work: `qou-ph1k`,
`qou-gkco`.

This still does **not** discharge `hrefl` in
`FiveTwo.sum_reflection_of_branch`, which needs the reflection
identity at `y₁` (`‖y₁‖ = 1.52`) — outside `ball(½,½)`.

## Upstreaming

This is deliberately written in Mathlib style (series definition, `Summable`
lemmas, no QOU-specific dependencies beyond Mathlib itself) so it can be
offered upstream once the continuation and reflection land. Upstreaming is
premature until then and has no bean of its own; it is recorded as a follow-on
inside `qou-gkco`. (An earlier revision of this line cited a bean `qou-mlib`
that was never created — corrected 2026-08-06.)

-- Ref: [leitner2026] bean qou-ph1k; docs/coordination/1ppq-qbeta.md 2026-08-02
-- Ref: [lewin1981] Polylogarithms and Associated Functions, L. Lewin

Archimedean step: T1 `cLiTwo_analyticOnNhd` (T1: analyticity in a continuous variable; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.

Archimedean step: T3 `cLiTwo_zero`. The remaining 22 statement(s) of this file are one per module in the `ComplexDilogarithm/` chain; import `QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm` for all of them.

-/
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

namespace QOU.MathlibExt

open Complex


/-- The complex dilogarithm as its defining power series,
`Li₂ z = ∑_{k ≥ 0} z^(k+1)/(k+1)²`.

Indexed from `k = 0` with numerator `z^(k+1)` so the `k`-th term is
`z^(k+1)/(k+1)²`, matching `QPochhammer.LiTwo` term by term. Outside the
closed unit disc the `tsum` is `0` by Mathlib's junk-value convention; the
lemmas below are all guarded by a disc hypothesis. -/
noncomputable def cLiTwo (z : ℂ) : ℂ :=
  ∑' k : ℕ, z ^ (k + 1) / ((k : ℂ) + 1) ^ 2

@[simp] theorem cLiTwo_zero : cLiTwo 0 = 0 := by
  unfold cLiTwo
  simp

/-- The coefficients of `Li₂` in standard indexing: `c₀ = 0`, `cₙ = 1/n²`. -/
noncomputable def cLiTwoCoeff (n : ℕ) : ℂ := if n = 0 then 0 else ((n : ℂ) ^ 2)⁻¹


@[simp] theorem cLiTwoCoeff_zero : cLiTwoCoeff 0 = 0 := by simp [cLiTwoCoeff]


theorem cLiTwoCoeff_succ (k : ℕ) :
    cLiTwoCoeff (k + 1) = (((k : ℂ) + 1) ^ 2)⁻¹ := by
  simp only [cLiTwoCoeff, Nat.succ_ne_zero, if_false]
  push_cast
  ring_nf


/-- Every coefficient has norm `≤ 1`: `c₀ = 0` and `‖1/n²‖ = 1/n² ≤ 1`. -/
theorem cLiTwoCoeff_norm_le_one (n : ℕ) : ‖cLiTwoCoeff n‖ ≤ 1 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  · have h1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hk : (1 : ℝ) ≤ ‖(n : ℂ)‖ ^ 2 := by
      rw [Complex.norm_natCast]; nlinarith
    simp only [cLiTwoCoeff, hn.ne', if_false, norm_inv, norm_pow]
    exact inv_le_one_of_one_le₀ hk


/-- **Step 2 of the analyticity route (bean `qou-gkco`): radius `≥ 1`.**

Immediate from `cLiTwoCoeff_norm_le_one` via `le_radius_of_bound` at `r = 1`,
with no ratio test needed. Combined with `cLiTwo_eq_tsum_coeff`, this says the
defining series of `cLiTwo` is a genuine power series on the open unit disc.

Step 3 — upgrading this to `AnalyticOnNhd ℂ cLiTwo (Metric.ball 0 1)`, which
is what the identity theorem needs — is **not** done here. -/
theorem cLiTwo_radius_ge_one :
    1 ≤ (FormalMultilinearSeries.ofScalars ℂ cLiTwoCoeff).radius := by
  have h : ∀ n : ℕ,
      ‖FormalMultilinearSeries.ofScalars ℂ cLiTwoCoeff n‖ * ((1 : NNReal) : ℝ) ^ n ≤ 1 := by
    intro n
    rw [FormalMultilinearSeries.ofScalars_norm]
    simpa using cLiTwoCoeff_norm_le_one n
  simpa using FormalMultilinearSeries.le_radius_of_bound _ 1 h



end QOU.MathlibExt
