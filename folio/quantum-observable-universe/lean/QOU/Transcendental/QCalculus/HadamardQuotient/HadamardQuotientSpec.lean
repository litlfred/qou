import QOU.Transcendental.QCalculus.HadamardQuotient.HadamardQuotientLocal
import QOU.Transcendental.MathlibExt.ExponentOfConvergence
import QOU.Transcendental.QCalculus.CanonicalProductGrowth
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.NormalForm

/-!
# `HadamardQuotient`, step 11 of 14: `hadamardQuotient_spec`

Split from `QOU.Transcendental.QCalculus.HadamardQuotient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadamardQuotient_spec
-/

set_option autoImplicit false

open Filter Topology Set Function

namespace QOU.Mathlib.HadamardQuotient

open HadamardFactorization
section Quotient
open ExponentOfConvergence (zeroDivisor)
variable {f : ℂ → ℂ}

/-- **The Hadamard quotient (bookkeeping half of Hadamard's theorem).** Let `f` be entire
with `f 0 ≠ 0`, and suppose `∑_u ord_u(f)·‖u‖^{-σ} < ∞` for some `0 < σ ≤ p + 1`. Enumerate
the zeros of `f` with multiplicity (`zeroSeq f`, over the countable type `zeroIndex f`).
Then the canonical product `P(z) = ∏' i, Eₚ(z / aᵢ)` converges and is entire, and
`q = hadamardQuotient p f` is entire, zero-free, and `f = q · P` everywhere. -/
theorem hadamardQuotient_spec (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0) (p : ℕ) {σ : ℝ}
    (hσ0 : 0 < σ) (hσp : σ ≤ (p : ℝ) + 1)
    (hs : Summable fun u : ℂ => (zeroDivisor f u : ℝ) * ‖u‖ ^ (-σ)) :
    Differentiable ℂ (hadamardQuotient p f) ∧ (∀ z, hadamardQuotient p f z ≠ 0) ∧
      ∀ z, Multipliable (fun i => weierstrassFactor p (z / zeroSeq f i)) ∧
        f z = hadamardQuotient p f z * ∏' i, weierstrassFactor p (z / zeroSeq f i) := by
  refine ⟨fun z => (hadamardQuotient_local hf hf0 p hσ0 hσp hs z).1.differentiableAt,
    fun z => (hadamardQuotient_local hf hf0 p hσ0 hσp hs z).2.1, fun z => ⟨?_, ?_⟩⟩
  · exact multipliable_canonicalProduct p (zeroSeq_ne_zero hf hf0) hσ0 hσp
      (summable_zeroSeq_rpow hf hs) z
  · exact (hadamardQuotient_local hf hf0 p hσ0 hσp hs z).2.2

end Quotient

end QOU.Mathlib.HadamardQuotient
