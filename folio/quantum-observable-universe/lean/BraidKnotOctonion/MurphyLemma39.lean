import BraidKnotOctonion.MurphySpanning
import BraidKnotOctonion.CompositionIdeal

/-!
# Mathas' Lemma 3.9: a composition's Murphy elements are combinations of its partition's

> **3.9 Lemma.** Let `μ` be a composition of `n` and let `λ` be the partition obtained from
> `μ` by reordering its parts. Suppose that `s` and `t` are row standard `μ`-tableaux. Then
> `m_{st}` is an `R`-linear combination of terms of the form `m_{uv}` where `u` and `v` are
> row standard `λ`-tableaux.

Mathas assumes from the end of his Chapter 1 on that `q` is invertible, and the proof uses
it: it conjugates `x_μ` into `x_λ` by `T_d`, where `d` is the distinguished permutation with
`S_λ = d⁻¹ S_μ d`, and then needs `T_d⁻¹`. So this file assumes `[Invertible q]`.

The statement proved is stronger than the source's in one respect: any `X · x_μ · Y`, not
only `m_{st} = T_{d(s)}^* x_μ T_{d(t)}`, is an `R`-combination of the `m_{uv}`.

## The proof

1. `sortShape c` is the Young diagram whose rows are the parts of `c` in decreasing order,
   and its rows are a reordering of `c`'s blocks (`rowComp_sortShape_perm`). A reordering
   gives a block matching (`GarnirCompositionSort.blockMatchOfPerm`).
2. `X x_c Y = X' x_λ Y'` for some `X'`, `Y'`
   (`CompositionIdeal.exists_xComp_swap`: `T_d x_c = x_λ T_d` and `T_d` is a unit).
3. `X' x_λ Y'` is a combination of `T_d x_λ T_e` with `d⁻¹` and `e` distinguished
   (`CompositionDoubleCoset.mul_xComp_mul_mem`, Proposition 3.3 on both sides).
4. A distinguished `e` is `d(v)` for a row-standard `λ`-tableau `v`, and `T_d = T_{d(u)}^*`
   for a row-standard `u` (`MurphySpanning.exists_rowStd_of_isDistinguishedL`).
-/

namespace QOU.BraidKnot.MurphyLemma39

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionMinimal
open QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge (rowComp rowComp_blocks)
open QOU.BraidKnot.HeckeCellularCorollary38 (D)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf)
open QOU.BraidKnot.PartitionOfComposition (ofComposition colLen_ofComposition
  colLen_eq_countP_rowLens)
open QOU.BraidKnot.RowStandardTableau (IsRowStandard)
open QOU.BraidKnot.HeckeStarRing (hstar hstar_Tw)
open QOU.BraidKnot.MurphySpanning (mStar exists_rowStd_of_isDistinguishedL)

variable {n : ℕ}

/-! ### 1. The partition obtained by reordering the parts -/

/-- **`λ`, the partition obtained from the composition `c` by reordering its parts**, as a
Young diagram of the same size. -/
def sortShape (c : Composition (n + 1)) : PartOf (n + 1) :=
  ⟨ofComposition c.blocks, by
    rw [ofComposition, QOU.Mathlib.card_cells_ofRowLens,
      QOU.BraidKnot.GarnirShapeCard.sum_sortDesc, c.blocks_sum]⟩

/-- The rows of `λ` are a reordering of the blocks of `c`. -/
theorem rowComp_sortShape_perm (c : Composition (n + 1)) :
    (rowComp (sortShape c).1 (sortShape c).2).blocks.Perm c.blocks := by
  rw [rowComp_blocks]
  refine QOU.BraidKnot.GarnirCompositionSort.perm_of_countP_lt
    (fun x hx => (sortShape c).1.pos_of_mem_rowLens x hx) (fun x hx => c.blocks_pos hx)
    fun m => ?_
  rw [← colLen_eq_countP_rowLens, sortShape, colLen_ofComposition]

/-- The block matching from `c` to the rows of `λ`. -/
noncomputable def sortMatch (c : Composition (n + 1)) :
    BlockMatch c (rowComp (sortShape c).1 (sortShape c).2) :=
  QOU.BraidKnot.GarnirCompositionSort.blockMatchOfPerm (rowComp_sortShape_perm c)

/-! ### 2. Lemma 3.9 -/

variable (K : Type*) [CommRing K] (q : K)

/-- The span of the `m_{uv}` with `u`, `v` row-standard `λ`-tableaux. -/
noncomputable def spanRowStd (μ : PartOf (n + 1)) :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ u v : QOU.BraidKnot.Specht.Tableau μ.1, IsRowStandard u ∧
    IsRowStandard v ∧ y = mStar K q μ.1 μ.2 u v}

/-- `X x_λ Y` lies in the row-standard span of `λ`, for every partition `λ`
(Proposition 3.3 on both sides). -/
theorem mul_xComp_mul_mem_spanRowStd (μ : PartOf (n + 1))
    (X Y : QOU.Hecke.IwahoriHecke K q n) :
    X * xComp K q (rowComp μ.1 μ.2) * Y ∈ spanRowStd K q μ := by
  have h := QOU.BraidKnot.CompositionDoubleCoset.mul_xComp_mul_mem K q (rowComp μ.1 μ.2) X Y
  refine (Submodule.span_le.2 ?_ : QOU.BraidKnot.CompositionDoubleCoset.spanDoubleCoset K q
    (rowComp μ.1 μ.2) ≤ _) h
  rintro y ⟨d, e, hd, he, rfl⟩
  obtain ⟨t, ht, rfl⟩ := exists_rowStd_of_isDistinguishedL μ he
  have hd' : IsDistinguishedL (rowComp μ.1 μ.2) d⁻¹ := by
    simpa [IsDistinguishedL] using hd
  obtain ⟨s, hs, hsd⟩ := exists_rowStd_of_isDistinguishedL μ hd'
  have hTd : Tw K q n d = hstar K q n (Tw K q n (D μ.2 s)) := by
    rw [hstar_Tw, hsd, inv_inv]
  refine Submodule.subset_span ⟨s, t, hs, ht, ?_⟩
  rw [hTd, mStar]

variable [Invertible q]

/-- **Mathas' Lemma 3.9.** Let `c` be a composition of `n + 1` and `λ` the partition obtained
by reordering its parts. Then every `X · x_c · Y`, and in particular every
`m_{st} = T_{d(s)}^* x_c T_{d(t)}` for row-standard `c`-tableaux `s`, `t`, is an
`R`-combination of the `m_{uv}` with `u`, `v` row-standard `λ`-tableaux.
Cited result: hecke-alg#lemma:3.9 -/
-- Ref: [mathas1999] Lemma 3.9.
theorem lemma_3_9 (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)]
    (X Y : QOU.Hecke.IwahoriHecke K q n) :
    X * xComp K q c * Y ∈ spanRowStd K q (sortShape c) := by
  obtain ⟨X', Y', he⟩ := QOU.BraidKnot.CompositionIdeal.exists_xComp_swap K q (sortMatch c) X Y
  rw [he]
  exact mul_xComp_mul_mem_spanRowStd K q (sortShape c) X' Y'

end QOU.BraidKnot.MurphyLemma39
