import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Probability.Distributions.Gaussian.Real
import QOU.Transcendental.Probability.QPlancherelCharFun

/-!
# The Gaussian vector with covariance `δᵢⱼ pᵢ - pᵢ pⱼ`

Let `0 < q < 1`, `pᵢ = (1 - q) qⁱ` for `i < k` and `p_k' = q^k`. With independent standard Gaussian
variables `Z₀, …, Z_k` put `Yᵢ = ∑ₐ √pₐ (δₐᵢ - pᵢ) Zₐ`. The law of `Y` is `rowGaussian q k`. Every
linear combination `∑ tᵢ Yᵢ` has the centred Gaussian law of variance
`∑ᵢⱼ tᵢ tⱼ (δᵢⱼ pᵢ - pᵢ pⱼ)` (`map_rowGaussian`, `rowVar_eq_sum`), so `Y` is the centred Gaussian
vector with covariance `δᵢⱼ pᵢ - pᵢ pⱼ`.

Archimedean step: T3 integral_exp_rowGaussian

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 2.
-/

set_option autoImplicit false

open Finset MeasureTheory ProbabilityTheory

namespace QOU.QPlancherelProcess

/-- Extension by zero of a vector to a sequence. -/
def extend {k : ℕ} (t : Fin k → ℝ) (j : ℕ) : ℝ := if h : j < k then t ⟨j, h⟩ else 0

theorem extend_coe {k : ℕ} (t : Fin k → ℝ) (i : Fin k) : extend t i = t i := by
  rw [extend, dif_pos i.2]

theorem sum_range_extend {k : ℕ} (F : ℕ → ℝ) (t : Fin k → ℝ) :
    ∑ i ∈ range k, F i * extend t i = ∑ i : Fin k, F i * t i := by
  rw [← Fin.sum_univ_eq_sum_range fun i => F i * extend t i]
  exact sum_congr rfl fun i _ => by rw [extend_coe]

/-- The variance is the quadratic form of the matrix `δᵢⱼ pᵢ - pᵢ pⱼ`. -/
theorem rowVar_eq_sum (q : ℝ) {k : ℕ} (t : Fin k → ℝ) :
    rowVar q k (extend t) = ∑ i : Fin k, ∑ j : Fin k, t i * t j *
      ((if i = j then letterWeight q i else 0) - letterWeight q i * letterWeight q j) := by
  have h1 : ∑ i ∈ range k, letterWeight q i * extend t i ^ 2 =
      ∑ i : Fin k, letterWeight q i * t i ^ 2 := by
    rw [← Fin.sum_univ_eq_sum_range fun i => letterWeight q i * extend t i ^ 2]
    exact sum_congr rfl fun i _ => by rw [extend_coe]
  rw [rowVar, h1, sum_range_extend, sq, sum_mul_sum, ← sum_sub_distrib]
  refine sum_congr rfl fun i _ => ?_
  simp only [mul_sub, sum_sub_distrib, mul_ite, mul_zero, sum_ite_eq, mem_univ, if_true]
  congr 1
  · ring
  · exact sum_congr rfl fun j _ => by ring

/-- The linear map `z ↦ (∑ₐ √pₐ (δₐᵢ - pᵢ) zₐ)ᵢ`. -/
noncomputable def gaussianMap (q : ℝ) (k : ℕ) (z : Fin (k + 1) → ℝ) (i : Fin k) : ℝ :=
  ∑ a : Fin (k + 1), √(merged q k a) * ((if (a : ℕ) = i then 1 else 0) - letterWeight q i) * z a

theorem continuous_gaussianMap (q : ℝ) (k : ℕ) : Continuous (gaussianMap q k) := by
  unfold gaussianMap
  fun_prop

/-- The centred Gaussian vector with covariance `δᵢⱼ pᵢ - pᵢ pⱼ`. -/
noncomputable def rowGaussian (q : ℝ) (k : ℕ) : ProbabilityMeasure (Fin k → ℝ) :=
  ⟨(Measure.pi fun _ : Fin (k + 1) => gaussianReal 0 1).map (gaussianMap q k),
    Measure.isProbabilityMeasure_map (continuous_gaussianMap q k).measurable.aemeasurable⟩

