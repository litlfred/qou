import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.ExistsLipschitzBall

/-!
# Uniform bounds for the solutions of the geodesic equation: `exists_lower`

One step towards `lintegral_two_geodesics`; see `GeodesicBounds.lean`.

Archimedean step: T3 exists_lower
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

lemma exists_lower {g : E → E →L[ℝ] E →L[ℝ] ℝ} (hg : Continuous g)
    (hp : ∀ x v, v ≠ 0 → 0 < g x v v) (R : ℝ) :
    ∃ c : ℝ, 0 < c ∧ ∀ x v, ‖x‖ ≤ R → c * ‖v‖ ^ 2 ≤ g x v v := by
  have hK : IsCompact (Metric.closedBall (0 : E) R ×ˢ Metric.sphere (0 : E) 1) :=
    (isCompact_closedBall _ _).prod (isCompact_sphere _ _)
  have hF : Continuous fun p : E × E => g p.1 p.2 p.2 :=
    ((hg.comp continuous_fst).clm_apply continuous_snd).clm_apply continuous_snd
  obtain ⟨c, hc, h⟩ : ∃ c : ℝ, 0 < c ∧ ∀ p ∈ Metric.closedBall (0 : E) R ×ˢ Metric.sphere (0 : E) 1,
      c ≤ g p.1 p.2 p.2 := by
    rcases (Metric.closedBall (0 : E) R ×ˢ Metric.sphere (0 : E) 1).eq_empty_or_nonempty with
      h0 | h0
    · exact ⟨1, one_pos, by rw [h0]; simp⟩
    · obtain ⟨p, hpm, hmin⟩ := hK.exists_isMinOn h0 hF.continuousOn
      refine ⟨_, hp p.1 p.2 fun e => ?_, fun q hq => hmin hq⟩
      have := hpm.2; rw [e] at this; simp at this
  refine ⟨c, hc, fun x v hx => ?_⟩
  by_cases hv : v = 0
  · rw [hv]; simp
  have hn : 0 < ‖v‖ := norm_pos_iff.2 hv
  have h1 := h (x, ‖v‖⁻¹ • v) ⟨mem_closedBall_zero_iff.2 hx, by
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']⟩
  simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul] at h1
  have h2 : ‖v‖ ^ 2 * (‖v‖⁻¹ * (‖v‖⁻¹ * g x v v)) = g x v v := by field_simp
  rw [← h2, mul_comm]
  gcongr

end general

end MathlibExt.KhesinClosed
