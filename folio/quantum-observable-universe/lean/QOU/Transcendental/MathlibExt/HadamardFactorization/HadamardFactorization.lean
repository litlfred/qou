import QOU.Transcendental.MathlibExt.HadamardFactorization.HadamardFactorizationNeedsNonnegOrder
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `HadamardFactorization`, step 11 of 11: `hadamard_factorization`

Split from `QOU.Transcendental.MathlibExt.HadamardFactorization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadamard_factorization
-/

namespace HadamardFactorization

open scoped BigOperators

theorem hadamard_factorization [HasHadamardFactorization] {f : ℂ → ℂ} {ρ : ℝ}
    (hf : IsEntireOfOrderLE f ρ) (hf0 : f 0 ≠ 0) (hρ : 0 ≤ ρ) :
    ∃ (p : ℕ) (g : Polynomial ℂ) (ι : Type) (_ : Countable ι) (a : ι → ℂ),
      (p : ℝ) ≤ ρ ∧
      (g.natDegree : ℝ) ≤ ρ ∧
      (∀ i, a i ≠ 0) ∧
      (∀ i, f (a i) = 0) ∧
      (∀ z, Multipliable (fun i => weierstrassFactor p (z / a i)) ∧
            f z = Complex.exp (g.eval z) * ∏' i, weierstrassFactor p (z / a i)) :=
  HasHadamardFactorization.factorization hf hf0 hρ

end HadamardFactorization
