import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.UnitSelf

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 23 of 36: `continuous_unit`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.continuous_unit`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem continuous_unit : Continuous fun y : {y : V7 ℝ // y ≠ 0} =>
    unit y.1 (dot7_self_pos y.2) := by
  refine Continuous.subtype_mk (Continuous.smul (Continuous.inv₀ ?_ fun y =>
    (Real.sqrt_pos.mpr (dot7_self_pos y.2)).ne') continuous_subtype_val) _
  exact Real.continuous_sqrt.comp (continuous_dot.comp continuous_subtype_val)

end QOU.Eightfold.ButruilleNK.S6
