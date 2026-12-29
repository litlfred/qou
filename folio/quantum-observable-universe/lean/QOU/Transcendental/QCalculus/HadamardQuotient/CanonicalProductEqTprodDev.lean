import QOU.Transcendental.QCalculus.HadamardQuotient
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 2 of 14: `canonicalProduct_eq_tprod_dev`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 canonicalProduct_eq_tprod_dev
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Product
variable {ι : Type*}
variable {a : ι → ℂ} {σ : ℝ}

theorem canonicalProduct_eq_tprod_dev (p : ℕ) (a : ι → ℂ) (z : ℂ) :
    canonicalProduct p a z = ∏' i, (1 + dev p a (∅ : Set ι) i z) := by
  unfold canonicalProduct
  congr 1; funext i; rw [one_add_dev]; simp

end Product

end QOU.Mathlib.HadamardQuotient
