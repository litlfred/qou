import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ContinuousAtArcX

/-!
# `FiveTwoEnvelopeInstance`, step 55 of 61: `continuousAt_envelopeS_concrete`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 continuousAt_envelopeS_concrete
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`hcont`.** `envelopeS` is continuous at every point of `Icc 0 π`, endpoint
included — which is where `continuousAt_re_cLiTwoExt` earns its place: at `φ = π`
the arguments `x·Ypair.2` and `Ypair.2/x` are both `−Ypair.2 π > 1`, sitting
**on** Li₂'s cut, and no continuity statement about `cLiTwoExt` itself is true
there. -/
theorem continuousAt_envelopeS_concrete {φ : ℝ} (hlo : 0 ≤ φ) (hhi : φ ≤ π) :
    ContinuousAt (envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2)) φ := by
  have hX := continuousAt_arcX φ
  have hX0 := arcX_ne_zero φ
  have hslit := neg_Ypair_mem_slitPlane_all φ
  have hYr := continuousAt_Yreal φ
  have hY1 : ContinuousAt (fun u => (Ypair u).1) φ := continuous_Ypair.fst.continuousAt
  have hY2 : ContinuousAt (fun u => (Ypair u).2) φ := continuous_Ypair.snd.continuousAt
  have hrpos : 0 < (Yreal φ).re := by simpa [Yreal] using realRootPath_pos φ
  -- `sin φ > 0` whenever the pair is NOT complex: `pairDisc 0 < 0` rules out `φ = 0`
  have hsin_of : 0 ≤ pairDisc φ → φ < π → 0 < Real.sin φ := by
    intro hd hπ
    rcases eq_or_lt_of_le hlo with h0 | h0
    · rw [← h0] at hd; linarith [pairDisc_zero_neg]
    · exact Real.sin_pos_of_pos_of_lt_pi h0 hπ
  rcases eq_or_lt_of_le hhi with hπ | hπ
  · -- the endpoint: `arcX π = −1`, so `x·y` and `y/x` are both `−y`
    subst hπ
    obtain ⟨hb1, hb2, hi1, hi2⟩ := Ypair_pi_bracket
    have hcut : ∀ y : ℂ, y.im = 0 → -1 < y.re → y.re < 1 →
        (y ∈ notCut ∧ arcX π * y ∈ notCut ∧ y / arcX π ∈ notCut) := by
      intro y hyi h1 h2
      rw [arcX_pi]
      refine ⟨Or.inr h2, Or.inr ?_, Or.inr ?_⟩
      · simp [Complex.neg_re]; linarith
      · simp [Complex.div_re, Complex.normSq_apply, hyi]; linarith
    have hn1 : ((Ypair π).1).re < 0 := (re_Ypair_neg_of_disc_pos (le_of_lt (pairDisc_pi_pos Real.cos_pi
      (unitCubic_realRootPath π) (realRootPath_pos π) (realRootPath_lt_one π)))).1
    refine ContinuousAt.add (ContinuousAt.add ?_ ?_) ?_
    · obtain ⟨n1, n2, n3⟩ := hcut (Yreal π) (by simp [Yreal])
        (by simpa [Yreal] using lt_trans (by norm_num) (realRootPath_pos π))
        (by simpa [Yreal] using realRootPath_lt_one π)
      exact continuousAt_re_deformedV_comp hX hYr hX0 (Or.inl n1) (Or.inl n2)
        (Or.inl n3) (Or.inr hrpos)
    · obtain ⟨n1, n2, n3⟩ := hcut _ hi1 hb1 (by linarith)
      exact continuousAt_re_deformedV_comp hX hY1 hX0 (Or.inl n1) (Or.inl n2)
        (Or.inl n3) (Or.inl hslit.1)
    · have hpos : (1 : ℝ) < -((Ypair π).2).re := by linarith
      have hval : arcX π * (Ypair π).2 = ((-((Ypair π).2).re : ℝ) : ℂ) := by
        rw [arcX_pi]; apply Complex.ext <;> simp [hi2]
      have hval' : (Ypair π).2 / arcX π = ((-((Ypair π).2).re : ℝ) : ℂ) := by
        rw [arcX_pi]; apply Complex.ext <;>
          simp [Complex.div_re, Complex.div_im, Complex.normSq_apply, hi2]
      exact continuousAt_re_deformedV_comp hX hY2 hX0
        (Or.inl (Or.inr (by linarith))) (Or.inr ⟨_, hpos, hval⟩)
        (Or.inr ⟨_, hpos, hval'⟩) (Or.inl hslit.2)
  · refine ContinuousAt.add (ContinuousAt.add ?_ ?_) ?_
    · obtain ⟨n1, n2, n3⟩ := notCut_Yreal hlo hπ
      exact continuousAt_re_deformedV_comp hX hYr hX0 (Or.inl n1) (Or.inl n2)
        (Or.inl n3) (Or.inr hrpos)
    · rcases lt_or_ge (pairDisc φ) 0 with hd | hd
      · obtain ⟨n1, n2, n3⟩ := notCut_Ypair_fst hd hlo hπ
        exact continuousAt_re_deformedV_comp hX hY1 hX0 (Or.inl n1) (Or.inl n2)
          (Or.inl n3) (Or.inl hslit.1)
      · have hv := vSide_Ypair_fst (ne_of_gt (hsin_of hd hπ))
        exact continuousAt_re_deformedV_comp hX hY1 hX0 (Or.inl hv.hc₁)
          (Or.inl hv.hc₂) (Or.inl hv.hc₃) (Or.inl hslit.1)
    · rcases lt_or_ge (pairDisc φ) 0 with hd | hd
      · obtain ⟨n1, n2, n3⟩ := notCut_Ypair_snd hd hlo hπ
        exact continuousAt_re_deformedV_comp hX hY2 hX0 (Or.inl n1) (Or.inl n2)
          (Or.inl n3) (Or.inl hslit.2)
      · have hv := vSide_Ypair_snd (ne_of_gt (hsin_of hd hπ))
        exact continuousAt_re_deformedV_comp hX hY2 hX0 (Or.inl hv.hc₁)
          (Or.inl hv.hc₂) (Or.inl hv.hc₃) (Or.inl hslit.2)

end QOU.QBeta.FiveTwoDeformedSaddle
