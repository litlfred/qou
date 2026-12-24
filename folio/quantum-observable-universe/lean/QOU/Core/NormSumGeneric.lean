import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Unit-norm sums (generic)

A finite sum of unit-norm terms in any seminormed abelian group has norm at most the number of
terms. This is the algebraic content of the trivial Kloosterman bound; the only archimedean
input is that the additive character `e(x) = exp(2π i x)` has norm `1`.
-/

set_option autoImplicit false

namespace QOU.Core.NormSumGeneric

theorem norm_sum_le_card_of_norm_eq_one {ι E : Type*} [SeminormedAddCommGroup E]
    (s : Finset ι) (f : ι → E) (h : ∀ i, ‖f i‖ = 1) : ‖∑ i ∈ s, f i‖ ≤ s.card := by
  refine (norm_sum_le _ _).trans ?_
  simp [h]

end QOU.Core.NormSumGeneric
