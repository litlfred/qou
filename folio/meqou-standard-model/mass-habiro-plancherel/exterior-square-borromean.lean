import QOU.MassTheory.ExteriorSquarePermIrreducible
import HeckeTemperleyLieb.ExteriorSquareSpechtHooks
import Mathlib.Data.Nat.Choose.Basic

/-!
# Λ²(ℂ¹⁰) ≅ V_std ⊕ Λ²V_std under S₁₀ — Borromean strand-pair representation

Proved in `QOU.MassTheory.ExteriorSquarePerm` (Λ² as alternating 2-tensors, spanned by wedges):
* every element of `Λ²(ℂ¹⁰)` is uniquely `grad h + g` with `h ∈ V_std`, `g ∈ Λ²(V_std)`;
  `grad` is S₁₀-equivariant and both pieces are S₁₀-stable, so
  `Λ²(ℂ¹⁰) ≅ V_std ⊕ Λ²(V_std)`;
* `V_std` and `Λ²(V_std)` are irreducible and nonzero;
* explicit coordinates `Λ²(ℂ¹⁰) ≅ ℂ^45`, `V_std ≅ ℂ^9`, `Λ²(V_std) ≅ ℂ^36`.

Proved in `HeckeTemperleyLieb.ExteriorSquareSpechtHooks`: the partition labels, i.e. that these
two irreducibles are the Specht modules `S^(9,1)` and `S^(8,1,1)`; the whole block is bundled in
`QOU.MassTheory.ExteriorSquareSpecht.exterior_square_borromean_S10`.

-- Ref: [leitner2026] prop:exterior-square-borromean
-/

namespace QOU.WedderburnMass

/-- Dimension of the exterior square of an n-dimensional vector space. -/
def exterior_square_dim (n : ℕ) : ℕ := n.choose 2

/-- **Theorem.** `(10 choose 2) = 45`. -/
theorem exterior_square_C10 : exterior_square_dim 10 = 45 := by
  unfold exterior_square_dim
  rfl

/-- The decomposition statement of the block; see
`QOU.MassTheory.ExteriorSquarePerm.exterior_square_nat_decomposition_S10`. -/
alias exterior_square_decomposition :=
  QOU.MassTheory.ExteriorSquarePerm.exterior_square_nat_decomposition_S10

/-- The block with its partition labels; see
`QOU.MassTheory.ExteriorSquareSpecht.exterior_square_borromean_S10`. -/
alias exterior_square_borromean :=
  QOU.MassTheory.ExteriorSquareSpecht.exterior_square_borromean_S10

/-- Arithmetic check: the strand-pair count `(10 choose 2)` is `45`. -/
theorem borromean_strand_pair_count :
    Nat.choose 10 2 = 45 := by
  rfl

/-- The dimensions of the two irreducible summands. -/
def lambda_2_C10_irreducibles : List ℕ := [9, 36]

theorem lambda_2_C10_sum : lambda_2_C10_irreducibles.sum = 45 := by
  unfold lambda_2_C10_irreducibles
  rfl

end QOU.WedderburnMass
