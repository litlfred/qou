import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffMetE

/-!
# The invariant tensors of the flag manifold, step 20 of 31: `toC_cpxE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_cpxE`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

/-- The first complex component of the endomorphism. -/
noncomputable def cpx0 (u : E6) : E6 →L[ℝ] ℂ := T.p • saL u + (eeC u 0 * T.q) • beL u

/-- The second complex component of the endomorphism. -/
noncomputable def cpx1 (u : E6) : E6 →L[ℝ] ℂ := (toC u 2 * T.p) • saL u + (eeC u 1 * T.q) • beL u

/-- The third complex component of the endomorphism. -/
noncomputable def cpx2 (u : E6) : E6 →L[ℝ] ℂ := (eeC u 2 * T.q) • beL u + T.r • tcL u

/-- The insertion of a complex coordinate. -/
noncomputable def inC (i : Fin 3) : ℂ →L[ℝ] E6 :=
  ofCL ∘L ContinuousLinearMap.single ℝ (fun _ => ℂ) i

/-- The invariant endomorphism with the factors `p`, `q`, `r`. -/
noncomputable def cpxE (u : E6) : E6 →L[ℝ] E6 :=
  inC 0 ∘L cpx0 T u + inC 1 ∘L cpx1 T u + inC 2 ∘L cpx2 T u

theorem toC_cpxE (u v : E6) : toC (cpxE T u v) = ![cpx0 T u v, cpx1 T u v, cpx2 T u v] := by
  change toCL (ofCL _ + ofCL _ + ofCL _) = _
  rw [← map_add, ← map_add, toCL_apply, ofCL_apply, toC_ofC]
  refine funext3 ?_ ?_ ?_ <;> simp

end QOU.Eightfold.ButruilleNK.Flag
