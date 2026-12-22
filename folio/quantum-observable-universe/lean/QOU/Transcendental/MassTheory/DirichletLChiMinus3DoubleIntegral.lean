import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.FigureEightVolumeIrrationalOfLOneIndepOverQSqrt3

/-!
# `L(2, χ₋₃)` as a double integral (the base point of Zagier's case-C family)

**Proved (no hypothesis):**
`L(2, χ₋₃) = ∫₀¹ ∫₀¹ dx dy / (1 + xy + x²y²)`, hence
`Vol(S³ ∖ 4₁) = (3√3/2) ∫₀¹ ∫₀¹ dx dy / (1 + xy + x²y²)`.

Proof: `1/(1+t+t²) = (1−t)/(1−t³) = ∑ₖ (1−t) t^{3k}` for `0 ≤ t < 1`, with
non-negative terms, and `∫₀¹∫₀¹ (1−xy)(xy)^{3k} = 1/(3k+1)² − 1/(3k+2)²`.  The
two sum–integral swaps use `integral_tsum_of_summable_integral_norm`.

Context.  This is `F(0)` for the family
`F(x) = ∫∫ (1+st+s²t²) / ((1+st+s²t²)² − 9st(1−s³)(1−t³)x) ds dt`, which
satisfies `x(1−x)(1−9x)F″ + (1−20x+27x²)F′ + (9x−3)F = −2` (Zagier's
Apéry-like case C, as used by Calegari–Dimitrov–Tang, arXiv:2408.15403; the
ODE was checked numerically to second order, not proved here).  It is also the
Beukers-type starting point of the linear forms in
`/mnt/project-files/vol41-transcendence-2026-12-04/habiro-route.md`.

Archimedean step: T3 `hasSum_lTerm`. The remaining 5 statement(s) of this file are one per module in the `DirichletLChiMinus3DoubleIntegral/` chain; import `QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral.VolFigureEightSeriesEqDoubleIntegral` for all of them.

-/

namespace QOU.Transcendental.Volumes

open Real MeasureTheory intervalIntegral Set

/-- The `k`-th term of `1/(1+t+t²) = ∑ (1-t) t^{3k}`. -/
noncomputable def lTerm (k : ℕ) (t : ℝ) : ℝ := (1 - t) * t ^ (3 * k)

lemma lTerm_nonneg (k : ℕ) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : 0 ≤ lTerm k t :=
  mul_nonneg (by linarith) (pow_nonneg h0 _)

lemma hasSum_lTerm {t : ℝ} (h0 : 0 ≤ t) (h1 : t < 1) :
    HasSum (fun k => lTerm k t) (1 / (1 + t + t ^ 2)) := by
  have hg := hasSum_geometric_of_lt_one (pow_nonneg h0 3) (pow_lt_one₀ h0 h1 (by norm_num))
  have := hg.mul_left (1 - t)
  convert this using 1
  · funext k; simp [lTerm, pow_mul]
  · have h1t : (1 - t) ≠ 0 := by linarith
    have hq : (1 + t + t ^ 2) ≠ 0 := by positivity
    have h3 : (1 - t ^ 3) = (1 - t) * (1 + t + t ^ 2) := by ring
    rw [h3]; field_simp

/-- Inner integral of a term: `∫₀¹ (1-xy)(xy)^{3k} dy = x^{3k}/(3k+1) − x^{3k+1}/(3k+2)`. -/
noncomputable def hTerm (k : ℕ) (x : ℝ) : ℝ :=
  x ^ (3 * k) / (3 * (k : ℝ) + 1) - x ^ (3 * k + 1) / (3 * (k : ℝ) + 2)

lemma integral_lTerm_y (k : ℕ) (x : ℝ) :
    ∫ y in (0 : ℝ)..1, lTerm k (x * y) = hTerm k x := by
  have hf : (fun y => lTerm k (x * y)) =
      fun y => x ^ (3 * k) * y ^ (3 * k) - x ^ (3 * k + 1) * y ^ (3 * k + 1) := by
    funext y; simp only [lTerm]; ring
  rw [hf, intervalIntegral.integral_sub, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const_mul, integral_pow, integral_pow]
  · simp only [hTerm]; push_cast; ring
  · exact (continuous_const.mul (continuous_pow _)).intervalIntegrable _ _
  · exact (continuous_const.mul (continuous_pow _)).intervalIntegrable _ _

lemma hTerm_nonneg (k : ℕ) {x : ℝ} (h0 : 0 ≤ x) (_h1 : x ≤ 1) : 0 ≤ hTerm k x := by
  rw [← integral_lTerm_y]
  apply intervalIntegral.integral_nonneg (by norm_num)
  intro y hy
  exact lTerm_nonneg k (mul_nonneg h0 hy.1) (by nlinarith [hy.1, hy.2])

lemma hTerm_le (k : ℕ) {x : ℝ} (h0 : 0 ≤ x) (_h1 : x ≤ 1) : hTerm k x ≤ (x ^ 3) ^ k := by
  have hk : (1 : ℝ) ≤ 3 * k + 1 := by have : (0:ℝ) ≤ k := k.cast_nonneg; linarith
  have hp : 0 ≤ x ^ (3 * k) := pow_nonneg h0 _
  have hq : 0 ≤ x ^ (3 * k + 1) / (3 * (k : ℝ) + 2) := by positivity
  have : x ^ (3 * k) / (3 * (k : ℝ) + 1) ≤ x ^ (3 * k) := div_le_self hp hk
  simp only [hTerm, ← pow_mul]
  linarith


end QOU.Transcendental.Volumes
