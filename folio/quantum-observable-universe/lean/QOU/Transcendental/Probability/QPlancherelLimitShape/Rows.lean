import QOU.Transcendental.Probability.QPlancherelLimitShape.Concentration

/-!
# The limit shape of the rows, `q < 1`

The mean square bound is `mean_sq_rows_le`.

Archimedean step: T3 tendsto_rowShape

LaTeX label: `thm:q-plancherel-asymptotic-skeleton`
-/

set_option autoImplicit false

open Finset MeasureTheory Filter Topology QOU.Mathlib QOU.QPlancherelLowerRows QOU.QPlancherelRowLaw

namespace QOU.QPlancherelProcess

/-- **Limit shape of the q-Plancherel measure, `q < 1`.** The law of the rescaled rows
`(λ₀/n, λ₁/n, …)` converges weakly to the point mass at the geometric sequence `((1 - q) qⁱ)ᵢ`. -/
theorem tendsto_rowShape {q : ℝ} (h0 : 0 < q) (h1 : q < 1) :
    Tendsto (shapeLaw h0 YoungDiagram.rowLen) atTop (𝓝 (diracProba fun i => (1 - q) * q ^ i)) := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  have h2 : 0 < 1 - q ^ 2 := by nlinarith
  refine tendsto_shapeLaw h0 _ _ (4 * q / (1 - q ^ 2)) fun n N => ?_
  have := mean_sq_rows_le h0 h1 hq n N
  rw [div_mul_eq_mul_div, le_div_iff₀ h2, mul_comm]
  exact this

end QOU.QPlancherelProcess
