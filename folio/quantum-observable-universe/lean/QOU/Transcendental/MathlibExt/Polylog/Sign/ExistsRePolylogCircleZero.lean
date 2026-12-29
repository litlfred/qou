import QOU.Transcendental.MathlibExt.Polylog.Sign.StrictAntiOnRePolylogCircle

/-!
# `Sign`, step 21 of 23: `exists_re_polylog_circle_zero`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 exists_re_polylog_circle_zero
-/

namespace Polylog
open Complex

/-- One zero, strictly between `arccos (1/4)` and `π/2`. -/
theorem exists_re_polylog_circle_zero {m : ℕ} (hm : 3 ≤ m) :
    ∃ θ ∈ Set.Ico (Real.arccos (1 / 4)) (Real.pi / 2), ∀ t ∈ Set.Icc 0 Real.pi,
      ((0 < (polylog m (exp (t * I))).re ↔ t < θ) ∧
        ((polylog m (exp (t * I))).re = 0 ↔ t = θ)) := by
  have hA := strictAntiOn_re_polylog_circle hm
  obtain ⟨s, hs⟩ : ∃ s, m = s + 1 := ⟨m - 1, by omega⟩
  have hc : Continuous fun t : ℝ => (polylog m (exp (t * I))).re := by
    subst hs
    exact Complex.continuous_re.comp (continuous_iff_continuousAt.mpr fun t =>
      (hasDerivAt_polylog_circle (by omega) t).continuousAt)
  have hpi := Real.pi_pos
  have hhalf : (polylog m (exp ((Real.pi / 2 : ℝ) * I))).re < 0 := by
    have : exp ((Real.pi / 2 : ℝ) * I) = I := by push_cast; exact exp_pi_div_two_mul_I
    rw [this]; exact re_polylog_I_neg hm
  have hq : ∀ t : ℝ, 1 / 4 < Real.cos t → 0 < (polylog m (exp (t * I))).re := fun t ht =>
    re_polylog_pos_of_quarter_lt hm (by rw [norm_exp_ofReal_mul_I]) (by rwa [exp_ofReal_mul_I_re])
  obtain ⟨θ, hθ, h0⟩ := intermediate_value_Icc' (by positivity : (0 : ℝ) ≤ Real.pi / 2)
    hc.continuousOn ⟨hhalf.le, (hq 0 (by norm_num)).le⟩
  have hθI : θ ∈ Set.Icc 0 Real.pi := ⟨hθ.1, by linarith [hθ.2]⟩
  have h0' : (polylog m (exp (θ * I))).re = 0 := h0
  refine ⟨θ, ⟨?_, lt_of_le_of_ne hθ.2 ?_⟩, fun t ht => ⟨?_, ?_⟩⟩
  · rw [← Real.arccos_cos hθI.1 hθI.2]
    refine Real.arccos_le_arccos (not_lt.mp fun h => ?_)
    exact (hq θ h).ne' h0'
  · rintro rfl
    exact hhalf.ne h0'
  · rw [← h0']
    exact hA.lt_iff_gt hθI ht
  · rw [← h0']
    exact ⟨fun h => hA.injOn ht hθI h, fun h => by rw [h]⟩

end Polylog
