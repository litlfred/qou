import QOU.Transcendental.Probability.QPlancherelGaussianVector

/-!
# Linear combinations of the Gaussian vector

Every linear combination `∑ tᵢ Yᵢ` of the coordinates of `rowGaussian q k` has the centred Gaussian
law of variance `∑ᵢⱼ tᵢ tⱼ (δᵢⱼ pᵢ - pᵢ pⱼ)` (`rowVar_eq_sum`), so `Y` is the centred Gaussian
vector with covariance `δᵢⱼ pᵢ - pᵢ pⱼ`.

Archimedean step: T3 map_rowGaussian

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 2.
-/

set_option autoImplicit false

open Finset MeasureTheory ProbabilityTheory

namespace QOU.QPlancherelProcess

/-- Every linear combination of the coordinates is a centred Gaussian variable. -/
-- Ref: [feray-meliot2012] Theorem 2
theorem map_rowGaussian {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {k : ℕ} (t : Fin k → ℝ) :
    (rowGaussian q k : Measure (Fin k → ℝ)).map (fun y => ∑ i, t i * y i) =
      gaussianReal 0 (rowVar q k (extend t)).toNNReal := by
  have hm : Measurable fun y : Fin k → ℝ => ∑ i, t i * y i :=
    Continuous.measurable (by fun_prop)
  have := (Measure.isProbabilityMeasure_map_iff (μ := (rowGaussian q k : Measure (Fin k → ℝ)))
    hm.aemeasurable).2 inferInstance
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
  have hv : ((rowVar q k (extend t)).toNNReal : ℂ) = ((rowVar q k (extend t) : ℝ) : ℂ) := by
    exact_mod_cast congrArg Complex.ofReal (Real.coe_toNNReal _ (rowVar_nonneg h0 h1 k _))
  rw [hv, rowVar_mul]
  congr 1
  push_cast
  ring

end QOU.QPlancherelProcess
