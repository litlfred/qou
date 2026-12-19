import BraidKnotOctonion.MurphyBasis
import MathlibExt.ListSorted

/-!
# The ideal of the four-strand symmetriser is a Murphy span

Issue #13014, step 4; owner ruling 2026-12-14 ("Ring-first via Murphy cell ideal").

Let `μ₄ = (4, 1^m)`, a partition of `m + 4`, and `x₄ = x_{μ₄}` its Murphy element: the sum of
`T_w` over the permutations of the first four strands. Over any commutative ring with `q`
invertible:

> **`H · x₄ · H` is the span of the standard Murphy elements `m^ν_{uv}` whose shape has first
> row `ν₁ ≥ 4`** (`span_mul_xFirstRow_mul_eq`).

That is the ideal half of Härterich's description of the generalised Temperley–Lieb quotient:
the set `{ν : ν₁ ≥ 4}` is upward closed in the lexicographic order, so the lexicographic form
of Mathas' Lemma 3.14 (`MurphySpanning.mul_xComp_mul_mem_spanMurphy`) already gives one
inclusion, and the cell-ideal property for dominance is not needed.

## The two inclusions

* `⊆`. Every `ν ⊵_lex μ₄` has `ν₁ ≥ 4`: either the rows agree up to some `r ≥ 1`, so
  `ν₁ = 4`, or they differ at row `0`, so `ν₁ > 4` (`firstRow_of_lexGe`).
* `⊇`. If `ν₁ ≥ 4`, the Young subgroup of `μ₄` lies in that of `ν`
  (`youngOfComp_firstRow_le`), and a Young subgroup sum factors through any Young subgroup
  inside it: `x_{c'} = x_c · Σ_e T_e`, summed over the left-distinguished `e ∈ S_{c'}`
  (`exists_xComp_eq_mul`). So `m^ν_{uv} = T* · x_ν · T` lies in `H · x₄ · H`.

-- Ref: [harterich1999] Härterich (1999), Arch. Math. 72, 337–345
-- Ref: [mathas1999] Mathas (1999), Lemma 3.14 and Corollary 3.4
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyFirstRowIdeal

open Equiv
open QOU.Hecke.TwBasis
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeCellularCorollary38 (D)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.HeckeStarRing (hstar)
open QOU.BraidKnot.MurphySpanning (spanMurphy spanMurphy_mono mStar
  mul_xComp_mul_mem_spanMurphy)

/-! ### 1. A Young subgroup sum factors through a smaller Young subgroup -/

section Factor

