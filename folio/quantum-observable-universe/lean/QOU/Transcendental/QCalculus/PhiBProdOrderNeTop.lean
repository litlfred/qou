import QOU.Transcendental.QCalculus.ModularDoubleShiftCocycle
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Meromorphic.Divisor

/-!
# `modularDoubleRatio` is not locally zero ⇐ its two products are not locally zero

Pure `WithTop`-order brick over `QCalculus.ModularDoubleShiftCocycle`
(`0` `Complex.exp`, `0` `Real.pi`, `0` `QOU/Transcendental/` imports):
if both infinite products `z ↦ ∏' k, numF z k` and `z ↦ ∏' k, denF z k` are
meromorphic on `ℂ` with `meromorphicOrderAt … ≠ ⊤`, then
`meromorphicOrderAt (modularDoubleRatio numF denF) z ≠ ⊤`.

-- Ref: [leitner2026] docs/audits/2026-07-25-faddeev-uniqueness-keystone-state.md
-/

open Set
open QOU.MathlibExt.ModularDoubleShiftCocycle

namespace QOU.QBeta.PhiBProdOrderNeTop

/-- **`modularDoubleRatio` has finite meromorphic order given both products are locally nonzero.** -/
theorem phiBProd_order_ne_top_of_products
    (numF denF : ℂ → ℕ → ℂ)
    (hnumM : MeromorphicOn (fun z => ∏' k, numF z k) univ)
    (hdenM : MeromorphicOn (fun z => ∏' k, denF z k) univ)
    (hnum0 : ∀ z, meromorphicOrderAt (fun z => ∏' k, numF z k) z ≠ ⊤)
    (hden0 : ∀ z, meromorphicOrderAt (fun z => ∏' k, denF z k) z ≠ ⊤)
    (z : ℂ) :
    meromorphicOrderAt (modularDoubleRatio numF denF) z ≠ ⊤ := by
  have hfun : modularDoubleRatio numF denF
      = (fun z => ∏' k, numF z k) / (fun z => ∏' k, denF z k) := by
    funext z; rfl
  rw [hfun, div_eq_mul_inv,
      meromorphicOrderAt_mul (hnumM z (mem_univ z)) (hdenM z (mem_univ z)).inv,
      meromorphicOrderAt_inv]
  refine WithTop.add_ne_top.mpr ⟨hnum0 z, ?_⟩
  rw [ne_eq, LinearOrderedAddCommGroupWithTop.neg_eq_top]
  exact hden0 z

end QOU.QBeta.PhiBProdOrderNeTop
