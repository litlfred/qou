import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition

/-!
# The `q`-dimension layer

LaTeX label: `def:q-dimension-layer`

The free module `R^{Par(n)}` with one coordinate for each partition `λ ⊢ n`. It is the codomain of
the `δ_q`-decoration (`def:delta-q-decoration`, `QOU.BraidKnot.delta_q`), whose coordinate at `λ` is
the character `χ_λ`.
-/

namespace QOU.BraidKnot

/-- The `q`-dimension layer `R^{Par(n)}`. -/
abbrev qDimensionLayer (R : Type*) (n : ℕ) : Type _ := Nat.Partition n → R

/-- Its rank is the number of partitions of `n`. -/
theorem finrank_qDimensionLayer (R : Type*) [CommRing R] [Nontrivial R] (n : ℕ) :
    Module.finrank R (qDimensionLayer R n) = Fintype.card (Nat.Partition n) :=
  Module.finrank_fintype_fun_eq_card R

end QOU.BraidKnot
