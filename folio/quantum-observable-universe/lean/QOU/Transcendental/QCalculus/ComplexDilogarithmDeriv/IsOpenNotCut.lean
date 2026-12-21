import QOU.Core.ComplexCutDomains
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit.HasDerivAtCLiTwoExtRadial
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# `ComplexDilogarithmDeriv`, step 1 of 8: `isOpen_notCut`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 isOpen_notCut
-/

namespace QOU.MathlibExt

open Complex MeasureTheory Metric Set Interval

/-! ### `ℂ ∖ [1,∞)` is open -/

/-- **`ℂ ∖ [1,∞)` is open.** Its complement `{w | w.im = 0 ∧ 1 ≤ w.re}` is the
intersection of two closed preimages. -/
theorem isOpen_notCut : IsOpen notCut := by
  have hc : notCutᶜ
      = (fun w : ℂ => w.im) ⁻¹' {0} ∩ (fun w : ℂ => w.re) ⁻¹' Ici 1 := by
    ext w; simp [notCut, not_or, not_lt]
  rw [← isClosed_compl_iff, hc]
  exact (isClosed_singleton.preimage Complex.continuous_im).inter
    (isClosed_Ici.preimage Complex.continuous_re)
end QOU.MathlibExt
