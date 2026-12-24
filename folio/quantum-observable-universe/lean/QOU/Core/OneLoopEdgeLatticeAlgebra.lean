import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin

/-!
# The shape triple of the Dimofte–Garoufalidis 1-loop invariant (algebra)

Moved out of `QOU.Transcendental.StandardModel.OneLoopEdgeLattice` by the per-theorem
strangler (names and namespace unchanged).  The shape triple `(ζ, ζ', ζ'')` and its
identities hold over any field of characteristic zero; the complex statements are the
instances `K = ℂ`.  No cusp number appears anywhere.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.OneLoopEdgeLattice

section Algebra

variable {K : Type*} [CommRing K]

/-- `ζ = 1/z`, as `Ring.inverse` (the inverse when `z` is a unit). -/
noncomputable def zeta (z : K) : K := Ring.inverse z

/-- `ζ' = 1/(1-z)`. -/
noncomputable def zetaP (z : K) : K := Ring.inverse (1 - z)

/-- `ζ'' = 1/(z(z-1))`. -/
noncomputable def zetaPP (z : K) : K := Ring.inverse (z * (z - 1))

/-- The identity that makes the edge rows degenerate: `ζ + ζ' + ζ'' = 0`. The hypotheses say
`z` and `1 - z` are units (over a field: `z ≠ 0, 1`). -/
theorem zeta_sum_eq_zero {z : K} (hz0 : IsUnit z) (hz1 : IsUnit (1 - z)) :
    zeta z + zetaP z + zetaPP z = 0 := by
  have hz1' : IsUnit (z - 1) := by
    have : z - 1 = -(1 - z) := by ring
    rw [this]; exact hz1.neg
  have hu : IsUnit (z * (z - 1)) := hz0.mul hz1'
  have hA : Ring.inverse z * z = 1 := Ring.inverse_mul_cancel _ hz0
  have hB : Ring.inverse (1 - z) * (1 - z) = 1 := Ring.inverse_mul_cancel _ hz1
  have hC : Ring.inverse (z * (z - 1)) * (z * (z - 1)) = 1 := Ring.inverse_mul_cancel _ hu
  unfold zeta zetaP zetaPP
  have key : (Ring.inverse z + Ring.inverse (1 - z) + Ring.inverse (z * (z - 1)))
      * (z * (z - 1)) = 0 := by
    linear_combination (z - 1) * hA - z * hB + hC
  exact (hu.mul_left_eq_zero).mp key

theorem zetaPP_eq {z : K} (hz0 : IsUnit z) (hz1 : IsUnit (1 - z)) :
    zetaPP z = -zeta z - zetaP z := by
  have := zeta_sum_eq_zero hz0 hz1
  linear_combination this

theorem nz_pair_reduction {z : K} (hz0 : IsUnit z) (hz1 : IsUnit (1 - z)) (g g' g'' : ℤ) :
    (g : K) * zeta z + (g' : K) * zetaP z + (g'' : K) * zetaPP z
      = ((g - g'' : ℤ) : K) * zeta z + ((g' - g'' : ℤ) : K) * zetaP z := by
  rw [zetaPP_eq hz0 hz1]
  push_cast
  ring

theorem edge_rows_sum_zero {m n : ℕ} (G G' G'' : Fin m → Fin n → ℤ) (z : Fin n → K)
    (hz0 : ∀ j, IsUnit (z j)) (hz1 : ∀ j, IsUnit (1 - z j))
    (hG : ∀ j, ∑ I, G I j = 2) (hG' : ∀ j, ∑ I, G' I j = 2)
    (hG'' : ∀ j, ∑ I, G'' I j = 2) (j : Fin n) :
    ∑ I, ((G I j : K) * zeta (z j) + (G' I j : K) * zetaP (z j)
          + (G'' I j : K) * zetaPP (z j)) = 0 := by
  simp only [Finset.sum_add_distrib, ← Finset.sum_mul]
  have c1 : ∑ I, ((G I j : ℤ) : K) = (2 : K) := by
    rw [← Int.cast_sum, hG j]; norm_num
  have c2 : ∑ I, ((G' I j : ℤ) : K) = (2 : K) := by
    rw [← Int.cast_sum, hG' j]; norm_num
  have c3 : ∑ I, ((G'' I j : ℤ) : K) = (2 : K) := by
    rw [← Int.cast_sum, hG'' j]; norm_num
  rw [c1, c2, c3]
  have := zeta_sum_eq_zero (hz0 j) (hz1 j)
  linear_combination (2 : K) * this

theorem zeta_elementary_symm_two {z : K} (hz0 : IsUnit z) (hz1 : IsUnit (1 - z)) :
    zeta z * zetaP z + zetaP z * zetaPP z + zetaPP z * zeta z =
      -(zeta z ^ 2 + zeta z * zetaP z + zetaP z ^ 2) := by
  have hpp := zetaPP_eq hz0 hz1
  have hrew : zeta z * zetaP z + zetaP z * zetaPP z + zetaPP z * zeta z =
      zeta z * zetaP z + (zetaP z + zeta z) * zetaPP z := by ring
  rw [hrew, hpp]
  ring

theorem zeta_cubes_sum_eq_three_prod {z : K} (hz0 : IsUnit z) (hz1 : IsUnit (1 - z)) :
    zeta z ^ 3 + zetaP z ^ 3 + zetaPP z ^ 3 = 3 * (zeta z * zetaP z * zetaPP z) := by
  have hsum := zeta_sum_eq_zero hz0 hz1
  linear_combination (zeta z ^ 2 + zetaP z ^ 2 + zetaPP z ^ 2 - zeta z * zetaP z -
    zetaP z * zetaPP z - zetaPP z * zeta z) * hsum

end Algebra

end QOU.OneLoopEdgeLattice
