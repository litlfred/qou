import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.J₀Apply

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 10 of 36: `met_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.met_apply`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

/-- The round metric in the central projection. -/
noncomputable def metE (u : E6) : E6 →L[ℝ] E6 →L[ℝ] ℝ :=
  (facE u * facE u) • dotE -
    (facE u * facE u * (facE u * facE u)) • (dotE u).smulRight (dotE u)

/-- The almost complex structure `v ↦ x × v` in the central projection. -/
noncomputable def cpxE (u : E6) : E6 →L[ℝ] E6 := facE u • (J₀ + crossE u - (omE u).smulRight u)

theorem met_apply (u v w : E6) : metE u v w = facE u * facE u * dotE v w -
    facE u * facE u * (facE u * facE u) * (dotE u v * dotE u w) := rfl

end QOU.Eightfold.ButruilleNK.S6
