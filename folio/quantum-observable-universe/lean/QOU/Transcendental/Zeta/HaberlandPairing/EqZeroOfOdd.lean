import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# An odd-weight form of level one vanishes

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 eq_zero_of_odd
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- An odd-weight form of level one vanishes. -/
theorem eq_zero_of_odd {k : ℕ} (hk : Odd k) (hf : IsLevelOneCuspForm k f) {z : ℂ}
    (hz : 0 < z.im) : f z = 0 := by
  have h0 : z ≠ 0 := fun h => by simp [h] at hz
  have h1 := hf.2.2.1 _ (neg_inv_im hz)
  rw [show -1 / (-1 / z) = z by field_simp, hf.2.2.1 z hz, ← mul_assoc, ← mul_pow,
    show -1 / z * z = -1 by field_simp, hk.neg_one_pow] at h1
  linear_combination h1 / 2

end QOU.Transcendental.Zeta.Haberland
