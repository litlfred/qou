import QOU.Transcendental.SpecialFunctions.QBorelLaplace.ThetaMulQ

/-!
# The theta function at `x qⁿ`

Iterate `θ(xq) = θ(x)/x`.

Archimedean step: T3 theta_mul_zpow
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- `θ(x qⁿ) q^{n(n-1)/2} xⁿ = θ(x)` for every integer `n`. -/
theorem theta_mul_zpow {q : Aˣ} (hq : ‖(q : A)‖ < 1) (x : Aˣ) (n : ℤ) :
    theta q (x * q ^ n) * thetaTerm q x n = theta q x := by
  have key : ∀ n : ℤ, theta q (x * q ^ (n + 1)) * thetaTerm q x (n + 1)
      = theta q (x * q ^ n) * thetaTerm q x n := fun n => by
    rw [zpow_add_one, ← mul_assoc, theta_mul_q hq, thetaTerm_succ]
    have : (((x * q ^ n)⁻¹ : Aˣ) : A) * ((q ^ n * x : Aˣ) : A) = 1 := by
      rw [mul_comm (q ^ n) x, ← Units.val_mul, inv_mul_cancel, Units.val_one]
    linear_combination (theta q (x * q ^ n) * thetaTerm q x n) * this
  induction n using Int.induction_on with
  | zero => simp [thetaTerm, triZ]
  | succ n ih => rw [key, ih]
  | pred n ih => rw [← ih, ← key (-(n : ℤ) - 1), sub_add_cancel]

end QOU.SpecialFunctions.QBorelLaplace
