/-
# The torus-knot evaluation matrix at genus 4 has rank at most 4

`prop:cohomological-embedding` (iii) claims that the evaluations of the six torus knots
`T(2,3), T(2,5), T(2,7), T(2,9), T(3,4), T(3,5)` span the five irreducibles of
`H₂(q) ⊕ H₃(q)`, and `cohomological_embedding` (`brings-surface/cohomological-embedding.lean`)
"proves" rank 5 by setting a field `spanning_rank := 5` with `rfl`; no matrix is formed. That
file is NOT edited here.

`rem:torus-evaluation-block-rank` gives the correct argument: `T(r,s)` is the closure of an
`r`-strand braid, so its evaluation is supported in the `H_r(q)` columns only. With four
`r = 2` rows and two `r = 3` rows the matrix is block-diagonal, `4 × 2` and `2 × 3`, so its rank
is at most `2 + 2 = 4 < 5`.

This module proves that bound for **every** matrix with that support pattern, over any commutative ring:
the values of the characters (hence `q`) play no role. The support hypothesis — a knot closed on
`r` strands has zero coefficient on the irreducibles of the other algebra — is the modelling input
and is stated as a hypothesis.

Row index: `Fin 4 ⊕ Fin 2` (the `r = 2` knots, then the `r = 3` knots).
Column index: `Fin 2 ⊕ Fin 3` (the irreducibles of `H₂(q)`, then those of `H₃(q)`).

Generic `[CommRing R]`; no `ℝ`. Reference: `rem:torus-evaluation-block-rank`,
`prf:genus-from-hecke-completeness` ([leitner2026]).
-/
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Rank

set_option autoImplicit false

namespace QOU.BringsSurface.TorusEvaluationBlockRank

open Matrix

variable {R : Type*} [CommRing R]

/-- A block-diagonal matrix with a `4 × 2` and a `2 × 3` block has rank at most `2 + 2`: it
factors through `R^{2+2}` as `fromBlocks A 0 0 1 * fromBlocks 1 0 0 B`. -/
theorem rank_fromBlocks_le (A : Matrix (Fin 4) (Fin 2) R) (B : Matrix (Fin 2) (Fin 3) R) :
    (fromBlocks A 0 0 B).rank ≤ 4 := by
  cases subsingleton_or_nontrivial R
  · simp [Matrix.rank, Module.finrank_subsingleton]
  have hfac : fromBlocks A 0 0 B
      = fromBlocks A (0 : Matrix (Fin 4) (Fin 2) R) (0 : Matrix (Fin 2) (Fin 2) R) 1
        * fromBlocks (1 : Matrix (Fin 2) (Fin 2) R) (0 : Matrix (Fin 2) (Fin 3) R)
            (0 : Matrix (Fin 2) (Fin 2) R) B := by
    rw [fromBlocks_multiply]; simp
  rw [hfac]
  refine (rank_mul_le_right _ _).trans ?_
  simpa using rank_le_card_height
    (fromBlocks (1 : Matrix (Fin 2) (Fin 2) R) (0 : Matrix (Fin 2) (Fin 3) R)
      (0 : Matrix (Fin 2) (Fin 2) R) B)

/-- **Block-support rank bound.** Any `6 × 5` evaluation matrix whose four `r = 2` rows vanish on
the three `H₃(q)` columns and whose two `r = 3` rows vanish on the two `H₂(q)` columns has rank at
most `4`. -/
theorem rank_le_four_of_support (M : Matrix (Fin 4 ⊕ Fin 2) (Fin 2 ⊕ Fin 3) R)
    (h23 : ∀ i j, M (Sum.inl i) (Sum.inr j) = 0)
    (h32 : ∀ i j, M (Sum.inr i) (Sum.inl j) = 0) :
    M.rank ≤ 4 := by
  have hM : M = fromBlocks M.toBlocks₁₁ 0 0 M.toBlocks₂₂ := by
    conv_lhs => rw [← fromBlocks_toBlocks M]
    congr 1
    · ext i j; exact h23 i j
    · ext i j; exact h32 i j
  rw [hM]
  exact rank_fromBlocks_le _ _

/-- **So the six evaluations cannot span the five irreducibles**: rank `≠ 5`, at every `q`. -/
theorem rank_ne_five_of_support (M : Matrix (Fin 4 ⊕ Fin 2) (Fin 2 ⊕ Fin 3) R)
    (h23 : ∀ i j, M (Sum.inl i) (Sum.inr j) = 0)
    (h32 : ∀ i j, M (Sum.inr i) (Sum.inl j) = 0) :
    M.rank ≠ 5 := by
  have := rank_le_four_of_support M h23 h32
  omega

end QOU.BringsSurface.TorusEvaluationBlockRank
