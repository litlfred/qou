import QOU.Transcendental.MathlibExt.ScaledGroup.ScalarUnitComm

/-!
# A discrete group of units together with the powers of a homothety, step 2 of 8: `scalarUnit_zpow`

The overview is in `QOU.Transcendental.MathlibExt.ScaledGroup`.

Archimedean step: T3 `HermitianSquares.scalarUnit_zpow`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {Γ : Type} [Group Γ] (f : Γ →* Aˣ)

omit [StarRing A] [StarModule ℝ A] [ContinuousStar A] [CompleteSpace A] in
theorem scalarUnit_zpow {r : ℝ} (hr : 0 < r) (k : ℤ) :
    scalarUnit (A := A) r hr ^ k = scalarUnit (r ^ k) (zpow_pos hr k) := by
  rw [scalarUnit, scalarUnit, ← map_zpow]
  refine congrArg _ (Units.ext ?_)
  rw [Units.val_zpow_eq_zpow_val, Units.val_mk0, Units.val_mk0, eq_comm]
  have h : (√r ^ k) ^ 2 = r ^ k := by
    rw [← zpow_natCast, zpow_comm, zpow_natCast, Real.sq_sqrt hr.le]
  rw [← h, Real.sqrt_sq (zpow_nonneg (Real.sqrt_nonneg r) k)]

end MathlibExt.HermitianSquares
