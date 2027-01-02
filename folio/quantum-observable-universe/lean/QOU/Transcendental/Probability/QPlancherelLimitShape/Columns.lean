import QOU.Transcendental.Probability.QPlancherelLimitShape.Concentration

/-!
# The limit shape of the columns, `q > 1`

The mean square bound is `mean_sq_cols_le`.

Archimedean step: T3 tendsto_columnShape

LaTeX label: `thm:q-plancherel-asymptotic-skeleton`
-/

set_option autoImplicit false

open Finset MeasureTheory Filter Topology QOU.Mathlib QOU.QPlancherelLowerRows QOU.QPlancherelRowLaw

namespace QOU.QPlancherelProcess

/-- **Limit shape of the q-Plancherel measure, `q > 1`.** The law of the rescaled columns converges
weakly to the point mass at `((1 - q⁻¹) q⁻ⁱ)ᵢ`. -/
theorem tendsto_columnShape {q : ℝ} (h1 : 1 < q) :
    Tendsto (shapeLaw (one_pos.trans h1) YoungDiagram.colLen) atTop
      (𝓝 (diracProba fun i => (1 - q⁻¹) * q⁻¹ ^ i)) := by
  have h0 : 0 < q := one_pos.trans h1
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  have h3 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
  have h4 : 0 < q⁻¹ := inv_pos.mpr h0
  have h2 : 0 < 1 - q⁻¹ ^ 2 := by nlinarith
  refine tendsto_shapeLaw h0 _ _ (4 * q⁻¹ / (1 - q⁻¹ ^ 2)) fun n N => ?_
  have := mean_sq_cols_le (Units.mk0 q h0.ne') h1 hq n N
  simp only [Units.val_inv_eq_inv_val, Units.val_mk0] at this
  rw [div_mul_eq_mul_div, le_div_iff₀ h2, mul_comm]
  exact this

end QOU.QPlancherelProcess
