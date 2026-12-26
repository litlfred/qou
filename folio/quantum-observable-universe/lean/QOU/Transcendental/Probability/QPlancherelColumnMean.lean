import BraidKnotOctonion.QPlancherelTranspose
import QOU.Transcendental.Probability.QPlancherelLawOfLargeNumbers

/-!
# Law of large numbers for the columns, `q > 1`

Let `q > 1` and let `λ` have law `M_{n,q}`. The columns `λ'ᵢ`, `i ≥ 0`, satisfy
`λ'ᵢ / n → (1 - q⁻¹) q⁻ⁱ` in mean. This follows from the case `q < 1` by
`M_{n,q⁻¹}(λ') = M_{n,q}(λ)`.

Archimedean step: T3 tendsto_mean_abs_colLen

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
Theorem 1 and §1.2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- **Law of large numbers for the columns**, `q > 1`. -/
-- Ref: [feray-meliot2012] Theorem 1
theorem tendsto_mean_abs_colLen {q : ℝ} (h1 : 1 < q) (i : ℕ) :
    Tendsto (fun n : ℕ => ∑ μ : Level n, qPlancherel q μ.1 *
      |(μ.1.colLen i : ℝ) / n - (1 - q⁻¹) * q⁻¹ ^ i|) atTop (𝓝 0) := by
  have h0 : 0 < q := one_pos.trans h1
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  have hq' : ∀ k, 0 < k → IsUnit (qnum q⁻¹ k) := fun k hk =>
    (qnum_pos (inv_pos.mpr h0) hk).ne'.isUnit
  refine (tendsto_mean_abs_rowLen (inv_pos.mpr h0) (inv_lt_one_of_one_lt₀ h1) i).congr
    fun n => ?_
  rw [← sum_qPlancherel_transpose (mul_inv_cancel₀ h0.ne') hq hq' fun x μ =>
    x * |(μ.rowLen i : ℝ) / n - (1 - q⁻¹) * q⁻¹ ^ i|]
  simp only [YoungDiagram.rowLen_transpose]

end QOU.QPlancherelProcess
