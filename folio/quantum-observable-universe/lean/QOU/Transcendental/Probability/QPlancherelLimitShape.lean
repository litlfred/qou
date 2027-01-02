import QOU.Transcendental.Probability.QPlancherelLimitShape.Rows
import QOU.Transcendental.Probability.QPlancherelLimitShape.Columns

/-!
# The limit shape of the q-Plancherel measure

Let `λ` have law `M_{n,q}`. For `q < 1` the sequence `(λ₀/n, λ₁/n, …)` of rescaled rows converges in
law, in the product space `ℕ → ℝ`, to the point mass at `((1 - q) qⁱ)ᵢ`. For `q > 1` the same holds
for the columns with `q⁻¹` in place of `q`.

Archimedean step: T3 limit_shape

LaTeX label: `thm:q-plancherel-asymptotic-skeleton`

-- Ref: [feray-meliot2012] Theorem 1
-/

set_option autoImplicit false

open Finset MeasureTheory Filter Topology QOU.Mathlib QOU.QPlancherelLowerRows QOU.QPlancherelRowLaw

namespace QOU.QPlancherelProcess

/-- **The limit shape for `q ≠ 1`.** The statement of `thm:q-plancherel-asymptotic-skeleton`: rows
for `q < 1`, columns for `q > 1`. -/
theorem limit_shape {q : ℝ} (h0 : 0 < q) :
    (q < 1 → Tendsto (shapeLaw h0 YoungDiagram.rowLen) atTop
      (𝓝 (diracProba fun i => (1 - q) * q ^ i))) ∧
    (1 < q → Tendsto (shapeLaw h0 YoungDiagram.colLen) atTop
      (𝓝 (diracProba fun i => (1 - q⁻¹) * q⁻¹ ^ i))) :=
  ⟨fun h1 => tendsto_rowShape h0 h1, fun h1 => tendsto_columnShape h1⟩

end QOU.QPlancherelProcess
