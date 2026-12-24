import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ContinuousAtReDeformedVComp

/-!
# `FiveTwoEnvelopeInstance`, step 47 of 61: `Ypair_pi_bracket`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 Ypair_pi_bracket
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ### The endpoint `φ = π`, from the cubic alone

Everything needed at `φ = π` follows from `t³ + 2t² − t − 1 = 0` and `0 < t < 1`
by pure algebra — **no numeric bound on `t = 2cos(π/7) − 1 = 0.8019…` is used**,
which matters: that value is measured, and a proof leaning on the decimal would
be leaning on a measurement. -/

/-- The endpoint values, bracketed. `Ypair.2 π < −1` is `β > 2`, i.e. `t > 0`.
`Ypair.1 π > −1` is the one that needs the cubic: it is `√d > t`, i.e.
`t² + t − 1 > 0`. -/
theorem Ypair_pi_bracket :
    ((Ypair π).1).re > -1 ∧ ((Ypair π).2).re < -1 ∧
      ((Ypair π).1).im = 0 ∧ ((Ypair π).2).im = 0 := by
  have hp := unitCubic_realRootPath π
  have ht0 : 0 < realRootPath π := realRootPath_pos π
  have ht1 : realRootPath π < 1 := realRootPath_lt_one π
  have hd : 0 < pairDisc π := pairDisc_pi_pos Real.cos_pi hp ht0 ht1
  have hgt := realRootPath_pi_gt Real.cos_pi hp ht0 ht1
  have hγ : realRootPath π * pairGamma π = 1 := pairGamma_pi_rel hp
  have hcub := realRootPath_pi_cubic Real.cos_pi hp
  have hb : pairBeta π = realRootPath π + 2 := pairBeta_pi Real.cos_pi
  have hsq : Real.sqrt (pairDisc π) ^ 2 = pairDisc π := Real.sq_sqrt hd.le
  have hnn : 0 ≤ Real.sqrt (pairDisc π) := Real.sqrt_nonneg _
  have hdd : pairDisc π = pairBeta π ^ 2 - 4 * pairGamma π := rfl
  -- `√d > t` ⟺ `d > t²` ⟺ `t² + t − 1 > 0`
  have hlow : realRootPath π < Real.sqrt (pairDisc π) := by
    nlinarith [hsq, hnn, hdd, hb, hγ, ht0, hgt]
  rw [Ypair_of_disc_pos hd.le]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp <;> nlinarith [hb, ht0, hnn, hlow]

end QOU.QBeta.FiveTwoDeformedSaddle
