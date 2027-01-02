import QOU.Transcendental.QCalculus.HadamardQuotient.MultipliableCanonicalProduct
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 4 of 14: `differentiable_canonicalProduct`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 differentiable_canonicalProduct
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Product
variable {ι : Type*}
variable {a : ι → ℂ} {σ : ℝ}

theorem differentiable_canonicalProduct (p : ℕ) (ha : ∀ i, a i ≠ 0) (hσ0 : 0 < σ)
    (hσp : σ ≤ (p : ℝ) + 1) (hs : Summable (fun i => ‖a i‖ ^ (-σ))) :
    Differentiable ℂ (canonicalProduct p a) := by
  have h := differentiable_tprod_dev p (∅ : Set ι) ha hσ0 hσp hs
  have he : canonicalProduct p a = fun z => ∏' i, (1 + dev p a (∅ : Set ι) i z) :=
    funext (canonicalProduct_eq_tprod_dev p a)
  rwa [he]

end Product


/-! ## Enumerating the zeros of an entire function with multiplicity -/


section Enumeration


open ExponentOfConvergence (zeroDivisor zeroDivisor_nonneg divisor_ball_eq)


variable {f : ℂ → ℂ}


end Enumeration

end QOU.Mathlib.HadamardQuotient
