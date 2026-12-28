import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagKoszul
import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData

/-!
# The homogeneous nearly Kähler manifold `SU(3)/U(1)²`, step 1 of 9: `toC_crossE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_crossE`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- `crossC` as a real bilinear map of `ℝ⁶`. -/
noncomputable def crossE : E6 →L[ℝ] E6 →L[ℝ] E6 :=
  LinearMap.toContinuousLinearMap
    { toFun := fun X => LinearMap.toContinuousLinearMap
        { toFun := fun v => ofCL (crossC (toCL X) (toCL v))
          map_add' := fun v w => by rw [map_add toCL, crossC_add, map_add]
          map_smul' := fun c v => by rw [map_smul toCL, crossC_smul, map_smul]; rfl }
      map_add' := fun X Y => ContinuousLinearMap.ext fun v => by
        change ofCL (crossC (toCL (X + Y)) (toCL v)) = ofCL (crossC (toCL X) (toCL v)) +
          ofCL (crossC (toCL Y) (toCL v))
        rw [map_add toCL, crossC_anti, crossC_add, neg_add, ← crossC_anti, ← crossC_anti, map_add]
      map_smul' := fun c X => ContinuousLinearMap.ext fun v => by
        change ofCL (crossC (toCL (c • X)) (toCL v)) = c • ofCL (crossC (toCL X) (toCL v))
        rw [map_smul toCL, crossC_anti, crossC_smul, ← smul_neg, ← crossC_anti, map_smul] }

theorem toC_crossE (X v : E6) : toC (crossE X v) = crossC (toC X) (toC v) := toC_ofC _

end QOU.Eightfold.ButruilleNK.Flag
