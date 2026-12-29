import QOU.Transcendental.QCalculus.HadamardQuotient.HadamardQuotientSpecOfOrder
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 14 of 14: `hadamard_of_quotient_order`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadamard_of_quotient_order
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Order
open ExponentOfConvergence (summable_divisor_mul_rpow_neg)
variable {f : ℂ → ℂ} {ρ : ℝ}

/-- **Hadamard's theorem, conditional on the order of the quotient.** If, in addition, the
Hadamard quotient `q = f / P` satisfies `IsEntireOfOrderLE q ρ` (the minimum-modulus step,
NOT proved here), then the conclusion of `HasHadamardFactorization` holds for `f`.

The extra hypothesis is necessary as well as sufficient for the `g` part: if
`f = exp(g)·P` with `deg g ≤ ρ` then `q = exp ∘ g` does satisfy it. -/
theorem hadamard_of_quotient_order (hf : IsEntireOfOrderLE f ρ) (hf0 : f 0 ≠ 0)
    (hρ : 0 ≤ ρ) (hq : IsEntireOfOrderLE (hadamardQuotient ⌊ρ⌋₊ f) ρ) :
    ∃ (p : ℕ) (g : Polynomial ℂ) (ι : Type) (_ : Countable ι) (a : ι → ℂ),
      (p : ℝ) ≤ ρ ∧
      (g.natDegree : ℝ) ≤ ρ ∧
      (∀ i, a i ≠ 0) ∧
      (∀ i, f (a i) = 0) ∧
      (∀ z, Multipliable (fun i => weierstrassFactor p (z / a i)) ∧
            f z = Complex.exp (g.eval z) * ∏' i, weierstrassFactor p (z / a i)) := by
  obtain ⟨hc, ha, hz, -, hq0, hfac⟩ := hadamardQuotient_spec_of_order hf hf0 hρ
  obtain ⟨g, hg, hqg⟩ :=
    HadamardZeroFree.exists_polynomial_of_zeroFree hq hρ hq0
  refine ⟨⌊ρ⌋₊, g, zeroIndex f, hc, zeroSeq f, Nat.floor_le hρ, hg, ha, hz, fun z => ?_⟩
  refine ⟨(hfac z).1, ?_⟩
  rw [(hfac z).2, hqg z]

end Order



end QOU.Mathlib.HadamardQuotient
