import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HasDerivAtEnvelopeSConcreteOfNe

/-!
# `FiveTwoEnvelopeInstance`, step 41 of 61: `total_of_deriv_on_ioo`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 total_of_deriv_on_ioo
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ## `Ioo`, not `Ico` — the `φ = 0` endpoint dissolves

`envelopeS_total` asks for the derivative on `Ico 0 π`, i.e. **including** the
left endpoint. That is stronger than the mathematics needs, and it was the one
thing standing between `hasDerivAt_envelopeS_concrete` and the transport: three
of its inputs (`vSide_*`, `logSumA_concrete`, `logSumB_concrete`) carry
`sin φ ≠ 0`, which fails at `φ = 0`.

Mathlib's `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le` wants the
derivative only on the **open** interval, with continuity on the closed one — so
splitting at the exceptional point handles `φ₀` and the two endpoints in one
stroke, and no endpoint derivative is needed at all.

⚠ Worth stating plainly: this is not a workaround for a hard step, it is a
hypothesis that was too strong to begin with. The `Ico` form was written when
the exceptional point was the only endpoint anyone was thinking about. -/

theorem total_of_deriv_on_ioo {f : ℝ → ℝ} {b c : ℝ} (hc0 : 0 < c) (hcb : c < b)
    (hcont : ContinuousOn f (Set.Icc 0 b))
    (hderiv : ∀ φ ∈ Set.Ioo (0 : ℝ) b, φ ≠ c → HasDerivAt f (2 * φ) φ) :
    f b = f 0 + b ^ 2 := by
  have hint : ∀ u v : ℝ, IntervalIntegrable (fun φ : ℝ => 2 * φ) MeasureTheory.volume u v :=
    fun u v => (continuous_const.mul continuous_id).intervalIntegrable u v
  have hval : ∀ u v : ℝ, (∫ φ in u..v, 2 * φ) = v ^ 2 - u ^ 2 := by
    intro u v
    rw [intervalIntegral.integral_const_mul, integral_id]
    ring
  -- left piece `[0, c]`
  have hleft := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hc0.le
    (hcont.mono (Set.Icc_subset_Icc le_rfl hcb.le))
    (fun φ hφ => hderiv φ ⟨hφ.1, lt_trans hφ.2 hcb⟩ (ne_of_lt hφ.2)) (hint 0 c)
  -- right piece `[c, b]`
  have hright := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hcb.le
    (hcont.mono (Set.Icc_subset_Icc hc0.le le_rfl))
    (fun φ hφ => hderiv φ ⟨lt_trans hc0 hφ.1, hφ.2⟩ (ne_of_gt hφ.1)) (hint c b)
  rw [hval] at hleft hright
  linarith

end QOU.QBeta.FiveTwoDeformedSaddle
