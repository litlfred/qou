import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin

/-!
# `AlphaEmT35Linchpin`, step 2 of 9: `dressedKernel_posSemidef_iff_real`

Split from `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dressedKernel_posSemidef_iff_real
-/


namespace QOU.StandardModel.AlphaEmT35Linchpin

open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)


/-- Archimedean `ℝ` specialisation of `dressedKernel_posSemidef_iff` (prescribed `§7c` `_real` bridge). -/
theorem dressedKernel_posSemidef_iff_real (q c_em : ℝ) (Q : Fin 3 → ℝ) :
    (∀ x : Fin 3 → ℝ, 0 ≤ quadForm (1 + c_em • Econn q Q) x) ↔
      (-1 ≤ c_em * kappa q Q ∧ c_em * kappa q Q ≤ 2) :=
  dressedKernel_posSemidef_iff (F := ℝ) q c_em Q


end ArchimedeanHadronLineBridge
end QOU.StandardModel.AlphaEmT35Linchpin
