import QOU.Transcendental.MathlibExt.KhesinClosed.NetLadder
import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing

/-!
# Means over random polygons: `half_le_good`

One step towards `mean_rung`; see `PolygonMeans.lean`.

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- **Markov's inequality on a set of positive measure**, which need not be measurable. -/
lemma half_le_good {Ω : Type*} [MeasurableSpace Ω] {π : Measure Ω} {G : Set Ω} {g : ℝ≥0∞}
    (hg : g ≠ 0) (hg1 : g ≠ ⊤) (hG : g ≤ π G) {F : Ω → ℝ≥0∞} (hF : Measurable F) {C : ℝ≥0∞}
    (hC : C ≠ ⊤) (h : ∫⁻ v, F v ∂π ≤ C) {p : Ω → Prop} (hp : ∀ᵐ v ∂π, p v) :
    g / 2 ≤ π (G ∩ {v | p v ∧ F v ≤ 2 * (C + 1) / g}) := by
  set T := 2 * (C + 1) / g with hT
  have hTg : T * g = 2 * (C + 1) := ENNReal.div_mul_cancel hg hg1
  have h1 : T * π {v | T ≤ F v} ≤ C := (mul_meas_ge_le_lintegral hF T).trans h
  have h2 : π {v | T ≤ F v} ≤ g / 2 := by
    have hT0 : T ≠ 0 := by
      intro h0; rw [h0, zero_mul] at hTg
      exact absurd hTg.symm (by simp)
    have hT1 : T ≠ ⊤ := ENNReal.div_ne_top (by finiteness) hg
    have h3 : T * (g / 2) = C + 1 := by
      rw [← mul_div_assoc, hTg, mul_comm, mul_div_assoc, ENNReal.div_self (by norm_num) (by simp),
        mul_one]
    have h4 : T * π {v | T ≤ F v} ≤ T * (g / 2) := h1.trans (by rw [h3]; exact le_self_add)
    exact (ENNReal.mul_le_mul_iff_right hT0 hT1).1 h4
  have h5 : π G ≤ π (G ∩ {v | p v ∧ F v ≤ T}) + π {v | T ≤ F v} := by
    refine le_trans (measure_mono_ae ?_) (measure_union_le _ _)
    filter_upwards [hp] with v hv hvG
    rcases le_total (F v) T with h6 | h6
    · exact Or.inl ⟨hvG, hv, h6⟩
    · exact Or.inr h6
  have h6 : g / 2 + g / 2 ≤ π (G ∩ {v | p v ∧ F v ≤ T}) + g / 2 := by
    rw [ENNReal.add_halves]
    exact (hG.trans h5).trans (add_le_add le_rfl h2)
  exact (ENNReal.add_le_add_iff_right (ENNReal.div_ne_top hg1 (by norm_num))).1 h6

end

end MathlibExt.KhesinClosed
