import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin.HadronLineEmEnergyAndPpSubNn
import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin

/-!
# `AlphaEmT35Linchpin`, step 7 of 9: `hadronLineParam_sq`

Split from `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadronLineParam_sq
-/


namespace QOU.StandardModel.AlphaEmT35Linchpin

open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)


/-- Exact double-braiding holonomy square `(hadronLineParam α)² = exp(-α)`. -/
theorem hadronLineParam_sq (α : ℝ) :
    (hadronLineParam α) ^ 2 = Real.exp (-α) := by
  unfold hadronLineParam
  rw [← Real.exp_nat_mul]
  congr 1
  ring


end ArchimedeanHadronLineBridge
end QOU.StandardModel.AlphaEmT35Linchpin
