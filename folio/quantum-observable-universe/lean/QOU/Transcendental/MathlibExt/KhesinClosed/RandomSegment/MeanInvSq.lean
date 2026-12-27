import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment.MeasurableInvSq

/-!
# A point and a random segment: `mean_inv_sq`

One step towards `random_inv`; see `RandomSegment.lean`.

Archimedean step: T3 mean_inv_sq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The mean of the inverse square. -/
lemma mean_inv_sq (r : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (E : E3) (t : ℝ), 0 < t →
    ∫⁻ w in Metric.closedBall (0 : E3) r, ENNReal.ofReal (‖E - t • w‖⁻¹ ^ 2) ≤
      ENNReal.ofReal (t⁻¹ ^ 2) * C := by
  refine ⟨ENNReal.ofReal (36 * Real.pi) * (1 + volume (Metric.closedBall (0 : E3) r)),
    ENNReal.mul_ne_top ENNReal.ofReal_ne_top (ENNReal.add_ne_top.2
      ⟨ENNReal.one_ne_top, measure_closedBall_lt_top.ne⟩), fun E t ht => ?_⟩
  have hp := Real.pi_pos
  have h : ∀ w : E3, ENNReal.ofReal (‖E - t • w‖⁻¹ ^ 2) ≤ ENNReal.ofReal (t⁻¹ ^ 2) *
      (ENNReal.ofReal (36 * Real.pi) * ENNReal.ofReal (AsymptoticLinking.ker (w - t⁻¹ • E))) :=
          fun w => by
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    have h1 : E - t • w = (-t) • (w - t⁻¹ • E) := by
      rw [smul_sub, smul_smul, neg_mul, mul_inv_cancel₀ ht.ne', neg_smul, neg_smul, one_smul]
      abel
    rw [h1, norm_smul, norm_neg, Real.norm_of_nonneg ht.le, mul_inv, mul_pow, AsymptoticLinking.ker]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    set z := w - t⁻¹ • E
    have h2 : nrm z ≤ 3 * ‖z‖ := nrm_le z
    rcases (norm_nonneg z).eq_or_lt with h3 | h3
    · rw [← h3]; simp only [_root_.inv_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
        zero_pow]
      have := nrm_nonneg z
      positivity
    · have h4 : 0 < nrm z := h3.trans_le (norm_le_nrm z)
      have h5 : ‖z‖⁻¹ ≤ 3 * (nrm z)⁻¹ := by
        rw [← div_eq_mul_inv, le_div_iff₀ h4, inv_mul_le_iff₀ h3]; linarith
      calc ‖z‖⁻¹ ^ 2 ≤ (3 * (nrm z)⁻¹) ^ 2 := pow_le_pow_left₀ (by positivity) h5 2
        _ = _ := by field_simp; ring
  refine (lintegral_mono h).trans ?_
  have hm : Measurable fun w : E3 => ENNReal.ofReal (AsymptoticLinking.ker (w - t⁻¹ • E)) :=
    (measurable_ker.comp (measurable_id.sub_const _)).ennreal_ofReal
  rw [lintegral_const_mul _ (hm.const_mul _), lintegral_const_mul _ hm]
  exact mul_le_mul_left' (mul_le_mul_left' (lintegral_ker_le _ _) _) _

end MathlibExt.KhesinClosed
