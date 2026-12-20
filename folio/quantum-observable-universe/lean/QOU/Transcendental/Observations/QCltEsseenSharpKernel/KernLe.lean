import QOU.Transcendental.Observations.QCltEsseenSharpKernel.KernLeInvSq

/-!
# `QCltEsseenSharpKernel`, step 8 of 13: `kern_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kern_le
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

theorem kern_le (hT : 0 < T) (y : ℝ) : kern T y ≤ 4 * T / π * (1 + (T * y) ^ 2)⁻¹ := by
  have hπ := Real.pi_pos
  rw [kern]
  split_ifs with hy
  · subst hy
    rw [mul_zero, zero_pow two_ne_zero, add_zero, inv_one, mul_one,
      div_le_div_iff₀ (by positivity) hπ]
    nlinarith
  · have hy2 : 0 < y ^ 2 := by positivity
    rw [div_le_iff₀ (by positivity)]
    have h1 := Real.one_sub_sq_div_two_le_cos (x := T * y)
    have h2 := Real.neg_one_le_cos (T * y)
    have e : 4 * T / π * (1 + (T * y) ^ 2)⁻¹ * (π * T * y ^ 2)
        = 4 * (T * y) ^ 2 / (1 + (T * y) ^ 2) := by
      field_simp
    rw [e, le_div_iff₀ (by positivity)]
    nlinarith [sq_nonneg (T * y)]

end QOU.Observations.QCltEsseenSharpKernel
