import QOU.Transcendental.SpecialFunctions.QBorelLaplace.HasSumTheta

/-!
# The inversion formula of the theta function

Replace `n` by `1 - n` in the series.

Archimedean step: T3 theta_inv
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- `θ(x) = x θ(1/x)`. -/
theorem theta_inv {q : Aˣ} (hq : ‖(q : A)‖ < 1) (x : Aˣ) :
    theta q x = (x : A) * theta q x⁻¹ := by
  rw [← (hasSum_theta hq x).tsum_eq, ← (hasSum_theta hq x⁻¹).tsum_eq, ← (Equiv.subLeft (1 : ℤ)).tsum_eq (thetaTerm q x),
    ← Summable.tsum_mul_left _ (summable_thetaTerm hq x⁻¹).of_norm]
  refine tsum_congr fun n => ?_
  rw [Equiv.subLeft_apply]
  unfold thetaTerm
  rw [← Units.val_mul]; congr 1
  have : triZ (1 - n) = triZ n := by
    have h1 := two_mul_triZ n; have h2 := two_mul_triZ (1 - n); linarith
  rw [this, zpow_sub, zpow_one, inv_zpow]
  exact mul_left_comm _ _ _

end QOU.SpecialFunctions.QBorelLaplace
