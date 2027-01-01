import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.KoszEq

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`, step 3 of 10: `toC_crossE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.toC_crossE`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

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

end QOU.Eightfold.ButruilleNK.Twistor
