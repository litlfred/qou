import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.CpxProj

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 17 of 36: `hasFDerivAt_mv`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.hasFDerivAt_mv`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

/-- The action of `G₂` in the central projection. -/
noncomputable def mv (u : E6) : E6 := proj (G2.lin g (aff u))

theorem hasFDerivAt_mv (h : G2.lin g (aff u) 0 ≠ 0) :
    HasFDerivAt (mv g)
      (LinearMap.toContinuousLinearMap (dproj (G2.lin g (aff u)) ∘ₗ G2.lin g ∘ₗ ins)) u := by
  have h1 : HasFDerivAt aff (LinearMap.toContinuousLinearMap ins) u :=
    (LinearMap.toContinuousLinearMap ins).hasFDerivAt.const_add e1
  exact (hasFDerivAt_proj h).comp u ((LinearMap.toContinuousLinearMap (G2.lin g)).hasFDerivAt.comp
    u h1)

end QOU.Eightfold.ButruilleNK.S6
