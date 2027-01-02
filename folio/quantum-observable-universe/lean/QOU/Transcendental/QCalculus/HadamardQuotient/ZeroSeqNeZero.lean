import QOU.Transcendental.QCalculus.HadamardQuotient.AnalyticOrderAtEqToNat
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 8 of 14: `zeroSeq_ne_zero`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zeroSeq_ne_zero
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Enumeration
open ExponentOfConvergence (zeroDivisor zeroDivisor_nonneg divisor_ball_eq)
variable {f : ℂ → ℂ}

theorem zeroSeq_ne_zero (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0) (i : zeroIndex f) :
    zeroSeq f i ≠ 0 := by
  obtain ⟨⟨v, k⟩, hk⟩ := i
  simp only [zeroSeq]
  rintro rfl
  have h := analyticOrderAt_eq_toNat hf hf0 0
  rw [analyticOrderAt_eq_zero.mpr (Or.inr hf0)] at h
  have : (zeroDivisor f 0).toNat = 0 := by exact_mod_cast h.symm
  simp only at hk
  omega

end Enumeration

end QOU.Mathlib.HadamardQuotient
