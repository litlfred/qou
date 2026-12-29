import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.ContDiffUnitT

/-!
# Milnor's lower bound for smooth closed curves: `norm_unitT_sub_le`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `norm_unitT_sub_le`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Tangent

variable [FiniteDimensional ℝ V]
variable {v : ℝ → V} (hv : ContDiff ℝ 1 v) (hv0 : ∀ t, v t ≠ 0)
include hv hv0

lemma norm_unitT_sub_le {a b : ℝ} (hab : a ≤ b) :
    ‖unitT v b - unitT v a‖ ≤ ∫ t in a..b, ‖deriv (unitT v) t‖ := by
  haveI := FiniteDimensional.complete ℝ V
  have hT := contDiff_unitT hv hv0
  rw [← intervalIntegral.integral_deriv_eq_sub (fun t _ => (hT.differentiable one_ne_zero) t)
    ((hT.continuous_deriv le_rfl).intervalIntegrable _ _)]
  exact intervalIntegral.norm_integral_le_integral_norm hab

end Tangent

end QOU.Transcendental.Knot.MilnorSmooth
