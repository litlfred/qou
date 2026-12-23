import HeckeTemperleyLieb.GroundRing
import QOU.MassTheory.TransferMatrix
import QOU.MassTheory.HeckeH3

/-!
# QOU.Mathlib.SymmetricIdempotent

Elementary facts about equality of cleared traces on `TMatrix` (2×2 matrices
over `ℤ[t,t⁻¹]`).

`InSymmetricIdempotent x` below is true for every `x` (take `b = x`), so it
carries no information and says nothing about the symmetric idempotent of a
Hecke algebra. The statement that the symmetric channel depends on a braid only
through its writhe is proved in `HeckeTemperleyLieb.SymmetricChannelWrithe`,
with the actual idempotent of `H_{n+1}(q)`.
-/

namespace QOU.Mathlib

open QOU.Archimedean

/-- Some `TMatrix` has the same cleared trace as `x`. This holds for every `x`
    (see `refl`); it is not a factorisation condition. -/
def InSymmetricIdempotent (x : TMatrix) : Prop :=
  ∃ b : TMatrix, tracedVolCleared x = tracedVolCleared b

/-- The predicate holds for every `x`, with witness `x` itself. -/
theorem refl (x : TMatrix) :
    InSymmetricIdempotent x :=
  ⟨x, rfl⟩

/-- Symmetry: the relation is symmetric in `x` and `b`. -/
theorem symm {x b : TMatrix}
    (h : tracedVolCleared x = tracedVolCleared b) :
    tracedVolCleared b = tracedVolCleared x :=
  h.symm

/-- Two elements whose cleared traces both equal that of `b` have equal cleared
    traces: transitivity of equality. -/
theorem cleared_trace_eq_of_witness {x y b : TMatrix}
    (hx : tracedVolCleared x = tracedVolCleared b)
    (hy : tracedVolCleared y = tracedVolCleared b) :
    tracedVolCleared x = tracedVolCleared y := by
  rw [hx, hy]

end QOU.Mathlib
