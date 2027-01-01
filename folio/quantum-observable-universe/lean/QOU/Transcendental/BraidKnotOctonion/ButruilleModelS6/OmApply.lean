import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.CrApply

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 8 of 36: `om_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.om_apply`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

/-- The first component of `(0, u) × (0, v)`. -/
noncomputable def omE : E6 →L[ℝ] E6 →L[ℝ] ℝ :=
  LinearMap.toContinuousLinearMap
    { toFun := fun u => LinearMap.toContinuousLinearMap
        (LinearMap.proj 0 ∘ₗ cross7 (ins u) ∘ₗ ins)
      map_add' := fun u v => by ext w; simp
      map_smul' := fun c u => by ext w; simp }

theorem om_apply (u v : E6) : omE u v = cross7 (ins u) (ins v) 0 := rfl

end QOU.Eightfold.ButruilleNK.S6
