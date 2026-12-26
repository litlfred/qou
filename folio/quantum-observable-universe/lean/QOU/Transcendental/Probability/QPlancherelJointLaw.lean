import BraidKnotOctonion.QPlancherelCovariance
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure

/-!
# The joint law of the rescaled rows

For `q > 0`, `jointLaw` is the law of `((λᵢ - n (1 - q) qⁱ) / √n)_{i < k}` when `λ` has law
`M_{n,q}`. Its characteristic function is a finite sum over the diagrams with `n` boxes.

Archimedean step: T3 integral_exp_jointLaw

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset MeasureTheory QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- The vector `((λᵢ - n pᵢ) / √n)_{i < k}`. -/
noncomputable def rowVector (q : ℝ) (k : ℕ) {n : ℕ} (μ : Level n) (i : Fin k) : ℝ :=
  ((μ.1.rowLen i : ℝ) - n * ((1 - q) * q ^ (i : ℕ))) / √n

/-- The law of `((λᵢ - n pᵢ) / √n)_{i < k}` under the q-Plancherel measure. -/
noncomputable def jointLaw {q : ℝ} (h0 : 0 < q) (k n : ℕ) : ProbabilityMeasure (Fin k → ℝ) :=
  ⟨∑ μ : Level n, ENNReal.ofReal (qPlancherel q μ.1) • Measure.dirac (rowVector q k μ), by
    constructor
    simp only [Measure.finset_sum_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
    have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
    rw [← ENNReal.ofReal_sum_of_nonneg fun μ _ => QPlancherelLowerRows.qPlancherel_nonneg h0 hq μ.1,
      (feray_meliot_proposition_2_1 hq n).2.2, ENNReal.ofReal_one]⟩

/-- The characteristic function of the joint law. -/
-- Ref: [feray-meliot2012] Theorem 2
theorem integral_exp_jointLaw {q : ℝ} (h0 : 0 < q) {k : ℕ} (n : ℕ) (t : Fin k → ℝ) :
    ∫ y, Complex.exp ((∑ i, t i * y i : ℝ) * Complex.I) ∂(jointLaw h0 k n : Measure (Fin k → ℝ)) =
      ∑ μ : Level n, qPlancherel q μ.1 •
        Complex.exp ((rowDev q k (extend t) μ / √n : ℝ) * Complex.I) := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  have hs : ∀ μ : Level n, ∑ i, t i * rowVector q k μ i = rowDev q k (extend t) μ / √n :=
    fun μ => by
      rw [rowDev, ← Fin.sum_univ_eq_sum_range fun i =>
        extend t i * ((μ.1.rowLen i : ℝ) - n * letterWeight q i), sum_div]
      exact sum_congr rfl fun i _ => by rw [extend_coe, rowVector, letterWeight, mul_div_assoc]
  rw [jointLaw, ProbabilityMeasure.coe_mk, integral_finset_sum_measure fun μ _ =>
    (integrable_dirac (by finiteness)).smul_measure ENNReal.ofReal_ne_top]
  refine sum_congr rfl fun μ _ => ?_
  rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (QPlancherelLowerRows.qPlancherel_nonneg h0 hq μ.1),
    hs]

end QOU.QPlancherelProcess
