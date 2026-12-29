import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ContDiffLinQ

/-!
# The action of `SU(3)` on the flag manifold, step 11 of 15: `ofCL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.ofCL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- Real linear version of `ofC`. -/
noncomputable def ofCL : C3 →L[ℝ] E6 :=
  LinearMap.toContinuousLinearMap
    { toFun := ofC
      map_add' := fun x y => by ext i; fin_cases i <;> simp [ofC]
      map_smul' := fun c x => by ext i; fin_cases i <;> simp [ofC] }

/-- Real linear version of `toC`. -/
noncomputable def toCL : E6 →L[ℝ] C3 :=
  LinearMap.toContinuousLinearMap
    { toFun := toC
      map_add' := fun x y => funext3 (map_add (prC 0 1) x y) (map_add (prC 2 3) x y)
        (map_add (prC 4 5) x y)
      map_smul' := fun c x => funext3 (map_smul (prC 0 1) c x) (map_smul (prC 2 3) c x)
        (map_smul (prC 4 5) c x) }

theorem ofCL_apply (x : C3) : ofCL x = ofC x := rfl

end QOU.Eightfold.ButruilleNK.Flag
