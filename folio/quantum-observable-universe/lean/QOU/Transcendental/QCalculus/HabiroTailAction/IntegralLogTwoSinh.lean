import QOU.Transcendental.QCalculus.HabiroTailAction.ContinuousOnLogSinhPrimitive
import QOU.Transcendental.QCalculus.HabiroTailAction.ClassicalDilogInstance
import QOU.Transcendental.QCalculus.HabiroTailAction.HabiroActionEqPiSqDivFive
import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.ReCLiTwoExtOne

/-!
# The integral of `ln(2 sinh s)` over `[0, ln φ]`

The integrand is unbounded at `0` but has constant sign on `(0, ln φ)`, because
`2 sinh s < 2 sinh(ln φ) = 1` there. So it is integrable, and the fundamental theorem of calculus
applies to the primitive, with `Li₂(1) = π²/6` at the lower end.

Archimedean step: T3 integral_log_two_sinh
-/

namespace QOU.QBeta.HabiroTailAction

open Real QOU.MathlibExt

/-- `2 sinh(ln φ) = φ - φ⁻¹ = 1`. -/
theorem two_sinh_log_phi : 2 * Real.sinh (Real.log phi) = 1 := by
  rw [Real.sinh_eq, Real.exp_neg, Real.exp_log phi_pos]
  linarith [one_add_inv]

/-- `∫₀^{ln φ} ln(2 sinh s) ds = ln²φ/2 + (Li₂(φ⁻²) - π²/6)/2`. -/
theorem integral_log_two_sinh :
    (∫ s in (0 : ℝ)..Real.log phi, Real.log (2 * Real.sinh s)) =
      (Real.log phi) ^ 2 / 2 + ((cLiTwoExt (((phi⁻¹) ^ 2 : ℝ) : ℂ)).re - π ^ 2 / 6) / 2 := by
  have hphi : 1 < phi := by nlinarith [phi_sq, phi_pos]
  have h0 : 0 ≤ Real.log phi := (Real.log_pos hphi).le
  have hc := continuousOn_logSinhPrimitive (Real.log phi)
  have hd : ∀ s ∈ Set.Ioo 0 (Real.log phi),
      HasDerivAt logSinhPrimitive (Real.log (2 * Real.sinh s)) s :=
    fun s hs => hasDerivAt_logSinhPrimitive hs.1
  have hneg : ∀ s ∈ Set.Ioo 0 (Real.log phi), 0 ≤ -Real.log (2 * Real.sinh s) := fun s hs =>
    neg_nonneg.2 (Real.log_nonpos (by linarith [Real.sinh_pos_iff.2 hs.1])
      (by linarith [two_sinh_log_phi, Real.sinh_lt_sinh.2 hs.2]))
  have hint : IntervalIntegrable (fun s => Real.log (2 * Real.sinh s)) MeasureTheory.volume
      0 (Real.log phi) := by
    have h := intervalIntegral.integrableOn_deriv_of_nonneg hc.neg (fun s hs => (hd s hs).neg) hneg
    refine ((intervalIntegrable_iff_integrableOn_Ioc_of_le h0).2 h).neg.congr fun s _ => ?_
    simp
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le h0 hc hd hint]
  have he : Real.exp (-2 * Real.log phi) = (phi⁻¹) ^ 2 := by
    rw [show -2 * Real.log phi = -Real.log phi + -Real.log phi by ring, Real.exp_add,
      Real.exp_neg, Real.exp_log phi_pos, sq]
  have h1 := re_cLiTwoExt_one
  simp only [logSinhPrimitive, he, mul_zero, Real.exp_zero, Complex.ofReal_one, h1]
  ring

/-- The integral formula, as the instance of `LogSinhIntegral`. -/
noncomputable instance logSinhIntegral : LogSinhIntegral where
  integral_eq := integral_log_two_sinh

end QOU.QBeta.HabiroTailAction
