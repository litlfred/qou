import QOU.BringsSurface.RieraRodriguezHomologyAction
import QOU.BringsSurface.ChevalleyWeilS5
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Logic.Equiv.Fin.Rotate

/-!
# The Riera–Rodríguez action on `H₁(Bring, ℤ)` has character `2ψ`

`QOU.BringsSurface.RieraRodriguez` transcribes the matrices `A`, `B` by which the
automorphisms of order 5 and 2 act on `H₁(Bring, ℤ)` (Riera–Rodríguez 1992, p. 182), and
checks the relations of the presentation `⟨a, b | a⁵, b², (ab)⁴, (ba⁻²ba²)²⟩` of `S₅`.
`QOU.BringsSurface.BringH1Standard` proves, for the regular map `{5,4}`, that
`tr(g | H¹) = 2ψ(g)` with `ψ` the character of `W ⊗ sgn`.

This file links the two. The permutations `α = (0 1 2 3 4)` and `β = (3 4)` satisfy the same
four relations (`alpha_pow_five`, `beta_sq`, `alphaBeta_pow_four`, `alphaBeta_presentation_rel`),
so `a ↦ α, b ↦ β` identifies the paper's group with `S₅`. On one word for each of the seven
conjugacy classes of `S₅`, the trace of the paper's 8×8 matrix is `2ψ` of the corresponding
permutation (`trace_eq_two_psi`). The paper's integral representation therefore has the same
character as `H¹` of the map, which is `2(W ⊗ sgn)`; this agrees with the paper's own
statement that it is twice the irreducible `χ₆`.

Each statement is a finite computation checked by `decide`.

The matrices `A`, `B` and their entries stay in the transcription module
`QOU.BringsSurface.RieraRodriguezHomologyAction`; this file only reads them, so it names no
`Matrix` type of its own (`matrix-to-end`: entry literals in a thin concrete file).

-- Ref: [riera-rodriguez-1992] Pacific J. Math. 154 (1992) 179–200, pp. 181–182
-/

namespace QOU.BringsSurface.RieraRodriguez

open Equiv QOU.BringsSurface.ChevalleyWeilS5

/-- The 5-cycle `i ↦ i + 1`. -/
def α : Perm (Fin 5) := finRotate 5

/-- The transposition `(3 4)`. -/
def β : Perm (Fin 5) := swap 3 4

theorem alpha_pow_five : α ^ 5 = 1 := by decide +kernel

theorem beta_sq : β ^ 2 = 1 := by decide +kernel

theorem alphaBeta_pow_four : (α * β) ^ 4 = 1 := by decide +kernel

theorem alphaBeta_presentation_rel : (β * α ^ 3 * β * α ^ 2) ^ 2 = 1 := by decide +kernel

/-- Trace of the paper's matrix equals `2ψ` on one word per conjugacy class of `S₅`:
identity (the empty word `A⁰`), `B` (transposition), `ABAB` (double transposition), `A³BAB` (3-cycle),
`A²B` (type (3,2)), `AB` (4-cycle), `A` (5-cycle). -/
theorem trace_eq_two_psi :
    (A ^ 0).trace = 2 * psi 1 ∧
    B.trace = 2 * psi β ∧
    (A * B * A * B).trace = 2 * psi (α * β * α * β) ∧
    (A ^ 3 * B * A * B).trace = 2 * psi (α ^ 3 * β * α * β) ∧
    (A ^ 2 * B).trace = 2 * psi (α ^ 2 * β) ∧
    (A * B).trace = 2 * psi (α * β) ∧
    A.trace = 2 * psi α := by
  decide +kernel

end QOU.BringsSurface.RieraRodriguez
