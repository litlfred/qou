import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Order.Interval.Set.Basic

/-!
# Functions with period 1

A function with period `1` depends only on the fractional part of its argument, over an ordered ring with integer parts.

-- Ref: elementary.
-/

set_option autoImplicit false

namespace QOU.TripleLinking

variable {R : Type*} [Ring R] [LinearOrder R] [IsStrictOrderedRing R] [FloorRing R]

lemma eq_fract {A : Type*} {c : R → A} (hp : ∀ s, c (s + 1) = c s) (s : R) : c s = c (Int.fract s) := by
  have : Function.Periodic c 1 := hp
  rw [Int.fract]; simpa using (this.sub_int_mul_eq ⌊s⌋ (x := s)).symm

lemma fract_mem (s : R) : Int.fract s ∈ Set.Icc (0 : R) 1 := ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩

end QOU.TripleLinking
