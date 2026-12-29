import QOU.Transcendental.QCalculus.HadamardQuotient.CanonicalProductEqTprodDev
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 3 of 14: `multipliable_canonicalProduct`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 multipliable_canonicalProduct
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Product
variable {ι : Type*}
variable {a : ι → ℂ} {σ : ℝ}

theorem multipliable_canonicalProduct (p : ℕ) (ha : ∀ i, a i ≠ 0) (hσ0 : 0 < σ)
    (hσp : σ ≤ (p : ℝ) + 1) (hs : Summable (fun i => ‖a i‖ ^ (-σ))) (z : ℂ) :
    Multipliable (fun i => weierstrassFactor p (z / a i)) := by
  have := Complex.multipliable_one_add_of_summable
    (summable_norm_dev p (∅ : Set ι) ha hσ0 hσp hs z).of_norm
  simpa [one_add_dev] using this

end Product

end QOU.Mathlib.HadamardQuotient
