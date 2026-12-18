import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module

/-!
# Abstract elementary units of a ring (candidate, scope (a), nothing wired)

`RingUnits ι A` is a family `e (i, j)` of elements of a ring `A`, indexed by `ι × ι`, with the
product rule `e_{ij} e_{kl} = δ_{jk} e_{il}` and `Σ_i e_{ii} = 1`.  It is the basis-free
replacement for explicit coordinate arrays in the `U_q(sl₃)` fundamental-module files: an
operator on the fundamental module is a ring element built from the units, a relation is a ring
identity, and any coordinate realisation (a full array algebra over a ring) is one instance.
The structure carries no field, no order and no module structure.  No measured value enters.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay

/-- Elementary units `e (i, j)` with `e_{ij} e_{kl} = δ_{jk} e_{il}` and `Σ e_{ii} = 1`. -/
structure RingUnits (ι : Type) [Fintype ι] [DecidableEq ι] (A : Type*) [Ring A] where
  e : ι × ι → A
  mul : ∀ i j k l, e (i, j) * e (k, l) = if j = k then e (i, l) else 0
  sum_diag : ∑ i, e (i, i) = 1

namespace RingUnits

variable {ι : Type} [Fintype ι] [DecidableEq ι] {A : Type*} [Ring A]

/-- Units of a 3-element index set sum to `1`, spelled out. -/
theorem one_three (U : RingUnits (Fin 3) A) : U.e (0, 0) + U.e (1, 1) + U.e (2, 2) = 1 := by
  have := U.sum_diag
  simpa [Fin.sum_univ_three] using this

end RingUnits

/-- Closer for identities between ring elements built from `RingUnits`: expand products,
evaluate the Kronecker deltas with the product rule, compare coefficients, and close each scalar
identity with `grind` (hypotheses such as `q * qi = 1` are taken from the context). -/
macro "unit_tac" : tactic =>
  `(tactic| (
    simp [add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
      smul_add, smul_sub, smul_smul, QOU.EightfoldWay.RingUnits.mul]
    try (match_scalars <;> grind)))

end QOU.EightfoldWay
