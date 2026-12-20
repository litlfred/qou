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

lemma integral_hTerm (k : ℕ) :
    ∫ x in (0 : ℝ)..1, hTerm k x = 1 / ((3 * (k : ℝ) + 1) ^ 2) - 1 / ((3 * (k : ℝ) + 2) ^ 2) := by
  simp only [hTerm, div_eq_mul_inv]
  rw [intervalIntegral.integral_sub, intervalIntegral.integral_mul_const,
    intervalIntegral.integral_mul_const, integral_pow, integral_pow]
  · push_cast
    have h1 : (3 * (k : ℝ) + 1) ≠ 0 := by positivity
    have h2 : (3 * (k : ℝ) + 2) ≠ 0 := by positivity
    field_simp
    ring
  · exact ((continuous_pow _).mul continuous_const).intervalIntegrable _ _
  · exact ((continuous_pow _).mul continuous_const).intervalIntegrable _ _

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

lemma restrict_integral_eq_interval {f : ℝ → ℝ} :
    ∫ y in Ioc (0 : ℝ) 1, f y = ∫ y in (0 : ℝ)..1, f y :=
  (intervalIntegral.integral_of_le zero_le_one).symm

/-- For `0 ≤ x < 1`: `∫₀¹ dy/(1+xy+x²y²) = ∑ hTerm k x`. -/
lemma inner_integral_eq (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 1) :
    ∫ y in (0 : ℝ)..1, 1 / (1 + x * y + (x * y) ^ 2) = ∑' k, hTerm k x := by
  rw [intervalIntegral.integral_of_le zero_le_one]
  have hcongr : ∫ y in Ioc (0 : ℝ) 1, 1 / (1 + x * y + (x * y) ^ 2) =
      ∫ y in Ioc (0 : ℝ) 1, ∑' k, lTerm k (x * y) := by
    apply setIntegral_congr_fun measurableSet_Ioc
    intro y hy
    have ht0 : 0 ≤ x * y := mul_nonneg h0 hy.1.le
    have ht1 : x * y < 1 := by nlinarith [hy.1, hy.2]
    exact ((hasSum_lTerm ht0 ht1).tsum_eq).symm
  rw [hcongr, ← integral_tsum_of_summable_integral_norm]
  · congr 1; funext k
    rw [restrict_integral_eq_interval, integral_lTerm_y]
  · intro k
    exact ((continuous_const.sub (continuous_const.mul continuous_id)).mul
      ((continuous_const.mul continuous_id).pow _)).integrableOn_Icc.mono_set Ioc_subset_Icc_self
  · have heq : ∀ k, ∫ y in Ioc (0 : ℝ) 1, ‖lTerm k (x * y)‖ = hTerm k x := by
      intro k
      rw [← integral_lTerm_y, ← restrict_integral_eq_interval]
      apply setIntegral_congr_fun measurableSet_Ioc
      intro y hy
      exact Real.norm_of_nonneg (lTerm_nonneg k (mul_nonneg h0 hy.1.le) (by nlinarith [hy.1, hy.2]))
    simp_rw [heq]
    exact Summable.of_nonneg_of_le (fun k => hTerm_nonneg k h0 h1.le)
      (fun k => hTerm_le k h0 h1.le)
      (summable_geometric_of_lt_one (pow_nonneg h0 3) (pow_lt_one₀ h0 h1 (by norm_num)))

/-- **`L(2, χ₋₃) = ∫₀¹∫₀¹ dx dy / (1 + xy + x²y²)`.** -/
theorem dirichletL_eq_double_integral :
    dirichletLChiMinus3Two =
      ∫ x in (0 : ℝ)..1, ∫ y in (0 : ℝ)..1, 1 / (1 + x * y + (x * y) ^ 2) := by
  rw [intervalIntegral.integral_of_le zero_le_one, integral_Ioc_eq_integral_Ioo]
  have hcongr : ∫ x in Ioo (0 : ℝ) 1, ∫ y in (0 : ℝ)..1, 1 / (1 + x * y + (x * y) ^ 2) =
      ∫ x in Ioo (0 : ℝ) 1, ∑' k, hTerm k x := by
    apply setIntegral_congr_fun measurableSet_Ioo
    intro x hx
    exact inner_integral_eq x hx.1.le hx.2
  have hIoo : ∀ {f : ℝ → ℝ}, ∫ x in Ioo (0 : ℝ) 1, f x = ∫ x in (0 : ℝ)..1, f x := by
    intro f
    rw [intervalIntegral.integral_of_le zero_le_one, integral_Ioc_eq_integral_Ioo]
  have hcont : ∀ k, Continuous (hTerm k) := by
    intro k
    unfold hTerm
    fun_prop
  rw [hcongr, ← integral_tsum_of_summable_integral_norm]
  · unfold dirichletLChiMinus3Two
    congr 1; funext k
    rw [hIoo, integral_hTerm]
  · intro k
    exact (hcont k).integrableOn_Icc.mono_set Ioo_subset_Icc_self
  · have heq : ∀ k, ∫ x in Ioo (0 : ℝ) 1, ‖hTerm k x‖ =
        1 / ((3 * (k : ℝ) + 1) ^ 2) - 1 / ((3 * (k : ℝ) + 2) ^ 2) := by
      intro k
      rw [← integral_hTerm, ← hIoo]
      apply setIntegral_congr_fun measurableSet_Ioo
      intro x hx
      exact Real.norm_of_nonneg (hTerm_nonneg k hx.1.le hx.2.le)
    simp_rw [heq]
    exact summable_L_terms

/-- **`Vol(4₁) = (3√3/2) ∫₀¹∫₀¹ dx dy / (1 + xy + x²y²)`.** -/
theorem volFigureEightSeries_eq_double_integral :
    volFigureEightSeries = 3 * √3 / 2 *
      ∫ x in (0 : ℝ)..1, ∫ y in (0 : ℝ)..1, 1 / (1 + x * y + (x * y) ^ 2) := by
  rw [volFigureEightSeries_eq_L, dirichletL_eq_double_integral]

end QOU.Transcendental.Volumes