theorem sum_mul_gaussianMap (q : ℝ) {k : ℕ} (t : Fin k → ℝ) (z : Fin (k + 1) → ℝ) :
    ∑ i, t i * gaussianMap q k z i =
      ∑ a : Fin (k + 1), √(merged q k a) * centred q k (extend t) a * z a := by
  simp only [gaussianMap, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun a _ => ?_
  have h : centred q k (extend t) a =
      ∑ i : Fin k, t i * ((if (a : ℕ) = i then 1 else 0) - letterWeight q i) := by
    simp only [mul_sub, sum_sub_distrib]
    rw [centred, sum_range_extend, sum_congr rfl fun (i : Fin k) _ =>
      mul_comm (letterWeight q i) (t i)]
    congr 1
    split_ifs with ha
    · rw [sum_eq_single (⟨a, ha⟩ : Fin k) (fun i _ hi => by
        rw [if_neg fun e => hi (Fin.ext e.symm), mul_zero]) fun hi => (hi (mem_univ _)).elim,
        if_pos rfl, mul_one, extend, dif_pos ha]
    · exact (sum_eq_zero fun i _ => by
        rw [if_neg fun e => ha (by rw [e]; exact i.2), mul_zero]).symm
  rw [h, mul_sum, sum_mul]
  exact sum_congr rfl fun i _ => by ring

/-- **The characteristic function of the Gaussian vector.** -/
-- Ref: [feray-meliot2012] Theorem 2
theorem integral_exp_rowGaussian {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {k : ℕ} (t : Fin k → ℝ) :
    ∫ y, Complex.exp ((∑ i, t i * y i : ℝ) * Complex.I) ∂(rowGaussian q k : Measure (Fin k → ℝ)) =
      Complex.exp (-(rowVar q k (extend t) / 2 : ℝ)) := by
  rw [rowGaussian, ProbabilityMeasure.coe_mk,
    integral_map (continuous_gaussianMap q k).measurable.aemeasurable
      (Continuous.aestronglyMeasurable (by fun_prop))]
  simp only [sum_mul_gaussianMap]
  set c : Fin (k + 1) → ℝ := fun a => √(merged q k a) * centred q k (extend t) a with hc
  have h : ∀ z : Fin (k + 1) → ℝ, Complex.exp ((∑ a, c a * z a : ℝ) * Complex.I) =
      ∏ a, Complex.exp (c a * z a * Complex.I) := fun z => by
    rw [← Complex.exp_sum, Complex.ofReal_sum, sum_mul]
    simp only [Complex.ofReal_mul]
  change ∫ z : Fin (k + 1) → ℝ, Complex.exp ((∑ a, c a * z a : ℝ) * Complex.I)
    ∂(Measure.pi fun _ => gaussianReal 0 1) = _
  simp only [h]
  rw [integral_fintype_prod_eq_prod (fun a (x : ℝ) => Complex.exp (c a * x * Complex.I))]
  have hg : ∀ a, ∫ x : ℝ, Complex.exp (c a * x * Complex.I) ∂gaussianReal 0 1 =
      Complex.exp (-(c a ^ 2 / 2 : ℝ)) := fun a => by
    rw [← charFun_apply_real, charFun_gaussianReal]
    congr 1
    push_cast
    ring
  simp only [hg]
  rw [← Complex.exp_sum]
  congr 1
  have hv : ∑ a, c a ^ 2 = rowVar q k (extend t) := by
    rw [← sum_merged_centred_sq,
      ← Fin.sum_univ_eq_sum_range fun a => merged q k a * centred q k (extend t) a ^ 2]
    refine sum_congr rfl fun a _ => ?_
    have hm : 0 ≤ merged q k a := by
      rw [merged]
      split_ifs
      exacts [letterWeight_nonneg h0 h1 a, pow_nonneg h0.le k]
    rw [hc, mul_pow, Real.sq_sqrt hm]
  rw [← hv]
  push_cast
  rw [sum_div, ← sum_neg_distrib]

/-- Every linear combination of the coordinates is a centred Gaussian variable. -/
-- Ref: [feray-meliot2012] Theorem 2
theorem map_rowGaussian {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {k : ℕ} (t : Fin k → ℝ) :
    (rowGaussian q k : Measure (Fin k → ℝ)).map (fun y => ∑ i, t i * y i) =
      gaussianReal 0 (rowVar q k (extend t)).toNNReal := by
  have hm : Measurable fun y : Fin k → ℝ => ∑ i, t i * y i :=
    Continuous.measurable (by fun_prop)
  have := Measure.isProbabilityMeasure_map (μ := (rowGaussian q k : Measure (Fin k → ℝ)))
    hm.aemeasurable
  refine Measure.ext_of_charFun (funext fun s => ?_)
  rw [charFun_apply_real, integral_map hm.aemeasurable
    (Continuous.aestronglyMeasurable (by fun_prop)), charFun_gaussianReal]
  have h := integral_exp_rowGaussian h0 h1 fun i => s * t i
  have e1 : ∀ y : Fin k → ℝ, ((∑ i, s * t i * y i : ℝ) : ℂ) = s * (∑ i, t i * y i : ℝ) :=
    fun y => by
      rw [← Complex.ofReal_mul, mul_sum]
      exact congrArg _ (sum_congr rfl fun i _ => by ring)
  simp only [e1] at h
  rw [h]
  have hv : ((rowVar q k (extend t)).toNNReal : ℂ) = (rowVar q k (extend t) : ℂ) := by
    exact_mod_cast congrArg Complex.ofReal (Real.coe_toNNReal _ (rowVar_nonneg h0 h1 k _))
  have e2 : rowVar q k (extend fun i => s * t i) = s ^ 2 * rowVar q k (extend t) := by
    rw [rowVar_eq_sum, rowVar_eq_sum, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_sum]
    exact sum_congr rfl fun j _ => by ring
  rw [hv, e2]
  congr 1
  push_cast
  ring

end QOU.QPlancherelProcess
