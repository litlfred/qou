import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment.MeanInv

/-!
# A point and a random segment: `lintegral_cube_le`

One step towards `random_inv`; see `RandomSegment.lean`.

Archimedean step: T3 lintegral_cube_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- `∫ (e + t)⁻³ dt ≤ e⁻²`. -/
lemma lintegral_cube_le {e : ℝ} (he : 0 < e) :
    ∫⁻ t in Icc (0 : ℝ) 1, ENNReal.ofReal ((e + t) ^ 3)⁻¹ ≤ ENNReal.ofReal (e ^ 2)⁻¹ := by
  have hd : ∀ t ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun t => -((e + t) ^ 2)⁻¹ / 2) ((e + t) ^ 3)⁻¹ t :=
    fun t ht => by
      rw [uIcc_of_le zero_le_one] at ht
      have h0 : e + t ≠ 0 := by linarith [ht.1]
      have h1 : HasDerivAt (fun t => (e + t) ^ 2) (2 * (e + t)) t := by
        refine HasDerivAt.congr_deriv (f := fun t => (e + t) ^ 2) (((hasDerivAt_id t).const_add e).pow 2) ?_
        simp
      refine ((h1.inv (pow_ne_zero 2 h0)).neg.div_const 2).congr_deriv ?_
      field_simp
  have hc : ContinuousOn (fun t => ((e + t) ^ 3)⁻¹) (uIcc 0 1) :=
    ContinuousOn.inv₀ (by fun_prop) fun t ht => by
      rw [uIcc_of_le zero_le_one] at ht
      have : 0 < e + t := by linarith [ht.1]
      positivity
  rw [setLIntegral_congr Ioc_ae_eq_Icc.symm, ← ofReal_integral_eq_lintegral_ofReal
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).1 hc.intervalIntegrable)
    ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => by
      have := ht.1
      change 0 ≤ ((e + t) ^ 3)⁻¹
      positivity)), ← intervalIntegral.integral_of_le zero_le_one,
    intervalIntegral.integral_eq_sub_of_hasDerivAt hd hc.intervalIntegrable]
  refine ENNReal.ofReal_le_ofReal ?_
  have h1 : 0 < ((e + 1) ^ 2)⁻¹ := by positivity
  have h2 : 0 < (e ^ 2)⁻¹ := by positivity
  rw [add_zero]; linarith

end MathlibExt.KhesinClosed
