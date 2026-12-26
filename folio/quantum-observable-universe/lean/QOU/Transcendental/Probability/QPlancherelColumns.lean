import BraidKnotOctonion.QPlancherelTranspose
import QOU.Transcendental.Probability.QPlancherelJointLimit
import QOU.Transcendental.Probability.QPlancherelLawOfLargeNumbers

/-!
# The q-Plancherel measure for `q > 1`: columns

Let `q > 1` and let `λ` have law `M_{n,q}`. The columns `λ'ᵢ`, `i ≥ 0`, satisfy
`λ'ᵢ / n → (1 - q⁻¹) q⁻ⁱ` in mean (`tendsto_mean_abs_colLen`), and the vector
`((λ'ᵢ - n (1 - q⁻¹) q⁻ⁱ) / √n)_{i < k}` converges in law to the centred Gaussian vector with
covariance `δᵢⱼ pᵢ - pᵢ pⱼ`, `pᵢ = (1 - q⁻¹) q⁻ⁱ` (`tendsto_columnLaw`). Both follow from the case
`q < 1` by `M_{n,q⁻¹}(λ') = M_{n,q}(λ)`.

Archimedean step: T3 tendsto_columnLaw

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
§1.2.
-/

set_option autoImplicit false

open Finset Filter Topology MeasureTheory QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- A mean under `M_{n,q}` is the mean under `M_{n,q⁻¹}` over the conjugate diagrams. -/
theorem sum_qPlancherel_transpose {q : ℝ} (h0 : 0 < q) {M : Type*} [AddCommMonoid M] {n : ℕ}
    (F : ℝ → YoungDiagram → M) :
    ∑ μ : Level n, F (qPlancherel q μ.1) μ.1.transpose =
      ∑ μ : Level n, F (qPlancherel q⁻¹ μ.1) μ.1 := by
  rw [← (levelTranspose n).sum_comp fun μ : Level n => F (qPlancherel q⁻¹ μ.1) μ.1]
  refine sum_congr rfl fun μ _ => ?_
  rw [← qPlancherel_inv_transpose h0]
  rfl

/-- **Law of large numbers for the columns**, `q > 1`. -/
-- Ref: [feray-meliot2012] Theorem 1
theorem tendsto_mean_abs_colLen {q : ℝ} (h1 : 1 < q) (i : ℕ) :
    Tendsto (fun n : ℕ => ∑ μ : Level n, qPlancherel q μ.1 *
      |(μ.1.colLen i : ℝ) / n - (1 - q⁻¹) * q⁻¹ ^ i|) atTop (𝓝 0) := by
  have h0 : 0 < q := one_pos.trans h1
  refine (tendsto_mean_abs_rowLen (inv_pos.mpr h0) (inv_lt_one_of_one_lt₀ h1) i).congr
    fun n => ?_
  rw [← sum_qPlancherel_transpose h0 fun x μ =>
    x * |(μ.rowLen i : ℝ) / n - (1 - q⁻¹) * q⁻¹ ^ i|]
  simp only [YoungDiagram.rowLen_transpose]

/-- The vector `((λ'ᵢ - n pᵢ) / √n)_{i < k}`, `pᵢ = (1 - q⁻¹) q⁻ⁱ`. -/
noncomputable def columnVector (q : ℝ) (k : ℕ) {n : ℕ} (μ : Level n) (i : Fin k) : ℝ :=
  ((μ.1.colLen i : ℝ) - n * ((1 - q⁻¹) * q⁻¹ ^ (i : ℕ))) / √n

/-- The law of `((λ'ᵢ - n pᵢ) / √n)_{i < k}` under the q-Plancherel measure. -/
noncomputable def columnLaw {q : ℝ} (h0 : 0 < q) (k n : ℕ) : ProbabilityMeasure (Fin k → ℝ) :=
  ⟨∑ μ : Level n, ENNReal.ofReal (qPlancherel q μ.1) • Measure.dirac (columnVector q k μ), by
    constructor
    simp only [Measure.finset_sum_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
    rw [← ENNReal.ofReal_sum_of_nonneg fun μ _ => qPlancherel_nonneg h0 μ, sum_qPlancherel h0,
      ENNReal.ofReal_one]⟩

theorem columnLaw_eq {q : ℝ} (h0 : 0 < q) (k n : ℕ) :
    columnLaw h0 k n = jointLaw (inv_pos.mpr h0) k n := by
  refine Subtype.ext ?_
  have h := sum_qPlancherel_transpose h0 (n := n) fun x μ => ENNReal.ofReal x •
    Measure.dirac fun i : Fin k => ((μ.rowLen i : ℝ) - n * ((1 - q⁻¹) * q⁻¹ ^ (i : ℕ))) / √n
  simp only [YoungDiagram.rowLen_transpose] at h
  exact h

/-- **Second order asymptotics for the columns**, `q > 1`. -/
-- Ref: [feray-meliot2012] Theorem 2
theorem tendsto_columnLaw {q : ℝ} (h1 : 1 < q) (k : ℕ) :
    Tendsto (columnLaw (one_pos.trans h1) k) atTop (𝓝 (rowGaussian q⁻¹ k)) := by
  simp only [funext (columnLaw_eq (one_pos.trans h1) k)]
  exact tendsto_jointLaw _ (inv_lt_one_of_one_lt₀ h1) k

end QOU.QPlancherelProcess
