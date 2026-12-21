import QOU.Transcendental.QCalculus.ComplexDilogarithm.LogMulLogOneSubAnalyticOnNhdBallHalf
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `ComplexDilogarithm`, step 16 of 23: `cLiTwo_eq_intervalIntegral`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwo_eq_intervalIntegral
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

open MeasureTheory in
/-- **The integral representation on the open unit disc.** -/
theorem cLiTwo_eq_intervalIntegral {y : ℂ} (hy : ‖y‖ < 1) :
    cLiTwo y = -∫ z in (0 : ℝ)..1, Complex.log (1 - y * (z : ℂ)) / (z : ℂ) := by
  set F : ℕ → ℝ → ℂ :=
    fun k z => y ^ (k + 1) * (z : ℂ) ^ k / ((k : ℂ) + 1) with hFdef
  -- (1) each term integrates to the corresponding coefficient of `cLiTwo`
  have hterm : ∀ k : ℕ,
      (∫ z in (0 : ℝ)..1, F k z) = y ^ (k + 1) / ((k : ℂ) + 1) ^ 2 := by
    intro k
    have hfun : (fun z : ℝ => F k z)
        = fun z : ℝ => (y ^ (k + 1) / ((k : ℂ) + 1)) * (((z ^ k : ℝ)) : ℂ) := by
      funext z
      simp only [hFdef]
      push_cast
      ring
    rw [hfun, intervalIntegral.integral_const_mul, intervalIntegral.integral_ofReal,
      integral_pow]
    have hk : ((k : ℂ) + 1) ≠ 0 := by
      have hcast : ((k : ℂ) + 1) = ((k + 1 : ℕ) : ℂ) := by push_cast; ring
      rw [hcast, Ne, Nat.cast_eq_zero]
      exact Nat.succ_ne_zero k
    push_cast
    field_simp
    ring
  -- (2) pointwise, the series sums to the integrand on `(0,1]`
  have hlim : ∀ t : ℝ, t ∈ Set.uIoc (0 : ℝ) 1 →
      HasSum (fun k => F k t) (-(Complex.log (1 - y * (t : ℂ)) / (t : ℂ))) := by
    intro t ht
    rw [Set.uIoc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at ht
    have ht0 : (0 : ℝ) < t := ht.1
    have ht1 : t ≤ 1 := ht.2
    have htne : ((t : ℂ)) ≠ 0 := by
      simpa using ne_of_gt ht0
    have hyt : ‖y * (t : ℂ)‖ < 1 := by
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos ht0]
      calc ‖y‖ * t ≤ ‖y‖ * 1 := by nlinarith [norm_nonneg y]
        _ = ‖y‖ := mul_one _
        _ < 1 := hy
    have hbase := Complex.hasSum_taylorSeries_neg_log hyt
    have hshift := (hasSum_nat_add_iff' 1).mpr hbase
    simp only [Finset.sum_range_one, pow_zero, Nat.cast_zero, div_zero, sub_zero] at hshift
    have hres := hshift.div_const ((t : ℂ))
    rw [neg_div] at hres
    have hfe : (fun k : ℕ => F k t)
        = fun n : ℕ => (y * (t : ℂ)) ^ (n + 1) / (((n + 1 : ℕ)) : ℂ) / (t : ℂ) := by
      funext k
      simp only [hFdef]
      have hcast : (((k + 1 : ℕ)) : ℂ) = (k : ℂ) + 1 := by push_cast; ring
      rw [hcast]
      field_simp
      ring
    rw [hfe]
    exact hres
  -- (3) dominated convergence
  have hmeas : ∀ k : ℕ, AEStronglyMeasurable (F k)
      (MeasureTheory.volume.restrict (Set.uIoc (0 : ℝ) 1)) := by
    intro k
    refine Continuous.aestronglyMeasurable ?_
    simp only [hFdef]
    fun_prop
  have hbound : ∀ k : ℕ, ∀ᵐ t ∂(MeasureTheory.volume : Measure ℝ),
      t ∈ Set.uIoc (0 : ℝ) 1 → ‖F k t‖ ≤ ‖y‖ ^ (k + 1) := by
    intro k
    refine Filter.Eventually.of_forall fun t ht => ?_
    rw [Set.uIoc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at ht
    have ht0 : (0 : ℝ) < t := ht.1
    have ht1 : t ≤ 1 := ht.2
    have hzk : |t| ^ k ≤ 1 := by
      rw [abs_of_pos ht0]
      exact pow_le_one₀ ht0.le ht1
    have hk1 : (1 : ℝ) ≤ ‖((k : ℂ) + 1)‖ := by
      have : ((k : ℂ) + 1) = ((k + 1 : ℕ) : ℂ) := by push_cast; ring
      rw [this, Complex.norm_natCast]
      exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Nat.succ_ne_zero k)
    have hkpos : (0 : ℝ) < ‖((k : ℂ) + 1)‖ := by linarith
    simp only [hFdef, norm_div, norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs]
    rw [div_le_iff₀ hkpos]
    nlinarith [pow_nonneg (norm_nonneg y) (k + 1), hzk, hk1,
      pow_nonneg (abs_nonneg t) k]
  have hsummable : Summable fun k : ℕ => ‖y‖ ^ (k + 1) := by
    simpa [pow_succ'] using (summable_geometric_of_lt_one (norm_nonneg y) hy).mul_left ‖y‖
  have hswap := intervalIntegral.hasSum_integral_of_dominated_convergence
    (bound := fun (k : ℕ) (_ : ℝ) => ‖y‖ ^ (k + 1)) (μ := MeasureTheory.volume)
    (a := (0 : ℝ)) (b := 1) hmeas hbound
    (Filter.Eventually.of_forall fun _ _ => hsummable)
    (intervalIntegrable_const)
    (Filter.Eventually.of_forall hlim)
  -- (4) match the two HasSum statements
  simp only [hterm] at hswap
  have hcli : HasSum (fun k : ℕ => y ^ (k + 1) / ((k : ℂ) + 1) ^ 2) (cLiTwo y) :=
    (cLiTwo_summable hy).hasSum
  rw [hcli.unique hswap, intervalIntegral.integral_neg]

/-! ### Past the disc: the integral as the definition

`cLiTwo` is a `tsum`, so outside the closed unit disc it is junk-valued `0` —
the *inversion* formula `Li₂ z + Li₂(1/z) = −π²/6 − ½Log(−z)²` is not merely
unproved for it, it is **false**. Anything that needs `Li₂` at `‖y‖ > 1` (the
5₂ saddle root `y₁`, `‖y₁‖ = 1.52`) has to use a different object.

`cLiTwoExt` below is that object: the standard integral definition, which makes
sense for every `y` such that `1 − yz ≠ 0` on `[0,1]` — in particular for all
`y ∉ [1,∞)` — with no reference to convergence of the series.

**Labelling — updated 2026-08-08.** `cLiTwoExt` agrees with `cLiTwo` on the open
disc (`cLiTwoExt_eq_cLiTwo`), and it is now **proved analytic** on `ℂ ∖ [1,∞)`
in `QOU/MathlibExt/ComplexDilogarithmDeriv.lean`
(`analyticOnNhd_cLiTwoExt`), by differentiation under the integral sign. So
"the analytic continuation" is a theorem, not a name.

This paragraph previously said analyticity was "not proved here … not a theorem
in this file". That is no longer true and the sentence would now be a false
claim in the corpus, which is why it is rewritten rather than left standing.
Uniqueness too: `eqOn_cLiTwoExt_of_eqOn_ball` in
`QOU/MathlibExt/ComplexDilogarithmUnique.lean` shows any analytic function on
`ℂ ∖ [1,∞)` agreeing with the series on the disc *is* `cLiTwoExt`, so it is
**the** continuation and not merely *a* one. Bean `qou-clx8`. -/

/-- The dilogarithm by its integral definition, valid past the unit disc.

    `Li₂(y) = −∫₀¹ log(1 − yz)/z dz`

Junk-valued (`0`) where the integrand fails to be integrable, per Mathlib's
convention; every lemma about it carries the relevant hypothesis. -/
noncomputable def cLiTwoExt (y : ℂ) : ℂ :=
  -∫ z in (0 : ℝ)..1, Complex.log (1 - y * (z : ℂ)) / (z : ℂ)


end QOU.MathlibExt
