import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HasDerivAtCollQuartic

/-!
# `FiveTwoEnvelopeInstance`, step 58 of 61: `strictMonoOn_realRootPath`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 strictMonoOn_realRootPath
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`t` is strictly increasing in `φ` on `[0,π]`**, which is what turns
uniqueness in `t` into uniqueness in `φ`. Two signs: `dt/dc < 0` (numerator
`−2t(1−t) < 0` over a denominator `≥ 7/4`) and `dc/dφ = −sin φ < 0`. -/
theorem strictMonoOn_realRootPath : StrictMonoOn realRootPath (Set.Icc 0 π) := by
  refine strictMonoOn_of_deriv_pos (convex_Icc _ _)
    (fun φ _ => (hasDerivAt_realRootPath' φ).continuousAt.continuousWithinAt) ?_
  intro φ hφ
  rw [interior_Icc] at hφ
  rw [(hasDerivAt_realRootPath' φ).deriv, realRootPath']
  have ht0 : 0 < realRoot (Real.cos φ) := realRoot_pos _
  have ht1 : realRoot (Real.cos φ) < 1 := realRoot_lt_one _
  have hden : 7 / 4 ≤ 3 * realRoot (Real.cos φ) ^ 2
      - 4 * Real.cos φ * realRoot (Real.cos φ) + (2 * Real.cos φ + 1) :=
    unitCubic_deriv_ge ht0 ht1 (unitCubic_realRoot _)
  have hsin : 0 < Real.sin φ := Real.sin_pos_of_pos_of_lt_pi hφ.1 hφ.2
  have hnum : -(-2 * realRoot (Real.cos φ) ^ 2 + 2 * realRoot (Real.cos φ)) < 0 := by
    nlinarith [ht0, ht1]
  have hd : 0 < 3 * realRoot (Real.cos φ) ^ 2 - 4 * Real.cos φ * realRoot (Real.cos φ)
      + 2 * Real.cos φ + 1 := by linarith
  have hfrac : -(-2 * realRoot (Real.cos φ) ^ 2 + 2 * realRoot (Real.cos φ))
      / (3 * realRoot (Real.cos φ) ^ 2 - 4 * Real.cos φ * realRoot (Real.cos φ)
        + 2 * Real.cos φ + 1) < 0 := div_neg_of_neg_of_pos hnum hd
  nlinarith [hfrac, hsin]

end QOU.QBeta.FiveTwoDeformedSaddle
