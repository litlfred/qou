import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic


/-!
# 45 = dim Λ²(C^10) — Borromean strand-pair representation

The natural representation V_nat = C^10 of S_10 has exterior square
Λ²V_nat of dimension (10 choose 2) = 45.

Decomposition (cited, Fulton–Harris Prop. 3.12 and Ex. 4.6; not formalised here):
Λ²V_nat ≅ V_(9,1) ⊕ V_(8,1,1) (dim 9 + 36 = 45).

This file checks only the arithmetic of these dimensions.

-- Ref: [leitner2026] prop:exterior-square-borromean
-/

namespace QOU.WedderburnMass

/-- Dimension of the exterior square of an n-dimensional vector space. -/
def exterior_square_dim (n : ℕ) : ℕ := n.choose 2

/-- **Theorem.** dim Λ²(C^10) = 45. -/
theorem exterior_square_C10 : exterior_square_dim 10 = 45 := by
  unfold exterior_square_dim
  rfl

/-- **Dimension count only.** `9 + 36 = (10 choose 2)`: the dimensions of
    `V_(9,1)` and `V_(8,1,1)` add up to `dim Λ²(C^10)`. The decomposition
    `Λ²(C^10) ≅ V_(9,1) ⊕ V_(8,1,1)` itself is cited (Fulton–Harris,
    Prop. 3.12 and Ex. 4.6), not formalised here. -/
theorem exterior_square_decomposition :
    -- 9 (V_(9,1)) + 36 (V_(8,1,1)) = 45 (Λ²(C^10))
    9 + 36 = exterior_square_dim 10 := by
  unfold exterior_square_dim
  rfl

/-- Arithmetic check: the strand-pair count `(10 choose 2)` is `45`. -/
theorem borromean_strand_pair_count :
    Nat.choose 10 2 = 45 := by
  rfl

/-- The exterior square decomposition as a sum of irreducible
    dimensions (V_(9,1) and V_(8,1,1)). -/
def lambda_2_C10_irreducibles : List ℕ := [9, 36]

theorem lambda_2_C10_sum : lambda_2_C10_irreducibles.sum = 45 := by
  unfold lambda_2_C10_irreducibles
  rfl

end QOU.WedderburnMass
