import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance

/-!
# The envelope of the `5_2` saddle along the unit circle, every item

The integration step for any three root paths, an example that satisfies its hypotheses, and the
statement without hypotheses for the labelled roots `Yreal`, `Ypair`.

Archimedean step: T3 `envelope_every_item`.
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex Set QOU.MathlibExt

/-- **Every item of the page.** If the envelope `S` of three root paths is continuous on `[0, π]` with
`S' = 2 φ` on `[0, π)` except possibly at one point, then `S π = S 0 + π²`. The function `φ²` satisfies
both hypotheses, with the conclusion `π² = 0 + π²`. For the labelled roots, `S' = 2 φ` at every point
of `(0, π)` where the pair discriminant is nonzero, that discriminant has exactly one zero in `(0, π)`,
`S` is continuous on `[0, π]`, and `S π = S 0 + π²` without any hypothesis. -/
theorem envelope_every_item :
    (∀ (Y₁ Y₂ Y₃ : ℝ → ℂ) (c : ℝ), ContinuousOn (envelopeS Y₁ Y₂ Y₃) (Icc 0 π) →
      (∀ φ ∈ Ico (0 : ℝ) π, φ ≠ c → HasDerivAt (envelopeS Y₁ Y₂ Y₃) (2 * φ) φ) →
      envelopeS Y₁ Y₂ Y₃ π = envelopeS Y₁ Y₂ Y₃ 0 + π ^ 2) ∧
    (ContinuousOn (fun φ : ℝ => φ ^ 2) (Icc 0 π) ∧
      (∀ φ : ℝ, HasDerivAt (fun φ : ℝ => φ ^ 2) (2 * φ) φ) ∧ π ^ 2 = (0 : ℝ) ^ 2 + π ^ 2) ∧
    (∀ φ : ℝ, 0 < φ → φ < π → pairDisc φ ≠ 0 →
      HasDerivAt (envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2)) (2 * φ) φ) ∧
    (∃! φ : ℝ, φ ∈ Ioo 0 π ∧ pairDisc φ = 0) ∧
    ContinuousOn (envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2)) (Icc 0 π) ∧
    envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2) π
      = envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2) 0 + π ^ 2 := by
  refine ⟨fun _ _ _ _ h1 h2 => envelopeS_total h1 h2,
    ⟨(continuous_pow 2).continuousOn, fun φ => by simpa using hasDerivAt_pow 2 φ, by ring⟩,
    fun φ h0 hπ hd => hasDerivAt_envelopeS_concrete_of_ne hd h0 hπ, ?_,
    continuousOn_envelopeS_concrete, envelopeS_total_concrete_final⟩
  obtain ⟨c, hc, hcz⟩ := exists_collision
  exact ⟨c, ⟨hc, hcz⟩, fun φ h => pairDisc_eq_zero_unique ⟨h.1.1.le, h.1.2.le⟩ ⟨hc.1.le, hc.2.le⟩ h.2 hcz⟩

end QOU.QBeta.FiveTwoDeformedSaddle
