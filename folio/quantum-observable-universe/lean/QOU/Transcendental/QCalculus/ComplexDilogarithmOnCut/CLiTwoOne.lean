import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.HasDerivAtInversionCombo

/-!
# `ComplexDilogarithmOnCut`, step 19 of 26: `cLiTwo_one`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T1 cLiTwo_one
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- `cLiTwo 1 = π²/6` — the series converges *at* `1`, so this is immediate from
`hasSum_one_div_succ_sq`; no boundary theory is involved. -/
theorem cLiTwo_one : cLiTwo 1 = ((Real.pi ^ 2 / 6 : ℝ) : ℂ) := by
  unfold cLiTwo
  have hr := hasSum_one_div_succ_sq
  have hc := Complex.ofRealCLM.hasSum hr
  refine HasSum.tsum_eq ?_
  refine hc.congr_fun ?_
  intro k
  simp only [Complex.ofRealCLM_apply]
  push_cast
  ring

end QOU.MathlibExt
