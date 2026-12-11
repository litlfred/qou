import QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries.CosNatMulPiPrime

/-!
# `ClausenDoubleAngleSeries`, step 4 of 5: `sin_succ_mul_pi_sub`

Split from `QOU.Transcendental.MassTheory.ClausenDoubleAngleSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenDoubleAngleSeries.lean`.

Archimedean step: T1 sin_succ_mul_pi_sub
-/

namespace QOU.Archimedean.ClausenDoubleAngleSeries
open _root_.ClausenFunctionMathlibFiller

open _root_.ClausenFunctionMathlibFiller
open _root_.ClausenFunctionMathlibFiller

/-- `sin((k+1)(π − θ)) = (−1)^k · sin((k+1)θ)`. -/
theorem sin_succ_mul_pi_sub (k : ℕ) (θ : ℝ) :
    Real.sin (((k : ℝ) + 1) * (Real.pi - θ)) = (-1) ^ k * Real.sin (((k : ℝ) + 1) * θ) := by
  have hc : ((k : ℝ) + 1) * (Real.pi - θ)
      = ((k + 1 : ℕ) : ℝ) * Real.pi - ((k : ℝ) + 1) * θ := by push_cast; ring
  rw [hc, Real.sin_sub, Real.sin_nat_mul_pi, cos_nat_mul_pi', pow_succ]
  ring

end QOU.Archimedean.ClausenDoubleAngleSeries
