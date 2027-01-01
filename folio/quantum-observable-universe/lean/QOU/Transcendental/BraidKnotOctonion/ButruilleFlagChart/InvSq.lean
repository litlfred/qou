import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousOnCoordM

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 9 of 16: `inv_sq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.inv_sq`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- The inverse of the length of `P`. -/
noncomputable def invP (x : C3) : ℝ := (√(lenP x))⁻¹

/-- The inverse of the length of `Q`. -/
noncomputable def invQ (x : C3) : ℝ := (√(lenQ x))⁻¹

theorem inv_sq {a : ℝ} (h : 0 < a) : ((√a)⁻¹ : ℝ) * ((√a)⁻¹ : ℝ) * a = 1 := by
  rw [← mul_inv, Real.mul_self_sqrt h.le, inv_mul_cancel₀ h.ne']

end QOU.Eightfold.ButruilleNK.Flag
