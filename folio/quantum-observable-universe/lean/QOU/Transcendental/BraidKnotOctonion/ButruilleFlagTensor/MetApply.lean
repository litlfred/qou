import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffSqL

/-!
# The invariant tensors of the flag manifold, step 18 of 31: `met_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.met_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- The three stationary factors of the metric. -/
noncomputable def facA (u : E6) : ℝ := lenQ (toC u) * (nfP u * nfP u)

/-- The factor of the second plane. -/
noncomputable def facB (u : E6) : ℝ := nfP u * nfQ u

/-- The factor of the third plane. -/
noncomputable def facC (u : E6) : ℝ := lenP (toC u) * (nfQ u * nfQ u)

variable (T : Par)

/-- The invariant metric with the weights `x`, `y`, `z`. -/
noncomputable def metE (u : E6) : E6 →L[ℝ] E6 →L[ℝ] ℝ :=
  (T.x * facA u) • sqL (saL u) + (T.y * facB u) • sqL (beL u) + (T.z * facC u) • sqL (tcL u)

theorem met_apply (u v w : E6) : metE T u v w =
    T.x * facA u * (saL u v * star (saL u w)).re + T.y * facB u * (beL u v * star (beL u w)).re +
      T.z * facC u * (tcL u v * star (tcL u w)).re := by
  rw [← sqL_apply, ← sqL_apply, ← sqL_apply]; rfl

end QOU.Eightfold.ButruilleNK.Flag
