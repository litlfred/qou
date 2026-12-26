import QOU.Transcendental.SpecialFunctions.QBorelLaplace.Defs
import QOU.Transcendental.SpecialFunctions.QBorelLaplace.JacobiTripleProduct

/-!
# The series of the theta function

The Jacobi triple product at `-x`.

Archimedean step: T3 hasSum_theta
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- `θ(x) = ∑_{n ∈ ℤ} q^{n(n-1)/2} xⁿ`. -/
theorem hasSum_theta {q : Aˣ} (hq : ‖(q : A)‖ < 1) (x : Aˣ) :
    HasSum (thetaTerm q x) (theta q x) := by
  have h := tsum_thetaTerm_neg hq (-x)
  rw [neg_neg] at h
  rw [theta, ← h]
  exact (summable_thetaTerm hq x).of_norm.hasSum

end QOU.SpecialFunctions.QBorelLaplace
