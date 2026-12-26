import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin.DressedKernelPosSemidefIffReal
import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin

/-!
# `AlphaEmT35Linchpin`, step 3 of 9: `hadronLineParam_pos`

Split from `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadronLineParam_pos
-/


namespace QOU.StandardModel.AlphaEmT35Linchpin

open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)


theorem hadronLineParam_pos (α : ℝ) : 0 < hadronLineParam α := by
  unfold hadronLineParam
  exact Real.exp_pos _


end ArchimedeanHadronLineBridge
end QOU.StandardModel.AlphaEmT35Linchpin
