import QOU.Confinement.SemidefiniteKKT
import Mathlib.Algebra.Star.Pi
import Mathlib.Algebra.Algebra.Pi

/-!
# A finite product of star algebras with positive faithful traces has one

The confinement semidefinite program has its variables in a finite sum of blocks, one for each
Wedderburn component. If every block `E l` carries a positive faithful trace `τ l`
(`IsPositiveTrace`), then so does the product `Π l, E l` with the sum `x ↦ ∑ l, τ l (x l)`:
additivity, homogeneity and the trace property hold block by block, `τ (star x * x)` is a sum of
non-negative terms, and a sum of non-negative terms vanishes only when each term does.

Nothing about the blocks is used beyond their traces, so this holds over any ordered commutative
ring and for any star algebras.

-- Ref: [leitner2026] bean qou-t3cf
-/

namespace QOU.Confinement

variable {R Λ : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Fintype Λ]
  {E : Λ → Type*} [∀ l, Ring (E l)] [∀ l, StarRing (E l)] [∀ l, Algebra R (E l)]

/-- The sum of the block traces. -/
def piTrace (τ : ∀ l, E l → R) (x : ∀ l, E l) : R := ∑ l, τ l (x l)

/-- **A product of positive faithful traces is a positive faithful trace.** -/
theorem isPositiveTrace_piTrace {τ : ∀ l, E l → R} (H : ∀ l, IsPositiveTrace R (τ l)) :
    IsPositiveTrace R (piTrace τ) where
  add x y := by simp [piTrace, (H _).add, Finset.sum_add_distrib]
  smul r x := by simp [piTrace, (H _).smul, Finset.mul_sum]
  comm x y := Finset.sum_congr rfl fun l _ => (H l).comm (x l) (y l)
  nonneg x := Finset.sum_nonneg fun l _ => (H l).nonneg (x l)
  faithful x hx := by
    funext l
    refine (H l).faithful (x l) ?_
    exact (Finset.sum_eq_zero_iff_of_nonneg fun l _ => (H l).nonneg (x l)).1 hx l
      (Finset.mem_univ _)

end QOU.Confinement
