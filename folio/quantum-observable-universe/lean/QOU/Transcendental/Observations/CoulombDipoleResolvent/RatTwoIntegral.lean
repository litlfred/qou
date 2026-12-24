import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSSeries
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The Coulomb dipole resolvent: `integral_ratTwo`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integral_ratTwo
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The rational part, integrated: its logarithm and its constant. -/
theorem integral_ratTwo {ε : ℝ} (hε : 0 < ε) (hε1 : ε < 1) :
    ∫ z in ε..1, ratTwo z = -2 * log 2 - 2 / 3 - (2 * log ε - 2 * log (1 + ε) + 2 / (1 + ε)
      - 18 / (1 + ε) ^ 2 + 80 / 3 / (1 + ε) ^ 3 - 8 / (1 + ε) ^ 4) := by
  have hpos : ∀ z ∈ uIcc ε 1, 0 < z := fun z hz => by
    rw [uIcc_of_le hε1.le] at hz; exact hε.trans_le hz.1
  have hd : ∀ z ∈ uIcc ε 1, HasDerivAt (fun z : ℝ => 2 * log z - 2 * log (1 + z) + 2 * (1 + z)⁻¹
      - 18 * ((1 + z)⁻¹) ^ 2 + 80 / 3 * ((1 + z)⁻¹) ^ 3 - 8 * ((1 + z)⁻¹) ^ 4) (ratTwo z) z := by
    intro z hz
    have hz0 := hpos z hz
    have h1 : 1 + z ≠ 0 := by positivity
    have a : HasDerivAt (fun z : ℝ => 1 + z) 1 z := (hasDerivAt_id z).const_add 1
    have b := a.fun_inv h1
    refine ((((((Real.hasDerivAt_log hz0.ne').const_mul 2).sub ((a.log h1).const_mul 2)).add
      (b.const_mul 2)).sub ((b.fun_pow 2).const_mul 18)).add ((b.fun_pow 3).const_mul (80 / 3))).sub
      ((b.fun_pow 4).const_mul 8) |>.congr_deriv ?_
    norm_num [ratTwo]
    field_simp
    ring
  have hc : ContinuousOn ratTwo (uIcc ε 1) := by
    unfold ratTwo
    refine ContinuousOn.div (by fun_prop) (by fun_prop) fun z hz => ?_
    have := hpos z hz
    positivity
  rw [integral_eq_sub_of_hasDerivAt hd hc.intervalIntegrable]
  simp only [log_one, inv_pow]
  norm_num
  ring

end QOU.Observations.CoulombDipoleResolvent
