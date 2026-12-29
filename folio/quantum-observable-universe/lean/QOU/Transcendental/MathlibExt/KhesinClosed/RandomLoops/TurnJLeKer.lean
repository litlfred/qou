import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicUniform

/-!
# Random curves that are spread out over the manifold: `turnJ_le_ker`

One step towards `Scatter.mean_dbl`; see `RandomLoops.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The turning is at most the speed times the kernel. -/
lemma turnJ_le_ker (E v : R3) :
    turnJ E v ≤ ENNReal.ofReal ‖v‖ * ENNReal.ofReal (3 + 108 * Real.pi * ker E) := by
  have hv := norm_nonneg v
  have hk := ker_nonneg E
  have hp := Real.pi_pos
  rcases eq_or_ne E 0 with rfl | hE
  · simp [turnJ]
  have hE' : 0 < ‖E‖ := norm_pos_iff.2 hE
  set s := ‖E‖⁻¹ with hs
  have hs0 : 0 < s := inv_pos.2 hE'
  have hn : 0 < nrm E := lt_of_lt_of_le hE' (norm_le_nrm E)
  have h1 : s ^ 2 ≤ 36 * Real.pi * ker E := by
    have h2 : s ≤ 3 * (nrm E)⁻¹ := by
      rw [hs, inv_le_iff_one_le_mul₀ hE', mul_assoc, ← div_eq_inv_mul, mul_div_assoc',
        le_div_iff₀ hn, one_mul]
      exact nrm_le E
    have h3 : s ^ 2 ≤ (3 * (nrm E)⁻¹) ^ 2 := pow_le_pow_left₀ hs0.le h2 2
    refine h3.trans (le_of_eq ?_)
    rw [AsymptoticLinking.ker]; field_simp; ring
  have h4 : ‖crossProduct E v‖ / ‖E‖ ^ 2 ≤ 2 * ‖v‖ * s := by
    rw [div_le_iff₀ (by positivity)]
    refine (norm_cross_le E v).trans (le_of_eq ?_)
    rw [hs]; field_simp
  have h5 : (√‖E‖)⁻¹ ≤ 1 + s ^ 2 := by
    have h6 : (√‖E‖)⁻¹ ^ 2 = s := by rw [inv_pow, Real.sq_sqrt hE'.le]
    have h7 : 0 ≤ (√‖E‖)⁻¹ := by positivity
    nlinarith [sq_nonneg ((√‖E‖)⁻¹ - 1), sq_nonneg (s - 1)]
  rw [turnJ, ← ENNReal.ofReal_mul hv, ← ENNReal.ofReal_add (by positivity) (by positivity),
    ← ENNReal.ofReal_mul hv]
  refine ENNReal.ofReal_le_ofReal ?_
  have h8 : ‖v‖ * (√‖E‖)⁻¹ ≤ ‖v‖ * (1 + s ^ 2) := mul_le_mul_of_nonneg_left h5 hv
  have h9 : 2 * ‖v‖ * s ≤ ‖v‖ * (1 + s ^ 2) := by nlinarith [sq_nonneg (s - 1)]
  have h10 : ‖v‖ * (2 * (1 + s ^ 2)) ≤ ‖v‖ * (3 + 108 * Real.pi * ker E) :=
    mul_le_mul_of_nonneg_left (by nlinarith) hv
  linarith

end

end MathlibExt.KhesinClosed
