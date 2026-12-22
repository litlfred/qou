import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.ExistsIntDVdyMul
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.LogSumAEqLog
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

/-!
# `FiveTwoEnvelopeWiring`, step 10 of 10: `re_dVdy_mul_eq_zero_of_real`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_dVdy_mul_eq_zero_of_real
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt


/-- **Hence the envelope condition holds at any curve point with a REAL root and
a real derivative** — which is exactly the positive real root's situation.

`dVdy · y = 2πi·k` makes `dVdy` purely imaginary when `y` is real, and a real
`Y'` then leaves nothing in the real part. This is Route 30's leak, discharged
rather than assumed. -/
theorem re_dVdy_mul_eq_zero_of_real {x : ℂ} {t t' : ℝ} (hx : x ≠ 0) (ht : t ≠ 0)
    (h1 : (1 : ℂ) - (t : ℂ) ≠ 0) (h2 : (1 : ℂ) - x * (t : ℂ) ≠ 0)
    (h3 : (1 : ℂ) - (t : ℂ) / x ≠ 0) (hc : curve x (t : ℂ) = 0) :
    (dVdy x (t : ℂ) * (t' : ℂ)).re = 0 := by
  have htc : ((t : ℝ) : ℂ) ≠ 0 := by simpa using ht
  obtain ⟨k, hk⟩ := exists_int_dVdy_mul hx htc h1 h2 h3 hc
  -- `dVdy = −k·2πi / t`, purely imaginary since `t` is real
  have hre : (dVdy x (t : ℂ)).re = 0 := by
    have hval : dVdy x (t : ℂ) = -(k * (2 * Real.pi * Complex.I)) / ((t : ℝ) : ℂ) := by
      field_simp at hk ⊢
      linear_combination hk
    rw [hval]
    simp [Complex.div_re, Complex.ofReal_re, Complex.ofReal_im]
  exact re_mul_eq_zero_of_im_axis hre


end QOU.QBeta.FiveTwoDeformedSaddle