variable {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-- Left-distinguishedness is a finite check on pairs of labels, so it is decidable without
choice. -/
instance decIsDistinguishedL (c : Composition (n + 1)) (e : Perm (Fin (n + 1))) :
    Decidable (IsDistinguishedL c e) := by
  unfold IsDistinguishedL QOU.BraidKnot.CompositionMinimal.IsDistinguished
  infer_instance

/-- **`x_{c'} ∈ x_c · H` when `S_c ≤ S_{c'}`.** The sum over `S_{c'}` splits into the left
cosets `e · S_c` with `e` left-distinguished, and each coset sum is `x_c · T_e`
(`CompositionCosetSum.xComp_mul_Tw`). No `q` enters. -/
theorem exists_xComp_eq_mul (c c' : Composition (n + 1))
    [DecidablePred (· ∈ youngOfComp c)] [DecidablePred (· ∈ youngOfComp c')]
    (hle : youngOfComp c ≤ youngOfComp c') :
    ∃ Y : QOU.Hecke.IwahoriHecke K q n, xComp K q c' = xComp K q c * Y := by
  let E : Finset (Perm (Fin (n + 1))) :=
    Finset.univ.filter fun e => IsDistinguishedL c e ∧ e ∈ youngOfComp c'
  refine ⟨∑ e ∈ E, Tw K q n e, ?_⟩
  rw [Finset.mul_sum]
  rw [Finset.sum_congr rfl fun e he => xComp_mul_Tw K q c (Finset.mem_filter.1 he).2.1]
  rw [← Finset.sum_product' (f := fun e v => Tw K q n (e * v))]
  unfold xComp QOU.BraidKnot.HeckeMurphy.murphySum
  symm
  refine Finset.sum_bij (fun p _ => p.1 * p.2) ?_ ?_ ?_ ?_
  · rintro ⟨e, v⟩ hp
    simp only [Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and, E] at hp ⊢
    exact mul_mem hp.1.2 (hle hp.2)
  · rintro ⟨e₁, v₁⟩ h₁ ⟨e₂, v₂⟩ h₂ heq
    simp only [Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and, E] at h₁ h₂
    simp only at heq
    have hmem : e₂⁻¹ * e₁ ∈ youngOfComp c := by
      have : e₂⁻¹ * e₁ = v₂ * v₁⁻¹ := by
        rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← heq, mul_assoc, mul_inv_cancel, mul_one]
      rw [this]
      exact mul_mem h₂.2 (inv_mem h₁.2)
    have he : e₁ = e₂ := eq_of_mul_mem h₁.1.1 h₂.1.1 hmem
    subst he
    simp [mul_left_cancel heq]
  · intro w hw
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hw
    obtain ⟨e, ⟨he, hmem⟩, -⟩ := existsUnique_isDistinguishedL c w
    refine ⟨(e, e⁻¹ * w), ?_, ?_⟩
    · simp only [Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and, E]
      refine ⟨⟨he, ?_⟩, ?_⟩
      · have : e = w * (w⁻¹ * e) := by group
        rw [this]
        exact mul_mem hw (hle hmem)
      · have : e⁻¹ * w = (w⁻¹ * e)⁻¹ := by group
        rw [this]
        exact inv_mem hmem
    · simp
  · intro _ _
    rfl

/-- A Young subgroup lies in another as soon as the first composition's blocks refine the
second's, stated through `Composition.index`. -/
theorem youngOfComp_le_of_index {c c' : Composition (n + 1)}
    (h : ∀ l l', c.index l = c.index l' → c'.index l = c'.index l') :
    youngOfComp c ≤ youngOfComp c' := by
  intro σ hσ
  rw [mem_youngOfComp] at hσ ⊢
  exact fun l => h _ _ (hσ l)

end Factor

/-! ### 2. The shape `(4, 1^m)` -/

section FirstRow

variable {m : ℕ}

/-- The row lengths `(4, 1^m)`. -/
def firstRowLens (m : ℕ) : List ℕ := 4 :: List.replicate m 1

theorem firstRowLens_sorted (m : ℕ) : (firstRowLens m).Sorted (· ≥ ·) := by
  unfold firstRowLens
  refine List.sorted_cons.2 ⟨fun b hb => ?_, List.pairwise_replicate.2 (Or.inr le_rfl)⟩
  rw [List.eq_of_mem_replicate hb]
  norm_num

/-- The shape `(4, 1^m)`. -/
def firstRow (m : ℕ) : YoungDiagram := YoungDiagram.ofRowLens _ (firstRowLens_sorted m)

theorem rowLens_firstRow (m : ℕ) : (firstRow m).rowLens = firstRowLens m :=
  YoungDiagram.rowLens_ofRowLens_eq_self fun x hx => by
    simp only [firstRowLens, List.mem_cons] at hx
    rcases hx with rfl | hx
    · norm_num
    · rw [List.eq_of_mem_replicate hx]; exact Nat.one_pos

theorem nOf_firstRow (m : ℕ) : Specht.nOf (firstRow m) = m + 3 + 1 := by
  rw [← rowLens_sum, rowLens_firstRow]
  simp only [firstRowLens, List.sum_cons, List.sum_replicate, smul_eq_mul, mul_one]
  omega

/-- The shape `(4, 1^m)`, as a shape of size `m + 4`. -/
def firstRowPart (m : ℕ) : PartOf (m + 3 + 1) := ⟨firstRow m, nOf_firstRow m⟩

theorem rowLen_firstRow_zero (m : ℕ) : (firstRow m).rowLen 0 = 4 := by
  have h := YoungDiagram.rowLen_ofRowLens (w := firstRowLens m) (hw := firstRowLens_sorted m)
    ⟨0, by simp [firstRowLens]⟩
  simpa [firstRowLens] using h

/-- **Every shape lexicographically at or above `(4, 1^m)` has first row at least `4`.** -/
theorem firstRow_of_lexGe (ν : PartOf (m + 3 + 1))
    (h : ν = firstRowPart m ∨ lexGtOn (m + 3 + 1) ν (firstRowPart m)) :
    4 ≤ ν.1.rowLen 0 := by
  rcases h with rfl | ⟨r, hr, hlt⟩
  · exact (rowLen_firstRow_zero m).ge
  · change (firstRow m).rowLen r < ν.1.rowLen r at hlt
    rcases Nat.eq_zero_or_pos r with rfl | hr0
    · rw [rowLen_firstRow_zero] at hlt; omega
    · have := hr 0 hr0
      change ν.1.rowLen 0 = (firstRow m).rowLen 0 at this
      rw [this, rowLen_firstRow_zero]

/-- The row composition `(4, 1^m)`. -/
abbrev cFirst (m : ℕ) : Composition (m + 3 + 1) := rowComp (firstRow m) (nOf_firstRow m)

theorem cFirst_blocks (m : ℕ) : (cFirst m).blocks = firstRowLens m := by
  rw [rowComp_blocks, rowLens_firstRow]

theorem cFirst_length_pos (m : ℕ) : 0 < (cFirst m).length := by
  show 0 < (cFirst m).blocks.length
  rw [cFirst_blocks]
  simp [firstRowLens]

/-- In `(4, 1^m)` every block after the first has one element. -/
theorem cFirst_blocksFun_of_pos (m : ℕ) (i : Fin (cFirst m).length) (hi : 0 < (i : ℕ)) :
    (cFirst m).blocksFun i = 1 := by
  show (cFirst m).blocks.get i = 1
  rw [List.get_eq_getElem, List.getElem_of_eq (cFirst_blocks m)]
  obtain ⟨j, hj⟩ : ∃ j, (i : ℕ) = j + 1 := ⟨(i : ℕ) - 1, by omega⟩
  simp only [firstRowLens, hj, List.getElem_cons_succ, List.getElem_replicate]

theorem cFirst_blocksFun_zero (m : ℕ) :
    (cFirst m).blocksFun ⟨0, cFirst_length_pos m⟩ = 4 := by
  show (cFirst m).blocks.get _ = 4
  rw [List.get_eq_getElem, List.getElem_of_eq (cFirst_blocks m)]
  rfl

/-- `sizeUpTo 1` is the first block. -/
theorem sizeUpTo_one {N : ℕ} (c : Composition N) (h0 : 0 < c.length) :
    c.sizeUpTo 1 = c.blocksFun ⟨0, h0⟩ := by
  rw [Composition.sizeUpTo_succ c h0, Composition.sizeUpTo_zero, zero_add]
  rfl

/-- A label below the first block's size falls in block `0`. -/
theorem index_eq_zero_of_lt {N : ℕ} (c : Composition N) (h0 : 0 < c.length) (l : Fin N)
    (hl : (l : ℕ) < c.blocksFun ⟨0, h0⟩) : (c.index l : ℕ) = 0 := by
  by_contra hne
  have h1 := c.sizeUpTo_index_le l
  have hmono : c.sizeUpTo 1 ≤ c.sizeUpTo (c.index l) := c.monotone_sizeUpTo (by omega)
  rw [sizeUpTo_one c h0] at hmono
  omega

/-- A label in a one-element block is determined by the block. -/
theorem eq_of_index_eq_of_blocksFun_one {N : ℕ} (c : Composition N) {l l' : Fin N}
    (hidx : c.index l = c.index l') (h1 : c.blocksFun (c.index l) = 1) : l = l' := by
  have a := c.sizeUpTo_index_le l
  have b := c.lt_sizeUpTo_index_succ l
  have a' := c.sizeUpTo_index_le l'
  have b' := c.lt_sizeUpTo_index_succ l'
  rw [Fin.val_succ] at b b'
  rw [Composition.sizeUpTo_succ c (c.index l).2] at b
  rw [Composition.sizeUpTo_succ c (c.index l').2] at b'
  rw [← hidx] at a' b'
  have h1' : c.blocks[(c.index l : ℕ)] = 1 := h1
  rw [h1'] at b b'
  exact Fin.ext (by omega)

/-- **`S_{(4,1^m)} ≤ S_ν` when `ν₁ ≥ 4`.** -/
theorem youngOfComp_firstRow_le (ν : PartOf (m + 3 + 1)) (hν : 4 ≤ ν.1.rowLen 0) :
    youngOfComp (cFirst m) ≤ youngOfComp (rowComp ν.1 ν.2) := by
  refine youngOfComp_le_of_index fun l l' h => ?_
  by_cases h0 : (cFirst m).index l = ⟨0, cFirst_length_pos m⟩
  · -- both labels lie in the first four, hence in `ν`'s first row
    have hl : (l : ℕ) < 4 := by
      have := (cFirst m).lt_sizeUpTo_index_succ l
      rw [h0, Fin.val_succ, show ((⟨0, cFirst_length_pos m⟩ : Fin (cFirst m).length) : ℕ) + 1
        = 1 from rfl, sizeUpTo_one _ (cFirst_length_pos m), cFirst_blocksFun_zero] at this
      exact this
    have hl' : (l' : ℕ) < 4 := by
      have := (cFirst m).lt_sizeUpTo_index_succ l'
      rw [← h, h0, Fin.val_succ, show ((⟨0, cFirst_length_pos m⟩ : Fin (cFirst m).length) : ℕ)
        + 1 = 1 from rfl, sizeUpTo_one _ (cFirst_length_pos m), cFirst_blocksFun_zero] at this
      exact this
    have hpos : 0 < (rowComp ν.1 ν.2).length := by
      rw [rowComp_length]
      have : (0, 0) ∈ ν.1 := YoungDiagram.mem_iff_lt_rowLen.2 (by omega)
      exact YoungDiagram.mem_iff_lt_colLen.1 this
    have hfirst : (rowComp ν.1 ν.2).blocksFun ⟨0, hpos⟩ = ν.1.rowLen 0 := by
      simp only [Composition.blocksFun, rowComp_blocks]
      exact YoungDiagram.get_rowLens
    apply Fin.ext
    rw [index_eq_zero_of_lt _ hpos l (by rw [hfirst]; omega),
      index_eq_zero_of_lt _ hpos l' (by rw [hfirst]; omega)]
  · -- a later block of `(4, 1^m)` has one element
    have hpos : 0 < ((cFirst m).index l : ℕ) := by
      rcases Nat.eq_zero_or_pos ((cFirst m).index l : ℕ) with hz | hz
      · exact absurd (Fin.ext hz) h0
      · exact hz
    rw [eq_of_index_eq_of_blocksFun_one _ h (cFirst_blocksFun_of_pos m _ hpos)]

end FirstRow

/-! ### 3. The ideal of `x₄` is the span of the Murphy elements with `ν₁ ≥ 4` -/

section Ideal

variable {m : ℕ} (K : Type*) [CommRing K] (q : K) [Invertible q]

/-- The two-sided ideal `H · x₄ · H`, as a submodule. -/
noncomputable def idealFirst (m : ℕ) : Submodule K (QOU.Hecke.IwahoriHecke K q (m + 3)) :=
  Submodule.span K {y | ∃ X Y : QOU.Hecke.IwahoriHecke K q (m + 3),
    y = X * xComp K q (cFirst m) * Y}

/-- **`H · x₄ · H = span {m^ν_{uv} : ν₁ ≥ 4}`**, over any commutative ring with `q`
invertible. -/
theorem span_mul_xFirstRow_mul_eq :
    idealFirst K q m = spanMurphy K q (fun ν : PartOf (m + 3 + 1) => 4 ≤ ν.1.rowLen 0) := by
  apply le_antisymm
  · refine Submodule.span_le.2 ?_
    rintro y ⟨X, Y, rfl⟩
    exact spanMurphy_mono K q (fun ν h => firstRow_of_lexGe ν h)
      (mul_xComp_mul_mem_spanMurphy K q (firstRowPart m) X Y)
  · refine Submodule.span_le.2 ?_
    rintro y ⟨ν, u, v, hν, -, -, rfl⟩
    obtain ⟨Z, hZ⟩ := exists_xComp_eq_mul K q (cFirst m) (rowComp ν.1 ν.2)
      (youngOfComp_firstRow_le ν hν)
    refine Submodule.subset_span ⟨hstar K q _ (Tw K q _ (D ν.2 u)), Z * Tw K q _ (D ν.2 v), ?_⟩
    simp only [mStar, hZ, mul_assoc]

end Ideal

/-! ### 4. The quotient by `H · x₄ · H` is free on the Murphy elements with `ν₁ ≤ 3` -/

section Quotient

open QOU.BraidKnot.RowStandardTableau QOU.BraidKnot.SpechtStandardBasis
open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex)
open QOU.BraidKnot.MurphyBasis (murphyStarFamily tableauToSYT sytToTableau_tableauToSYT
  linearIndependent_murphyStarFamily)
open QOU.BraidKnot.MurphySpanning (spanMurphy_eq_top)

variable {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-- The shape of a Murphy index, as a shape of the right size. -/
def shapeOf (x : MurphyIndex (n + 1)) : PartOf (n + 1) :=
  ⟨QOU.Mathlib.partitionShape x.1, QOU.Mathlib.partitionShape_card x.1⟩

/-- A Murphy span over a set of shapes lies in the span of the Murphy family over the indices
of those shapes. -/
theorem spanMurphy_le_span_image (P : PartOf (n + 1) → Prop) :
    spanMurphy K q P
      ≤ Submodule.span K (murphyStarFamily K q '' {x | P (shapeOf x)}) := by
  refine Submodule.span_le.2 ?_
  rintro y ⟨⟨ν, hν⟩, u, v, hP, hu, hv, rfl⟩
  obtain ⟨p, rfl⟩ := QOU.Mathlib.exists_partitionShape_eq ν hν
  refine Submodule.subset_span ⟨⟨p, (sytEquiv _ (tableauToSYT u hu),
    sytEquiv _ (tableauToSYT v hv))⟩, hP, ?_⟩
  have e1 : toBraidKnotSYT (sytEquiv _ (tableauToSYT u hu)) = tableauToSYT u hu :=
    (sytEquiv _).symm_apply_apply _
  have e2 : toBraidKnotSYT (sytEquiv _ (tableauToSYT v hv)) = tableauToSYT v hv :=
    (sytEquiv _).symm_apply_apply _
  simp only [murphyStarFamily, e1, e2, sytToTableau_tableauToSYT]

variable [Invertible q]

/-- Every element is a Murphy combination over `P` plus one over its complement. -/
theorem top_le_spanMurphy_sup (P : PartOf (n + 1) → Prop) :
    ⊤ ≤ spanMurphy K q P ⊔ spanMurphy K q (fun ν => ¬ P ν) := by
  rw [← spanMurphy_eq_top K q]
  refine Submodule.span_le.2 ?_
  rintro y ⟨ν, u, v, -, hu, hv, rfl⟩
  by_cases hP : P ν
  · exact Submodule.mem_sup_left (Submodule.subset_span ⟨ν, u, v, hP, hu, hv, rfl⟩)
  · exact Submodule.mem_sup_right (Submodule.subset_span ⟨ν, u, v, hP, hu, hv, rfl⟩)

/-- **A Murphy span is complemented by the Murphy family over the other shapes.** -/
theorem isCompl_spanMurphy (P : PartOf (n + 1) → Prop) :
    IsCompl (spanMurphy K q P)
      (Submodule.span K (murphyStarFamily K q '' {x | ¬ P (shapeOf x)})) := by
  constructor
  · refine Disjoint.mono_left (spanMurphy_le_span_image K q P) ?_
    exact (linearIndependent_murphyStarFamily K q).disjoint_span_image
      (Set.disjoint_left.2 fun x hx hx' => hx' hx)
  · rw [codisjoint_iff, eq_top_iff]
    refine (top_le_spanMurphy_sup K q P).trans (sup_le_sup_left ?_ _)
    exact spanMurphy_le_span_image K q _

/-- The Murphy indices whose shape has first row at most `3`. -/
def lowIdx (m : ℕ) : Set (MurphyIndex (m + 3 + 1)) :=
  {x | ¬ 4 ≤ (shapeOf x).1.rowLen 0}

/-- **`H · x₄ · H` is complemented by the Murphy elements with `ν₁ ≤ 3`**, over any commutative
ring with `q` invertible. -/
theorem isCompl_idealFirst (m : ℕ) :
    IsCompl (idealFirst K q m)
      (Submodule.span K (murphyStarFamily K q '' lowIdx m)) := by
  rw [span_mul_xFirstRow_mul_eq]
  exact isCompl_spanMurphy K q _

/-- **The quotient `H_{m+4}(q) / H · x₄ · H` is free**, with basis the images of the standard
Murphy elements whose shape has first row at most `3`. -/
noncomputable def quotientBasis (m : ℕ) :
    Module.Basis (lowIdx m) K (QOU.Hecke.IwahoriHecke K q (m + 3) ⧸ idealFirst K q m) :=
  ((Module.Basis.span ((linearIndependent_murphyStarFamily K q).comp _
      Subtype.val_injective)).map
    (LinearEquiv.ofEq _ _ (by rw [Set.range_comp, Subtype.range_coe]))).map
    (Submodule.quotientEquivOfIsCompl _ _ (isCompl_idealFirst K q m)).symm

end Quotient

end QOU.BraidKnot.MurphyFirstRowIdeal
