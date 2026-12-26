import QOU.Transcendental.SpecialFunctions.QBorelLaplace.HasSumTheta
import QOU.Transcendental.SpecialFunctions.QBorelLaplace.ThetaTermMulPochInf
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfMulTsumRecTerm
import QOU.Transcendental.MathlibExt.QEulerSeries.IsUnitPochInf

/-!
# Ramanujan's sum for `₁ψ₁` at `b = 0`

Combine `hasSum_theta_mul` and `thetaTerm_mul_pochInf`.

Archimedean step: T3 ramanujan_b_zero
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- **Ramanujan's sum for `₁ψ₁(a; b; q, z)` at `b = 0`**:
`(q/a; q)_∞ ∑_{n ∈ ℤ} (a; q)_n zⁿ = θ(-az) / (z; q)_∞` for `‖z‖ < 1`. -/
theorem ramanujan_b_zero {q z : Aˣ} (hq : ‖(q : A)‖ < 1) (hz : ‖(z : A)‖ < 1) (a : Aˣ)
    (ha : ∀ j : ℕ, IsUnit (1 - ((a * q ^ (-(j + 1 : ℤ)) : Aˣ) : A))) :
    HasSum (fun n : ℤ => pochInf (q : A) ((q * a⁻¹ : Aˣ) : A) * pochZ q a n * ((z ^ n : Aˣ) : A))
      (theta q (-(a * z)) * Ring.inverse (pochInf (q : A) z)) := by
  have h := hasSum_theta_mul hq hz a
  rw [(hasSum_theta hq _).tsum_eq] at h
  have e : ∑' m, recTerm (q : A) (z : A) m = Ring.inverse (pochInf (q : A) z) := by
    have h1 := pochInf_mul_tsum_recTerm hq hz
    have h2 := Ring.inverse_mul_cancel _ (isUnit_pochInf hq hz).1
    linear_combination (-(∑' m, recTerm (q : A) (z : A) m)) * h2
      + Ring.inverse (pochInf (q : A) z) * h1
  rw [e] at h
  exact h.congr_fun fun n => (thetaTerm_mul_pochInf hq a z ha n).symm

end QOU.SpecialFunctions.QBorelLaplace
