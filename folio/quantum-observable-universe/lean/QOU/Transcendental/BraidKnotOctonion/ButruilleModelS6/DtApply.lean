import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.HasFDerivAtProj

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 2 of 36: `dt_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.dt_apply`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

/-- The scalar product of `ℝ⁶`. -/
noncomputable def dotE : E6 →L[ℝ] E6 →L[ℝ] ℝ :=
  LinearMap.toContinuousLinearMap
    { toFun := fun u => LinearMap.toContinuousLinearMap
        { toFun := fun v => ins u ⬝ᵥ ins v
          map_add' := fun v w => by rw [map_add, dotProduct_add]
          map_smul' := fun c v => by rw [map_smul, dotProduct_smul]; rfl }
      map_add' := fun u v => by ext w; simp
      map_smul' := fun c u => by ext w; simp }

theorem dt_apply (u v : E6) : dotE u v = ins u ⬝ᵥ ins v := rfl

end QOU.Eightfold.ButruilleNK.S6
