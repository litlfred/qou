import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HeYpair

/-!
# `FiveTwoEnvelopeInstance`, step 28 of 61: `re_Ypair_neg_of_disc_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 re_Ypair_neg_of_disc_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ## The real-pair regime, past the collision

`pairDisc φ > 0` is `Ioo φ₀ π`, where the pair is real. Everything the transport
needs there is the mirror of the complex case, and the two facts it turns on are
`pairGamma = 1/t > 0` (from `gamma_rel`) and `pairBeta > 0`.

⚠ `pairBeta > 0` is not "obvious from the picture". It is what says both real
roots are **negative** — and if it failed, both would be positive, contradicting
Route 36 G8's measurement that exactly one root per arc point is positive real.
It is proved here from `pairDisc > 0` alone, by an inequality rather than by
appealing to where `φ₀` sits. -/

theorem re_Ypair_neg_of_disc_pos {φ : ℝ} (h : 0 ≤ pairDisc φ) :
    ((Ypair φ).1).re < 0 ∧ ((Ypair φ).2).re < 0 ∧
      ((Ypair φ).1).im = 0 ∧ ((Ypair φ).2).im = 0 := by
  have hb : 0 < pairBeta φ := pairBeta_pos (Real.cos_le_one φ) (realRootPath_pos φ)
    (realRootPath_lt_one φ) (unitCubic_realRootPath φ) h
  have hγ : 0 < pairGamma φ := pairGamma_pos (realRootPath_pos φ) (unitCubic_realRootPath φ)
  have hlt : Real.sqrt (pairDisc φ) < pairBeta φ := by
    have hle : pairDisc φ < pairBeta φ ^ 2 := by
      have : pairDisc φ = pairBeta φ ^ 2 - 4 * pairGamma φ := rfl
      linarith
    calc Real.sqrt (pairDisc φ) < Real.sqrt (pairBeta φ ^ 2) := by
          exact Real.sqrt_lt_sqrt h hle
      _ = pairBeta φ := by rw [Real.sqrt_sq hb.le]
  have hnn : 0 ≤ Real.sqrt (pairDisc φ) := Real.sqrt_nonneg _
  rw [Ypair_of_disc_pos h]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp <;> linarith

end QOU.QBeta.FiveTwoDeformedSaddle
