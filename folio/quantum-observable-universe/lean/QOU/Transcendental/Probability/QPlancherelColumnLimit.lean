import BraidKnotOctonion.QPlancherelTranspose
import QOU.Transcendental.Probability.QPlancherelJointLimit

/-!
# Second order asymptotics for the columns, `q > 1`

Let `q > 1` and let `λ` have law `M_{n,q}`. For every `k`, the vector
`((λ'ᵢ - n (1 - q⁻¹) q⁻ⁱ) / √n)_{i < k}` of rescaled columns converges in law to the centred Gaussian
vector with covariance `δᵢⱼ pᵢ - pᵢ pⱼ`, `pᵢ = (1 - q⁻¹) q⁻ⁱ`. This follows from the case `q < 1`
by `M_{n,q⁻¹}(λ') = M_{n,q}(λ)`.

Archimedean step: T3 tendsto_columnLaw

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 2 and §1.2.
-/

set_option autoImplicit false

open Finset Filter Topology MeasureTheory QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- The vector `((λ'ᵢ - n pᵢ) / √n)_{i < k}`, `pᵢ = (1 - q⁻¹) q⁻ⁱ`. -/
noncomputable def columnVector (q : ℝ) (k : ℕ) {n : ℕ} (μ : Level n) (i : Fin k) : ℝ :=
  ((μ.1.colLen i : ℝ) - n * ((1 - q⁻¹) * q⁻¹ ^ (i : ℕ))) / √n

/-- The law of `((λ'ᵢ - n pᵢ) / √n)_{i < k}` under the q-Plancherel measure. -/
noncomputable def columnLaw {q : ℝ} (h0 : 0 < q) (k n : ℕ) : ProbabilityMeasure (Fin k → ℝ) :=
  ⟨∑ μ : Level n, ENNReal.ofReal (qPlancherel q μ.1) • Measure.dirac (columnVector q k μ), by
    constructor
    simp only [Measure.finset_sum_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
    have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
    rw [← ENNReal.ofReal_sum_of_nonneg fun μ _ => qPlancherel_nonneg h0 hq μ.1,
      (feray_meliot_proposition_2_1 hq n).2.2, ENNReal.ofReal_one]⟩

/-- **Second order asymptotics for the columns**, `q > 1`. -/
-- Ref: [feray-meliot2012] Theorem 2
theorem tendsto_columnLaw {q : ℝ} (h1 : 1 < q) (k : ℕ) :
    Tendsto (columnLaw (one_pos.trans h1) k) atTop (𝓝 (rowGaussian q⁻¹ k)) := by
  have h0 : 0 < q := one_pos.trans h1
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  have hq' : ∀ k, 0 < k → IsUnit (qnum q⁻¹ k) := fun k hk =>
    (qnum_pos (inv_pos.mpr h0) hk).ne'.isUnit
  refine (tendsto_jointLaw (inv_pos.mpr h0) (inv_lt_one_of_one_lt₀ h1) k).congr fun n =>
    Subtype.ext ?_
  have h := sum_qPlancherel_transpose (mul_inv_cancel₀ h0.ne') hq hq' (n := n) fun x μ =>
    ENNReal.ofReal x • Measure.dirac fun i : Fin k =>
      ((μ.rowLen i : ℝ) - n * ((1 - q⁻¹) * q⁻¹ ^ (i : ℕ))) / √n
  simp only [YoungDiagram.rowLen_transpose] at h
  exact h.symm

end QOU.QPlancherelProcess
