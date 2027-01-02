import QOU.Transcendental.QCalculus.HadamardQuotient.ZeroSeqNeZero
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 9 of 14: `apply_zeroSeq`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 apply_zeroSeq
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Enumeration
open ExponentOfConvergence (zeroDivisor zeroDivisor_nonneg divisor_ball_eq)
variable {f : ℂ → ℂ}

theorem apply_zeroSeq (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0) (i : zeroIndex f) :
    f (zeroSeq f i) = 0 := by
  obtain ⟨⟨v, k⟩, hk⟩ := i
  simp only [zeroSeq]
  refine apply_eq_zero_of_analyticOrderAt_ne_zero ?_
  rw [analyticOrderAt_eq_toNat hf hf0 v]
  simp only at hk
  exact_mod_cast (show (zeroDivisor f v).toNat ≠ 0 by omega)

end Enumeration


/-! ## The quotient `f / P` is entire and zero-free -/


section Quotient


open ExponentOfConvergence (zeroDivisor)


variable {f : ℂ → ℂ}


/-- The canonical product of genus `p` over the zeros of `f`, with multiplicity. -/
noncomputable def zeroProduct (p : ℕ) (f : ℂ → ℂ) : ℂ → ℂ :=
  canonicalProduct p (zeroSeq f)

/-- The **Hadamard quotient** `f / P`, with its removable singularities filled in
(the meromorphic normal form of `z ↦ f z / P z` on `ℂ`). -/
noncomputable def hadamardQuotient (p : ℕ) (f : ℂ → ℂ) : ℂ → ℂ :=
  toMeromorphicNFOn (fun z => f z / zeroProduct p f z) univ

end Quotient

end QOU.Mathlib.HadamardQuotient
