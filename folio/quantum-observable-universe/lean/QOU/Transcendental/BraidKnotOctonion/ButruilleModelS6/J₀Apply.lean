import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.OmApply

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 9 of 36: `J₀_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.J₀_apply`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

/-- The almost complex structure at the base point. -/
noncomputable def J₀ : E6 →L[ℝ] E6 :=
  LinearMap.toContinuousLinearMap (tl ∘ₗ cross7 e1 ∘ₗ ins)

theorem J₀_apply (v : E6) : J₀ v = tl (cross7 e1 (ins v)) := rfl

end QOU.Eightfold.ButruilleNK.S6
