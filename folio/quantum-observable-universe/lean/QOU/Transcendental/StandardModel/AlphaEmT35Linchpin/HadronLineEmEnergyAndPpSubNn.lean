import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin.TwoLogEqNegAlphaIff
import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin

/-!
# `AlphaEmT35Linchpin`, step 6 of 9: `hadronLine_emEnergy_and_pp_sub_nn`

Split from `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadronLine_emEnergy_and_pp_sub_nn
-/


namespace QOU.StandardModel.AlphaEmT35Linchpin

open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)


/-- Exact hadron-line pair energy and `(pp - nn)` splitting at `t = exp(-α / 2)` (`qou-ha6c`). -/
theorem hadronLine_emEnergy_and_pp_sub_nn (Ef : ℕ → ℕ → ℝ) (hiso : Ef 2 2 = Ef 1 1)
    (α : ℝ) (nA nB : ℕ) :
    QOU.QBeta.HadronChargeLineCoulomb.emEnergy (hadronLineParam α) nA nB =
      -α * ((QOU.QBeta.HadronChargeLineCoulomb.chargeOf nA : ℝ) *
        (QOU.QBeta.HadronChargeLineCoulomb.chargeOf nB : ℝ)) ∧
    (Ef 2 2 + QOU.QBeta.HadronChargeLineCoulomb.emEnergy (hadronLineParam α) 2 2) -
      (Ef 1 1 + QOU.QBeta.HadronChargeLineCoulomb.emEnergy (hadronLineParam α) 1 1) = -α := by
  have ht := hadronLineParam_pos α
  refine ⟨?_, ?_⟩
  · rw [QOU.QBeta.HadronChargeLineCoulomb.log_monodromy _ ht, two_log_hadronLineParam_eq_neg_alpha]
  · rw [QOU.QBeta.HadronChargeLineCoulomb.total_pp_sub_nn Ef hiso _ ht,
      two_log_hadronLineParam_eq_neg_alpha]


end ArchimedeanHadronLineBridge
end QOU.StandardModel.AlphaEmT35Linchpin
