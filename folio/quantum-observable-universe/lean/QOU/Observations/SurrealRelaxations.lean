import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic

/-!
# Infinitesimal relaxations of a strict axiom collapse to the strict axiom

* **Frobenius axiom.** Let `O` be a local ring with maximal ideal `m`, such as the finite
  surreals with their infinitesimals. If a square matrix over `O` is `1 + E` with all entries of
  `E` in `m`, it is invertible (`isUnit_one_add_of_mem_maximalIdeal`). So a pairing that is
  perfect up to an infinitesimal is perfect.
* **Observability.** If a size function on a module scales by `|c|` and takes only values below
  `1`, then no vector has an invertible size (`not_isUnit_size_of_bounded`). Over an ordered field
  every nonzero size is invertible, so a nonzero vector of infinitesimal size has a multiple of
  size `1`.
-/

namespace QOU.Observations.SurrealRelaxations

open IsLocalRing

/-- A matrix that is the identity up to infinitesimal entries is invertible. -/
theorem isUnit_one_add_of_mem_maximalIdeal {O : Type*} [CommRing O] [IsLocalRing O]
    {n : Type*} [Fintype n] [DecidableEq n] {E : Matrix n n O}
    (hE : ∀ i j, E i j ∈ maximalIdeal O) : IsUnit (1 + E) := by
  rw [Matrix.isUnit_iff_isUnit_det]
  have hmap : (Ideal.Quotient.mk (maximalIdeal O)).mapMatrix (1 + E) = 1 := by
    rw [map_add, map_one]
    have : (Ideal.Quotient.mk (maximalIdeal O)).mapMatrix E = 0 := by
      ext i j
      simpa using Ideal.Quotient.eq_zero_iff_mem.2 (hE i j)
    rw [this, add_zero]
  have hdet : Ideal.Quotient.mk (maximalIdeal O) (1 + E).det = 1 := by
    rw [RingHom.map_det, hmap, Matrix.det_one]
  by_contra h
  have h0 := Ideal.Quotient.eq_zero_iff_mem.2 ((mem_maximalIdeal _).2 h)
  rw [h0] at hdet
  have h1 : (1 : O) ∈ maximalIdeal O :=
    Ideal.Quotient.eq_zero_iff_mem.1 (by rw [map_one]; exact hdet.symm)
  exact (mem_maximalIdeal _).1 h1 isUnit_one

/-- If `size (c • x) = |c| * size x` and every size is below `1`, no size is a unit. -/
theorem not_isUnit_size_of_bounded {K V : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [AddCommGroup V] [Module K V] (size : V → K)
    (hs : ∀ (c : K) (x : V), size (c • x) = |c| * size x) (h0 : ∀ x, 0 ≤ size x)
    (hb : ∀ x, size x < 1) (x : V) : ¬ IsUnit (size x) := by
  rintro ⟨u, hu⟩
  have h := hb ((↑u⁻¹ : K) • x)
  have h1 : (↑u⁻¹ : K) * size x = 1 := by rw [← hu]; exact u.inv_mul
  rw [hs, ← abs_of_nonneg (h0 x), ← abs_mul, h1, abs_one] at h
  exact lt_irrefl _ h

end QOU.Observations.SurrealRelaxations
