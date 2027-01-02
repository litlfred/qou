import BraidKnotOctonion.FrobeniusCharacterRatio
import HeckeTemperleyLieb.SchenstedCellsBridge
import QOU.Nuclear.BondCountExtensivity

/-!
# The Frobenius ratio on two-row shapes

`BondCountExtensivity.bond_average` assumes the class `FrobeniusTwoRowRatio`. It is proved here for
every two-row shape `(a, b)` with at least two cells, over every commutative ring, from
`QOU.BraidKnot.FrobeniusCharacterRatio.ratio`. The multiplicities are the numbers of standard
tableaux with `2` to the right of `1` and below `1`; they are the multiplicities of the eigenvalues
`q` and `−q⁻¹` of a Hecke generator (`FrobeniusCharacterRatio.trace_generator`), so the formula holds
at every generic `q` and no deformation argument is needed.
-/

set_option autoImplicit false

namespace QOU.Nuclear.FrobeniusTwoRow

open Finset YoungDiagram QOU.BraidKnot QOU.BraidKnot.FrobeniusCharacterRatio
open QOU.BraidKnot.GelfandZetlinTrace (SYT)
open QOU.BraidKnot.JucysMurphy (cellContent)
open QOU.Nuclear.BondCountExtensivity

/-- The two-row diagram `(a, b)`, `b ≤ a`. -/
def twoRow (a b : ℕ) (h : b ≤ a) : YoungDiagram := ofRowLens [a, b] (by simpa [List.sortedGE_iff_pairwise] using h)

theorem sum_twoRow (a b : ℕ) (h : b ≤ a) (g : ℕ × ℕ → ℤ) :
    ∑ x ∈ (twoRow a b h).cells, g x = ∑ j ∈ range a, g (0, j) + ∑ j ∈ range b, g (1, j) := by
  rw [twoRow, Schensted.cells_biUnion _ (by simpa using h), sum_biUnion (Schensted.rows_pairwiseDisjoint _ _)]
  have e : ∀ i, ∑ x ∈ (ofRowLens [a, b] (by simpa [List.sortedGE_iff_pairwise] using h)).row i, g x =
      ∑ j ∈ range ([a, b].getD i 0), g (i, j) := fun i => by
    rw [row_eq_prod, sum_product, sum_singleton, Schensted.rowLen_getD]
    simpa using h
  rw [sum_congr rfl fun i _ => e i]
  rw [show [a, b].length = 2 from rfl, sum_range_succ, sum_range_succ, sum_range_zero, zero_add]; rfl

theorem card_twoRow (a b : ℕ) (h : b ≤ a) : (twoRow a b h).cells.card = a + b := by
  have := sum_twoRow a b h fun _ => 1
  simp only [sum_const, mul_one, card_range, nsmul_eq_mul] at this
  exact_mod_cast this

/-- `2 c(a, b) = a(a − 1) + b(b − 3)`. -/
theorem two_mul_content (a b : ℕ) (h : b ≤ a) :
    2 * ∑ x ∈ (twoRow a b h).cells, cellContent x = (a : ℤ) * (a - 1) + b * (b - 3) := by
  have e : ∀ n : ℕ, 2 * ∑ j ∈ range n, (j : ℤ) = n * (n - 1) := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring
  rw [sum_twoRow]
  simp only [cellContent, Nat.cast_zero, sub_zero, Nat.cast_one, sum_sub_distrib, sum_const,
    card_range, nsmul_eq_mul, mul_one]
  linear_combination e a + e b

/-- The content sum of a two-row shape is the isospin Casimir: `4 c(a, b) = 4 T(T + 1) + n(n − 4)` with
`n = a + b` and `2T = a − b`. -/
theorem four_mul_content {R : Type*} [CommRing R] (a b : ℕ) (h : b ≤ a) (T : R) (hT : 2 * T = a - b) :
    4 * ((∑ x ∈ (twoRow a b h).cells, cellContent x : ℤ) : R) =
      4 * (T * (T + 1)) + ((a + b : ℕ) : R) * ((a + b : ℕ) - 4) := by
  have h1 := congrArg (Int.cast (R := R)) (two_mul_content a b h)
  push_cast at h1 ⊢
  linear_combination 2 * h1 - (2 * T + (a - b) + 2) * hT

/-- **The Frobenius ratio on every two-row shape**: `A = a + b` cells, isospin `T` with
`2T = a − b`, `f` the number of standard tableaux. -/
theorem frobeniusTwoRowRatio {R : Type*} [CommRing R] (a b : ℕ) (h : b ≤ a) (hn : 2 ≤ a + b) (T : R)
    (hT : 2 * T = a - b) :
    FrobeniusTwoRowRatio ((a + b : ℕ) : R) T (Fintype.card (SYT (twoRow a b h)) : R)
      (rowCount (twoRow a b h)) (colCount (twoRow a b h)) := by
  refine ⟨?_, ?_⟩
  · exact_mod_cast congrArg (Nat.cast (R := R))
      (rowCount_add_colCount (μ := twoRow a b h) (hn.trans_eq (card_twoRow a b h).symm))
  · have h1 := ratio (card_twoRow a b h) hn
    have h2 := two_mul_content a b h
    have h3 : 2 * ((a + b : ℕ) : ℤ) * ((a + b : ℕ) - 1) *
        ((rowCount (twoRow a b h) : ℤ) - colCount (twoRow a b h)) =
        Fintype.card (SYT (twoRow a b h)) * (2 * ((a : ℤ) * (a - 1) + b * (b - 3))) := by
      linear_combination 2 * h1 + 2 * (Fintype.card (SYT (twoRow a b h)) : ℤ) * h2
    have h4 := congrArg (Int.cast (R := R)) h3
    push_cast at h4 ⊢
    rw [twoRowC4]
    linear_combination h4 - (Fintype.card (SYT (twoRow a b h)) : R) * (2 * T + (a - b) + 2) * hT

end QOU.Nuclear.FrobeniusTwoRow
