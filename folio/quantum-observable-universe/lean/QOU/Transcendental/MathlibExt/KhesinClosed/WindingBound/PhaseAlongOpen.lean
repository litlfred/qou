import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.AbsSubLeOfLocal

/-!
# A bound for the winding number: `phase_along_open`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 phase_along_open
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

/-- The angle of the circle map along a curve that need not be closed. -/
lemma phase_along_open {L : ℝ} (hL : 0 < L) {γ η : ℝ → R3} (hγ : Reg L γ) (hη : ClosedCurve 1 η)
    (hd : ∀ s ∈ Icc 0 L, ∀ t ∈ Icc (0 : ℝ) 1, γ s ≠ η t) {s : ℝ} (hs : s ∈ Icc 0 L) :
    IntervalIntegrable (lineDens 1 γ η) volume 0 L ∧ ∀ᶠ t in 𝓝[Icc 0 L] s,
      phase 1 η (γ t) = phase 1 η (γ s) *
        Circle.exp (∫ u in s..t, 2 * Real.pi * lineDens 1 γ η u) := by
  let γ' := cat L γ (rev L γ)
  have he : γ L = rev L γ 0 := by rw [rev, sub_zero]
  have hγ' : ClosedCurve (L + L) γ' := (Reg.cat hL.le hL.le hγ hγ.rev he).closedCurve (by linarith)
    (by
      change cat L γ (rev L γ) (L + L) = cat L γ (rev L γ) 0
      rw [cat_of_ge (by linarith), cat_of_lt hL, rev]; congr 1; ring)
  have e1 : ∀ t ≤ L, γ' t = γ t := fun t ht => cat_of_le he ht
  have hd' : ∀ s ∈ Icc 0 (L + L), ∀ t ∈ Icc (0 : ℝ) 1, γ' s ≠ η t := fun s hs t ht => by
    rcases le_total s L with h | h
    · rw [e1 s h]; exact hd s ⟨hs.1, h⟩ t ht
    · change cat L γ (rev L γ) s ≠ _
      rw [cat_of_ge h, rev]; exact hd _ ⟨by linarith [hs.2], by linarith⟩ t ht
  have e2 : ∀ u < L, lineDens 1 γ' η u = lineDens 1 γ η u := fun u hu => by
    have h1 : γ' =ᶠ[𝓝 u] γ := cat_eventuallyEq_left hu
    unfold lineDens
    rw [h1.deriv_eq, e1 u hu.le]
  have hI := (lineDens_data hγ' hη hd').1
  have hLm : L ∈ uIcc 0 (L + L) := by rw [uIcc_of_le (by linarith)]; exact ⟨hL.le, by linarith⟩
  have hae : ∀ᵐ u : ℝ, u ∈ Iic L → lineDens 1 γ' η u = lineDens 1 γ η u := by
    filter_upwards [compl_mem_ae_iff.2 (measure_singleton L (μ := volume))] with u hu hu'
    exact e2 u (lt_of_le_of_ne hu' hu)
  refine ⟨?_, ?_⟩
  · refine (hI.mono_set (uIcc_subset_uIcc_left hLm)).congr_ae ?_
    rw [uIoc_of_le hL.le]
    refine (ae_restrict_iff' measurableSet_Ioc).2 ?_
    filter_upwards [hae] with u hu hu' using hu hu'.2
  · have h1 := phase_along hγ' hη hd' (s := s) ⟨hs.1, by linarith [hs.2]⟩
    have h2 := h1.filter_mono (nhdsWithin_mono s (Icc_subset_Icc_right (by linarith :
      L ≤ L + L)))
    filter_upwards [h2, self_mem_nhdsWithin] with t ht htI
    rw [e1 t htI.2, e1 s hs.2] at ht
    rw [ht]
    congr 2
    refine intervalIntegral.integral_congr_ae ?_
    filter_upwards [hae] with u hu hu'
    rw [hu (hu'.2.trans (max_le hs.2 htI.2))]

end MathlibExt.KhesinClosed
