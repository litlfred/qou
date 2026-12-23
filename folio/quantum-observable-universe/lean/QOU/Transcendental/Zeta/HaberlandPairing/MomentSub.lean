import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import QOU.Transcendental.MathlibExt.UpperPrimitive.IsOpenUpper
import QOU.Transcendental.Zeta.HaberlandPairing.IsLevelOneCuspFormDecaying
import QOU.Transcendental.Zeta.HaberlandPairing.PeriodCoeffEq
import QOU.Transcendental.Zeta.HaberlandPairing.PrimMulPoly
import QOU.Transcendental.Zeta.HaberlandPairing
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.Convex

/-!
# The cocycle relation on moments

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 moment_sub
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- **The cocycle relation on moments**: `∫_z^{i∞} - ∫_{z}^{0} = ∫_0^{i∞}`. -/
theorem moment_sub (hw : Even w) (hf : IsLevelOneCuspForm (w + 2) f) {n : ℕ} (hn : n ≤ w) {z : ℂ}
    (hz : 0 < z.im) :
    moment f n z - (-1) ^ n * moment f (w - n) (-1 / z) = periodCoeff f n := by
  have hd : ∀ z : ℂ, 0 < z.im → HasDerivAt
      (fun z => moment f n z - (-1) ^ n * moment f (w - n) (-1 / z)) 0 z := fun z hz => by
    have h0 : z ≠ 0 := fun h => by simp [h] at hz
    have d1 := (hf.decaying n).hasDerivAt_prim hz
    have d2 := (hf.decaying (w - n)).hasDerivAt_prim (neg_inv_im hz)
    have d3 : HasDerivAt (fun z : ℂ => -1 / z) (z ^ 2)⁻¹ z := by
      have := (hasDerivAt_inv h0).const_mul (-1 : ℂ)
      simpa [div_eq_mul_inv] using this
    refine (d1.sub ((d2.comp z d3).const_mul ((-1) ^ n))).congr_deriv ?_
    rw [hf.2.2.1 z hz]
    have e1 : z ^ w * (-1 / z) ^ (w - n) = (-1) ^ n * z ^ n := by
      have e2 : ((-1 : ℂ)) ^ (w - n) = (-1) ^ n := by
        have : ((-1 : ℂ)) ^ (w - n) * (-1) ^ n = 1 := by
          rw [← pow_add, Nat.sub_add_cancel hn, hw.neg_one_pow]
        have h1 : ((-1 : ℂ) ^ n) * (-1) ^ n = 1 := by rw [← pow_add, ← two_mul, pow_mul]; simp
        linear_combination (-1 : ℂ) ^ n * this - (-1 : ℂ) ^ (w - n) * h1
      rw [div_pow, e2]
      nth_rw 1 [← Nat.sub_add_cancel hn]
      rw [pow_add]
      field_simp
    have h1 : ((-1 : ℂ) ^ n) * (-1) ^ n = 1 := by rw [← pow_add, ← two_mul, pow_mul]; simp
    have e3 : z ^ 2 * (z ^ 2)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero _ h0)
    calc _ = -(f z * z ^ n) + (-1) ^ n * f z * (z ^ w * (-1 / z) ^ (w - n)) * (z ^ 2 * (z ^ 2)⁻¹) := by
          ring
      _ = 0 := by rw [e1, e3]; linear_combination f z * z ^ n * h1
  have hconv : IsPreconnected {z : ℂ | 0 < z.im} := (convex_halfSpace_im_gt 0).isPreconnected
  have := isOpen_upper.is_const_of_deriv_eq_zero hconv
    (fun z hz => (hd z hz).differentiableAt.differentiableWithinAt) (fun z hz => (hd z hz).deriv)
    hz (show I ∈ {z : ℂ | 0 < z.im} by simp)
  rw [this, periodCoeff_eq hf hn, show (-1 : ℂ) / I = I by rw [div_I]; ring]

end QOU.Transcendental.Zeta.Haberland
