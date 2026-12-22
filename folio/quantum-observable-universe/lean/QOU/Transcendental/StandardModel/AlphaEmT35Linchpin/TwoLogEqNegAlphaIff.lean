import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin.TwoLogHadronLineParamEqNegAlpha
import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin

/-!
# `AlphaEmT35Linchpin`, step 5 of 9: `two_log_eq_neg_alpha_iff`

Split from `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_log_eq_neg_alpha_iff
-/


namespace QOU.StandardModel.AlphaEmT35Linchpin

open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)


/-- **Bidirectional Equivalence (`2 ln t = -α ↔ t = exp(-α / 2)`):**
For any `t > 0`, the `HadronChargeLineCoulomb` pair splitting `2 log t` equals `-α` if and only if
`t = exp(-α / 2)`. -/
theorem two_log_eq_neg_alpha_iff (t α : ℝ) (ht : 0 < t) :
    2 * Real.log t = -α ↔ t = hadronLineParam α := by
  unfold hadronLineParam
  constructor
  · intro h
    have hlog : Real.log t = -α / 2 := by linarith
    rw [← hlog, Real.exp_log ht]
  · rintro rfl
    exact two_log_hadronLineParam_eq_neg_alpha α


end ArchimedeanHadronLineBridge
end QOU.StandardModel.AlphaEmT35Linchpin
