import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin.HadronLineParamPos
import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin

/-!
# `AlphaEmT35Linchpin`, step 4 of 9: `two_log_hadronLineParam_eq_neg_alpha`

Split from `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_log_hadronLineParam_eq_neg_alpha
-/


namespace QOU.StandardModel.AlphaEmT35Linchpin

open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)


/-- Exact logarithmic coupling identity: `2 * log (hadronLineParam α) = -α`. -/
theorem two_log_hadronLineParam_eq_neg_alpha (α : ℝ) :
    2 * Real.log (hadronLineParam α) = -α := by
  unfold hadronLineParam
  rw [Real.log_exp]
  ring


end ArchimedeanHadronLineBridge
end QOU.StandardModel.AlphaEmT35Linchpin
