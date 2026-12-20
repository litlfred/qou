import QOU.Transcendental.MathlibExt.ArgumentPrinciple.LogDerivZpowSubMulSplit
import QOU.Transcendental.MathlibExt.ArgumentPrinciple

/-!
# `ArgumentPrinciple`, step 3 of 9: `inv_two_pi_I_mul_integral_nat_sub_center_inv`

Split from `QOU.Transcendental.MathlibExt.ArgumentPrinciple` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 inv_two_pi_I_mul_integral_nat_sub_center_inv
-/

open Filter Topology Complex

namespace ArgumentPrinciple

/-- **Cauchy simple-pole term (brick 2).** The normalized small-circle integral of
the simple pole `n·(z−w)⁻¹` recovers the integer `n`:
`(2πi)⁻¹ ∮_{C(w,r)} n·(z−w)⁻¹ = n`. Direct from `circleIntegral.integral_sub_center_inv`
— sorry-free. -/
lemma inv_two_pi_I_mul_integral_nat_sub_center_inv {w : ℂ} {r : ℝ} (hr : 0 < r) (n : ℤ) :
    (2 * (Real.pi : ℂ) * Complex.I)⁻¹ * (∮ z in C(w, r), (n : ℂ) * (z - w)⁻¹) = (n : ℂ) := by
  rw [circleIntegral.integral_const_mul, circleIntegral.integral_sub_center_inv w hr.ne',
    mul_comm (n : ℂ) (2 * (Real.pi : ℂ) * Complex.I), ← mul_assoc,
    inv_mul_cancel₀ two_pi_I_ne_zero', one_mul]

end ArgumentPrinciple
