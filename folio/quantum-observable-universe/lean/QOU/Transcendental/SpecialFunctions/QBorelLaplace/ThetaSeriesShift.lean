import QOU.Transcendental.SpecialFunctions.QBorelLaplace.SummableThetaTerm

/-!
# The shift of the theta series

Replace `n` by `n + 1` in the sum.

Archimedean step: T3 tsum_thetaTerm_mul_q
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [CompleteSpace A]

/-- `∑ q^{n(n-1)/2} (xq)ⁿ = x⁻¹ ∑ q^{n(n-1)/2} xⁿ`. -/
theorem tsum_thetaTerm_mul_q {q : Aˣ} (hq : ‖(q : A)‖ < 1) (x : Aˣ) :
    (∑' n, thetaTerm q (x * q) n) = ((x⁻¹ : Aˣ) : A) * (∑' n, thetaTerm q x n) := by
  have h : HasSum (fun n => thetaTerm q x (n + 1)) ((∑' n, thetaTerm q x n)) :=
    ((Equiv.addRight (1 : ℤ)).hasSum_iff (f := thetaTerm q x)).mpr (summable_thetaTerm hq x).of_norm.hasSum
  refine ((h.mul_left ((x⁻¹ : Aˣ) : A)).congr_fun fun n => ?_).tsum_eq
  rw [thetaTerm_succ]
  unfold thetaTerm
  rw [← Units.val_mul, ← Units.val_mul]; congr 1
  rw [mul_zpow, show q ^ triZ n * x ^ n * (q ^ n * x) = x * (q ^ triZ n * (x ^ n * q ^ n)) by
    simp only [mul_comm, mul_assoc], inv_mul_cancel_left]

end QOU.SpecialFunctions.QBorelLaplace
