import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousEntry

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 2 of 16: `ofC_toC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.ofC_toC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- A complex coordinate of `ℝ⁶`. -/
noncomputable def prC (j k : Fin 6) : E6 →L[ℝ] ℂ :=
  LinearMap.toContinuousLinearMap
    { toFun := fun v => ⟨v j, v k⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun c v => by
        apply Complex.ext <;> simp }

/-- The three complex coordinates. -/
noncomputable def toC (v : E6) : C3 := ![prC 0 1 v, prC 2 3 v, prC 4 5 v]

theorem ofC_toC (v : E6) : ofC (toC v) = v := by
  ext i; fin_cases i <;> rfl

end QOU.Eightfold.ButruilleNK.Flag
