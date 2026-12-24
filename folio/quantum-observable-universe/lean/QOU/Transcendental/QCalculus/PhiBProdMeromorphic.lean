import QOU.Transcendental.QCalculus.ModularDoubleShiftCocycle
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Meromorphic.Divisor

/-!
# `modularDoubleRatio` is meromorphic ⇐ its two infinite products are analytic

Pure meromorphic-quotient brick over `QCalculus.ModularDoubleShiftCocycle`
(`0` `Complex.exp`, `0` `Real.pi`, `0` `QOU/Transcendental/` imports):
if `z ↦ ∏' k, numF z k` and `z ↦ ∏' k, denF z k` are analytic on `ℂ`, then
`modularDoubleRatio numF denF` is meromorphic on `ℂ`.

-- Ref: [leitner2026] docs/audits/2026-07-25-faddeev-uniqueness-keystone-state.md
-/

open Set
open QOU.MathlibExt.ModularDoubleShiftCocycle

namespace QOU.QBeta.PhiBProdMeromorphic

/-- **`modularDoubleRatio` is meromorphic on `ℂ` given analyticity of its two products.** -/
theorem phiBProd_meromorphicOn_of_analytic
    (numF denF : ℂ → ℕ → ℂ)
    (hnum : AnalyticOnNhd ℂ (fun z => ∏' k, numF z k) univ)
    (hden : AnalyticOnNhd ℂ (fun z => ∏' k, denF z k) univ) :
    MeromorphicOn (modularDoubleRatio numF denF) univ := by
  have hfun : modularDoubleRatio numF denF
      = (fun z => ∏' k, numF z k) / (fun z => ∏' k, denF z k) := by
    funext z; rfl
  rw [hfun]
  exact hnum.meromorphicOn.div hden.meromorphicOn

end QOU.QBeta.PhiBProdMeromorphic
