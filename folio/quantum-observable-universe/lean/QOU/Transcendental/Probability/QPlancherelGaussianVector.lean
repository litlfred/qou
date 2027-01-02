import BraidKnotOctonion.QPlancherelCovariance
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Probability.Distributions.Gaussian.Real

/-!
# The Gaussian vector with covariance `δᵢⱼ pᵢ - pᵢ pⱼ`

Let `0 < q < 1`, `pₐ = (1 - q) qᵃ` for `a < k` and `P_k = q^k`, `Pₐ = pₐ`. With independent
standard Gaussian variables `Z₀, …, Z_k` put `Yᵢ = ∑ₐ √Pₐ (δₐᵢ - pᵢ) Zₐ`. The law of `Y` is
`rowGaussian q k`, and `E e^{i ⟨t, Y⟩} = e^{-V/2}`,
`V = ∑ᵢⱼ tᵢ tⱼ (δᵢⱼ pᵢ - pᵢ pⱼ)` (`rowVar_eq_sum`).

Archimedean step: T3 integral_exp_rowGaussian

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 2.
-/

set_option autoImplicit false

open Finset MeasureTheory ProbabilityTheory

namespace QOU.QPlancherelProcess

/-- The centred Gaussian vector with covariance `δᵢⱼ pᵢ - pᵢ pⱼ`. -/
noncomputable def rowGaussian (q : ℝ) (k : ℕ) : ProbabilityMeasure (Fin k → ℝ) :=
  ⟨(Measure.pi fun _ : Fin (k + 1) => gaussianReal 0 1).map
    (gaussianMap q (fun a => √(merged q k a)) k),
    (Measure.isProbabilityMeasure_map_iff (Continuous.measurable (by
      unfold gaussianMap; fun_prop)).aemeasurable).2 inferInstance⟩

/-- **The characteristic function of the Gaussian vector.** -/
-- Ref: [feray-meliot2012] Theorem 2
theorem integral_exp_rowGaussian {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {k : ℕ} (t : Fin k → ℝ) :
    ∫ y, Complex.exp ((∑ i, t i * y i : ℝ) * Complex.I) ∂(rowGaussian q k : Measure (Fin k → ℝ)) =
      Complex.exp (-(rowVar q k (extend t) / 2 : ℝ)) := by
  have hcont : Continuous (gaussianMap q (fun a => √(merged q k a)) k) := by
    unfold gaussianMap
    fun_prop
  rw [rowGaussian, ProbabilityMeasure.coe_mk,
    integral_map hcont.measurable.aemeasurable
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
  have hv : ∑ a, c a ^ 2 = rowVar q k (extend t) :=
    sum_sq_centred (fun a => Real.sq_sqrt (merged_nonneg h0 h1 k a)) _
  rw [← hv]
  push_cast
  rw [sum_div, ← sum_neg_distrib]

end QOU.QPlancherelProcess
