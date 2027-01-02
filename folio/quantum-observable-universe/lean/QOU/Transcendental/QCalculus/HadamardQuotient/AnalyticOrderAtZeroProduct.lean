import QOU.Transcendental.QCalculus.HadamardQuotient.HadamardQuotientSpec
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 12 of 14: `analyticOrderAt_zeroProduct`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 analyticOrderAt_zeroProduct
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Quotient
open ExponentOfConvergence (zeroDivisor)
variable {f : ℂ → ℂ}

/-- The zeros of the canonical product over the zeros of `f` are exactly the zeros of `f`,
with the same multiplicities. -/
theorem analyticOrderAt_zeroProduct (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0) (p : ℕ)
    {σ : ℝ} (hσ0 : 0 < σ) (hσp : σ ≤ (p : ℝ) + 1)
    (hs : Summable fun u : ℂ => (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ)) (u : ℂ) :
    analyticOrderAt (zeroProduct p f) u = analyticOrderAt f u := by
  have ha := zeroSeq_ne_zero hf hf0
  have hsa := summable_zeroSeq_rpow hf hs
  obtain ⟨h, hh, hhu, hPh⟩ := exists_local_factor p ha hσ0 hσp hsa u (fiber f u)
    (fun i => mem_fiber.symm)
  rw [card_fiber] at hPh
  rw [analyticOrderAt_eq_toNat hf hf0 u]
  have hPd : Differentiable ℂ (zeroProduct p f) :=
    differentiable_canonicalProduct p ha hσ0 hσp hsa
  refine (hPd.analyticAt u).analyticOrderAt_eq_natCast.mpr ⟨h, hh, hhu, ?_⟩
  filter_upwards with z
  rw [smul_eq_mul]; exact hPh z

end Quotient


/-! ## From the order hypothesis -/


section Order


open ExponentOfConvergence (summable_divisor_mul_rpow_neg)


variable {f : ℂ → ℂ} {ρ : ℝ}


end Order

end QOU.Mathlib.HadamardQuotient
