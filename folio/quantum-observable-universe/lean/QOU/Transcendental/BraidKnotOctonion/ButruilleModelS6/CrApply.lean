import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.ContDiffFac

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 7 of 36: `cr_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.cr_apply`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

/-- The bilinear map `(u, v) ↦ (0, u) × (0, v)`, projected to `ℝ⁶`. -/
noncomputable def crossE : E6 →L[ℝ] E6 →L[ℝ] E6 :=
  LinearMap.toContinuousLinearMap
    { toFun := fun u => LinearMap.toContinuousLinearMap (tl ∘ₗ cross7 (ins u) ∘ₗ ins)
      map_add' := fun u v => by ext w; simp
      map_smul' := fun c u => by ext w; simp }

theorem cr_apply (u v : E6) : crossE u v = tl (cross7 (ins u) (ins v)) := rfl

end QOU.Eightfold.ButruilleNK.S6
