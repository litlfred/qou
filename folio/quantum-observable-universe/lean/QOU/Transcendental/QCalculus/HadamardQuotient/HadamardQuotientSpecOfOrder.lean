import QOU.Transcendental.QCalculus.HadamardQuotient.AnalyticOrderAtZeroProduct
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 13 of 14: `hadamardQuotient_spec_of_order`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadamardQuotient_spec_of_order
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Order
open ExponentOfConvergence (summable_divisor_mul_rpow_neg)
variable {f : ℂ → ℂ} {ρ : ℝ}

/-- **Bookkeeping half of Hadamard, from the order hypothesis.** For `f` entire of order
`≤ ρ` (`IsEntireOfOrderLE`), `0 ≤ ρ`, `f 0 ≠ 0`, with genus `p = ⌊ρ⌋₊ ≤ ρ`: the canonical
product over the zeros of `f` (with multiplicity) converges, and `f = q · P` with `q`
entire and zero-free. -/
theorem hadamardQuotient_spec_of_order (hf : IsEntireOfOrderLE f ρ) (hf0 : f 0 ≠ 0)
    (hρ : 0 ≤ ρ) :
    Countable (zeroIndex f) ∧ (∀ i, zeroSeq f i ≠ 0) ∧ (∀ i, f (zeroSeq f i) = 0) ∧
      Differentiable ℂ (hadamardQuotient ⌊ρ⌋₊ f) ∧ (∀ z, hadamardQuotient ⌊ρ⌋₊ f z ≠ 0) ∧
      ∀ z, Multipliable (fun i => weierstrassFactor ⌊ρ⌋₊ (z / zeroSeq f i)) ∧
        f z = hadamardQuotient ⌊ρ⌋₊ f z * ∏' i, weierstrassFactor ⌊ρ⌋₊ (z / zeroSeq f i) := by
  obtain ⟨σ, hρσ, hσ0, hσp⟩ := exists_sigma hρ
  have hs := summable_divisor_mul_rpow_neg hf hf0 hρ hρσ
  obtain ⟨h1, h2, h3⟩ := hadamardQuotient_spec hf.1 hf0 ⌊ρ⌋₊ hσ0 hσp hs
  exact ⟨countable_zeroIndex hf.1, zeroSeq_ne_zero hf.1 hf0, apply_zeroSeq hf.1 hf0, h1, h2, h3⟩

end Order

end QOU.Mathlib.HadamardQuotient
