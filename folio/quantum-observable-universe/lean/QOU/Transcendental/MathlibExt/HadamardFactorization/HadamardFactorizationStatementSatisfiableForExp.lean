import QOU.Transcendental.MathlibExt.HadamardFactorization.NoNatIndexedZeroEnumerationForExp
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `HadamardFactorization`, step 9 of 11: `hadamard_factorization_statement_satisfiable_for_exp`

Split from `QOU.Transcendental.MathlibExt.HadamardFactorization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadamard_factorization_statement_satisfiable_for_exp
-/

namespace HadamardFactorization

open scoped BigOperators

/-- The repair is satisfiable exactly where the old statement failed. -/
theorem hadamard_factorization_statement_satisfiable_for_exp :
    ∃ (p : ℕ) (g : Polynomial ℂ) (ι : Type) (_ : Countable ι) (a : ι → ℂ),
      (p : ℝ) ≤ 1 ∧ (g.natDegree : ℝ) ≤ 1 ∧
      (∀ i, a i ≠ 0) ∧ (∀ i, Complex.exp (a i) = 0) ∧
      (∀ z, Multipliable (fun i => weierstrassFactor p (z / a i)) ∧
            Complex.exp z
              = Complex.exp (g.eval z) * ∏' i, weierstrassFactor p (z / a i)) := by
  refine ⟨0, Polynomial.X, Empty, inferInstance, Empty.elim, by norm_num, ?_,
    fun i => i.elim, fun i => i.elim, fun z => ⟨?_, ?_⟩⟩
  · simp [Polynomial.natDegree_X]
  · exact multipliable_empty
  · simp

end HadamardFactorization
