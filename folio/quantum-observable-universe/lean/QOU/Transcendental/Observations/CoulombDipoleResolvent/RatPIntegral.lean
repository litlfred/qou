import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPSeries
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The Coulomb dipole resolvent: `integral_ratP`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integral_ratP
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The rational part of the 2p integrand, integrated. -/
theorem integral_ratP {ε : ℝ} (hε : 0 < ε) (hε1 : ε < 1) :
    ∫ z in ε..1, ratP z = 512 / 243 * -log ε - 256 / 243 * (log 3 + log 2)
      + 256 / 243 * (log (2 * ε + 1) + log (1 + ε))
      + 128 / 81 * ((1 / 2) - (1 + ε)⁻¹) - 4180 / 27 * ((1 / 2) ^ 2 - (1 + ε)⁻¹ ^ 2)
      + 15368 / 27 * ((1 / 2) ^ 3 - (1 + ε)⁻¹ ^ 3) - 2804 / 3 * ((1 / 2) ^ 4 - (1 + ε)⁻¹ ^ 4)
      + 3968 / 5 * ((1 / 2) ^ 5 - (1 + ε)⁻¹ ^ 5) - 336 * ((1 / 2) ^ 6 - (1 + ε)⁻¹ ^ 6)
      + 384 / 7 * ((1 / 2) ^ 7 - (1 + ε)⁻¹ ^ 7) := by
  have hpos : ∀ z ∈ uIcc ε 1, 0 < z := fun z hz => by
    rw [uIcc_of_le hε1.le] at hz; exact hε.trans_le hz.1
  have hd : ∀ z ∈ uIcc ε 1, HasDerivAt (fun z : ℝ => 512 / 243 * log z
      - 256 / 243 * log (2 * z + 1) - 256 / 243 * log (1 + z) + 128 / 81 * (1 + z)⁻¹
      - 4180 / 27 * ((1 + z)⁻¹) ^ 2 + 15368 / 27 * ((1 + z)⁻¹) ^ 3 - 2804 / 3 * ((1 + z)⁻¹) ^ 4
      + 3968 / 5 * ((1 + z)⁻¹) ^ 5 - 336 * ((1 + z)⁻¹) ^ 6 + 384 / 7 * ((1 + z)⁻¹) ^ 7) (ratP z) z := by
    intro z hz
    have hz0 := hpos z hz
    have h1 : 1 + z ≠ 0 := by positivity
    have h2 : 2 * z + 1 ≠ 0 := by positivity
    have a : HasDerivAt (fun z : ℝ => 1 + z) 1 z := (hasDerivAt_id z).const_add 1
    have a2 : HasDerivAt (fun z : ℝ => 2 * z + 1) 2 z := by
      simpa using ((hasDerivAt_id z).const_mul 2).add_const 1
    have b := a.fun_inv h1
    refine (((((((((((Real.hasDerivAt_log hz0.ne').const_mul (512 / 243)).sub
      ((a2.log h2).const_mul (256 / 243))).sub ((a.log h1).const_mul (256 / 243))).add
      (b.const_mul (128 / 81))).sub ((b.fun_pow 2).const_mul (4180 / 27))).add
      ((b.fun_pow 3).const_mul (15368 / 27))).sub ((b.fun_pow 4).const_mul (2804 / 3))).add
      ((b.fun_pow 5).const_mul (3968 / 5))).sub ((b.fun_pow 6).const_mul 336)).add
      ((b.fun_pow 7).const_mul (384 / 7))) |>.congr_deriv ?_
    norm_num [ratP]
    field_simp
    ring
  have hc : ContinuousOn ratP (uIcc ε 1) := by
    unfold ratP
    refine ContinuousOn.div (by fun_prop) (by fun_prop) fun z hz => ?_
    have := hpos z hz
    positivity
  rw [integral_eq_sub_of_hasDerivAt hd hc.intervalIntegrable]
  simp only [log_one, show (2:ℝ) * 1 + 1 = 3 by norm_num, show (1:ℝ) + 1 = 2 by norm_num]
  ring

end QOU.Observations.CoulombDipoleResolvent
