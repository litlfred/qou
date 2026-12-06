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

variable {K : Type*} [Field K] [CharZero K]

/-- `ζ = 1/z`. -/
def zeta (z : K) : K := 1 / z

/-- `ζ' = 1/(1-z)`. -/
def zetaP (z : K) : K := 1 / (1 - z)

/-- `ζ'' = 1/(z(z-1))`. -/
def zetaPP (z : K) : K := 1 / (z * (z - 1))

/-- The identity that makes the edge rows degenerate: `ζ + ζ' + ζ'' = 0`. -/
theorem zeta_sum_eq_zero {z : K} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    zeta z + zetaP z + zetaPP z = 0 := by
  have h1 : z - 1 ≠ 0 := sub_ne_zero.mpr hz1
  have h2 : (1 : K) - z ≠ 0 := sub_ne_zero.mpr (Ne.symm hz1)
  unfold zeta zetaP zetaPP
  field_simp
  ring

theorem zetaPP_eq {z : K} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    zetaPP z = -zeta z - zetaP z := by
  have := zeta_sum_eq_zero hz0 hz1
  linear_combination this

/-- The specialised row depends only on the Neumann-Zagier pair
`(a, b) = (G - G'', G' - G'')`.  This is why the relevant lattice lives in
`ℤ^{2N}` rather than `ℤ^{3N}`. -/
theorem nz_pair_reduction {z : K} (hz0 : z ≠ 0) (hz1 : z ≠ 1) (g g' g'' : ℤ) :
    (g : K) * zeta z + (g' : K) * zetaP z + (g'' : K) * zetaPP z
      = ((g - g'' : ℤ) : K) * zeta z + ((g' - g'' : ℤ) : K) * zetaP z := by
  rw [zetaPP_eq hz0 hz1]
  push_cast
  ring

/-- **The structural fact behind the multi-cusp extension.**

If every column of the edge matrices sums to `2` — which holds at every cusp
number, because each tetrahedron has six edges in three opposite pairs, one pair
per shape type, and each is glued into exactly one edge class — then the
specialised edge rows sum to zero, hence have rank at most `N - 1`.

Note what is absent: there is no cusp number in this statement, and none in the
proof.  DG state the column-sum identity for one cusp ("every edge begins and
ends at the cusp"), and PR #4708 read that as a hypothesis and concluded the
`c ≥ 2` extension was blocked.  It is not a hypothesis. -/
theorem edge_rows_sum_zero {m n : ℕ} (G G' G'' : Fin m → Fin n → ℤ) (z : Fin n → K)
    (hz0 : ∀ j, z j ≠ 0) (hz1 : ∀ j, z j ≠ 1)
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

/-- **Second elementary symmetric sum of the shape triple `(ζ, ζ', ζ'')`.** -/
theorem zeta_elementary_symm_two {z : K} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    zeta z * zetaP z + zetaP z * zetaPP z + zetaPP z * zeta z =
      -(zeta z ^ 2 + zeta z * zetaP z + zetaP z ^ 2) := by
  have hpp := zetaPP_eq hz0 hz1
  have hrew : zeta z * zetaP z + zetaP z * zetaPP z + zetaPP z * zeta z =
      zeta z * zetaP z + (zetaP z + zeta z) * zetaPP z := by ring
  rw [hrew, hpp]
  ring

/-- **Sum of cubes of the shape triple equals three times their product**:
since `ζ + ζ' + ζ'' = 0`, `ζ³ + (ζ')³ + (ζ'')³ = 3 ζ ζ' ζ''`. -/
theorem zeta_cubes_sum_eq_three_prod {z : K} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    zeta z ^ 3 + zetaP z ^ 3 + zetaPP z ^ 3 = 3 * (zeta z * zetaP z * zetaPP z) := by
  have hsum := zeta_sum_eq_zero hz0 hz1
  linear_combination (zeta z ^ 2 + zetaP z ^ 2 + zetaPP z ^ 2 - zeta z * zetaP z -
    zetaP z * zetaPP z - zetaPP z * zeta z) * hsum

end Algebra

end QOU.OneLoopEdgeLattice
