import BraidKnotOctonion.MurphySpanningRight
import BraidKnotOctonion.HeckeStarRing
import BraidKnotOctonion.CompositionIdeal
import BraidKnotOctonion.CompositionDoubleCoset
import BraidKnotOctonion.GarnirShapeCard

/-!
# Mathas' Lemma 3.14: the standard Murphy elements span `H_n(q)`

Bean `qou-4lft`, steps 1 and 3 of the plan on issue #13014, on the Murphy-basis route of bean
`qou-phir`.

Write `m^λ_{st} = T_{d(s)}* · x_λ · T_{d(t)}`, with `d` read from the row-superstandard
tableau `t^λ` and `*` the anti-involution `T_w ↦ T_{w⁻¹}` (`HeckeStarRing`).

> **Outer claim (3.14).** For every partition `λ` of `n + 1` and all `X, Y ∈ H`,
> `X · x_λ · Y` is a combination of the `m^ν_{uv}` with `u, v` standard and `ν ⊵_lex λ`.
>
> **Spanning.** The `m^ν_{uv}` with `u, v` standard span `H`.

## The outer induction

Downward in the lexicographic order on shapes (`PartitionLexWellFounded.lexGtOn_induction`).
Fix `λ` and let `N` be the span of every `X x_ν Y` with `ν >_lex λ`. It is a two-sided ideal,
`*` maps it to itself (`hstar_xComp`), and the induction hypothesis puts it inside the target.

* `N` contains every `X x_γ Y` with `γ` a Garnir composition of `λ`: `x_γ` and `x_G`, with `G`
  the Garnir shape, generate the same two-sided ideal (`CompositionIdeal.exists_xComp_swap`,
  which needs `q` invertible), and `G >_lex λ` (`GarnirShape.garnirShape_lexGt`). So the inner
  step applies: `x_λ T_{d(t)}` lies in the standard span plus `N` for every row-standard `t`
  (`MurphySpanningRight.xComp_mul_Tw_mem_spanStd_sup`).
* That is the right-hand half. The left-hand half is its image under `*`, because
  `(T_{d(u)}* x_λ T_{d(s)})* = T_{d(s)}* x_λ T_{d(u)}`.
* `X x_λ Y` is a combination of `T_d x_λ T_e` with `d`, `e⁻¹` distinguished (Lemma 3.9, span
  form, `CompositionDoubleCoset.mul_xComp_mul_mem`), and those are `T_{d(s)}* x_λ T_{d(t)}` with
  `s`, `t` row standard.

## Spanning

At the one-column shape `(1^{n+1})` the Young subgroup is trivial, so `x = 1` and
`T_w = 1 · x · T_w`. The outer claim there covers every `T_w`.

## The one hypothesis still carried

`GarnirMatch n` says that the Garnir composition is a reordering of the Garnir shape's rows
(a `BlockMatch`). It is a statement about lists of row lengths and nothing else; it is proved
separately, and until then the two results here are stated under it.

Over any commutative ring with `q` invertible, which covers every root of unity.

-- Ref: [mathas1999] Mathas (1999), Lemma 3.14 and Theorem 3.20, pp. 32–35
-/

namespace QOU.BraidKnot.MurphySpanning

open scoped Classical

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.RowStandardTableau
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMinimal
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge QOU.BraidKnot.HeckeCellularGarnirComposition
open QOU.BraidKnot.HeckeCellularCorollary38 (D)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul hstar_hstar hstar_Tw hstar_sum hstar_add
  hstar_smul hstar_zero)
open QOU.BraidKnot.MurphySpanningRight (spanStd xComp_mul_Tw_mem_spanStd_sup)

variable {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-! ### 1. `*` as a linear map, and `x_c* = x_c` -/

/-- `*` as a `K`-linear map. -/
noncomputable def starLin : QOU.Hecke.IwahoriHecke K q n →ₗ[K] QOU.Hecke.IwahoriHecke K q n where
  toFun := hstar K q n
  map_add' := hstar_add
  map_smul' := hstar_smul

/-- **`x_c* = x_c`**: the Young subgroup is closed under inverses. -/
theorem hstar_xComp (c : Composition (n + 1)) :
    hstar K q n (xComp K q c) = xComp K q c := by
  unfold xComp QOU.BraidKnot.HeckeMurphy.murphySum
  rw [hstar_sum]
  simp_rw [hstar_Tw]
  refine Finset.sum_nbij' (·⁻¹) (·⁻¹) ?_ ?_ ?_ ?_ ?_
  · intro a ha; simpa using ha
  · intro a ha; simpa using ha
  · intro a _; simp
  · intro a _; simp
  · intro a _; rfl

/-- A linear image of `span S ⊔ N` lands in `M` once the generators and `N` do. -/
theorem map_mem_of_mem_span_sup {S : Set (QOU.Hecke.IwahoriHecke K q n)}
    {N M : Submodule K (QOU.Hecke.IwahoriHecke K q n)}
    (φ : QOU.Hecke.IwahoriHecke K q n →ₗ[K] QOU.Hecke.IwahoriHecke K q n)
    (hS : ∀ y ∈ S, φ y ∈ M) (hN : ∀ y ∈ N, φ y ∈ M) {y : QOU.Hecke.IwahoriHecke K q n}
    (hy : y ∈ Submodule.span K S ⊔ N) : φ y ∈ M :=
  (sup_le (Submodule.span_le.2 fun y hy => hS y hy) fun y hy => hN y hy :
    Submodule.span K S ⊔ N ≤ M.comap φ) hy

/-! ### 2. Murphy elements and the spans they make -/

/-- **Murphy's `m_{st}`** over the row-superstandard reference, ring first:
`T_{d(s)}* · x_λ · T_{d(t)}`. -/
noncomputable def mStar (μ : YoungDiagram) (h : Specht.nOf μ = n + 1)
    (s t : Specht.Tableau μ) : QOU.Hecke.IwahoriHecke K q n :=
  hstar K q n (Tw K q n (D h s)) * xComp K q (rowComp μ h) * Tw K q n (D h t)

/-- `m_{st}* = m_{ts}`. -/
theorem hstar_mStar (μ : YoungDiagram) (h : Specht.nOf μ = n + 1) (s t : Specht.Tableau μ) :
    hstar K q n (mStar K q μ h s t) = mStar K q μ h t s := by
  simp only [mStar, hstar_mul, hstar_hstar, hstar_xComp, mul_assoc]

/-- The standard Murphy elements of the shapes in `P`. -/
noncomputable def spanMurphy (P : PartOf (n + 1) → Prop) :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ (ν : PartOf (n + 1)) (u v : Specht.Tableau ν.1),
    P ν ∧ IsStandard u ∧ IsStandard v ∧ y = mStar K q ν.1 ν.2 u v}

theorem spanMurphy_mono {P Q : PartOf (n + 1) → Prop} (hPQ : ∀ ν, P ν → Q ν) :
    spanMurphy K q P ≤ spanMurphy K q Q := by
  refine Submodule.span_mono ?_
  rintro y ⟨ν, u, v, hP, hu, hv, rfl⟩
  exact ⟨ν, u, v, hPQ ν hP, hu, hv, rfl⟩

/-- The standard pairs of one shape. -/
noncomputable def spanPairs (μ : YoungDiagram) (h : Specht.nOf μ = n + 1) :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ u v : Specht.Tableau μ, IsStandard u ∧ IsStandard v ∧
    y = mStar K q μ h u v}

/-- The two-sided span of the `x_ν` with `ν` lex-greater than `μ`. -/
noncomputable def idealAbove (μ : PartOf (n + 1)) :
    Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  Submodule.span K {y | ∃ ν : PartOf (n + 1), lexGtOn (n + 1) ν μ ∧
    ∃ X Y : QOU.Hecke.IwahoriHecke K q n, y = X * xComp K q (rowComp ν.1 ν.2) * Y}

theorem idealAbove_mul_mem (μ : PartOf (n + 1)) (a b : QOU.Hecke.IwahoriHecke K q n)
    {y : QOU.Hecke.IwahoriHecke K q n} (hy : y ∈ idealAbove K q μ) :
    a * y * b ∈ idealAbove K q μ := by
  induction hy using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨ν, hν, X, Y, rfl⟩ := hy
      exact Submodule.subset_span ⟨ν, hν, a * X, Y * b, by noncomm_ring⟩
  | zero => simp
  | add x y _ _ hx hy => rw [mul_add, add_mul]; exact add_mem hx hy
  | smul r x _ hx => rw [mul_smul_comm, smul_mul_assoc]; exact Submodule.smul_mem _ _ hx

theorem hstar_mem_idealAbove (μ : PartOf (n + 1)) {y : QOU.Hecke.IwahoriHecke K q n}
    (hy : y ∈ idealAbove K q μ) : hstar K q n y ∈ idealAbove K q μ := by
  induction hy using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨ν, hν, X, Y, rfl⟩ := hy
      refine Submodule.subset_span ⟨ν, hν, hstar K q n Y, hstar K q n X, ?_⟩
      rw [hstar_mul, hstar_mul, hstar_xComp, mul_assoc]
  | zero => rw [hstar_zero]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [hstar_add]; exact add_mem hx hy
  | smul r x _ hx => rw [hstar_smul]; exact Submodule.smul_mem _ _ hx

/-! ### 3. The Garnir hypothesis -/

/-- **The Garnir composition is a reordering of the Garnir shape's rows.** -/
def GarnirMatch (n : ℕ) : Prop :=
  ∀ (μ : YoungDiagram) (h : Specht.nOf μ = n + 1) (i j : ℕ) (hg : (i + 1, j) ∈ μ),
    Nonempty (BlockMatch (garnirComposition h i j)
      (rowComp (QOU.BraidKnot.GarnirShape.garnirShape μ i j)
        ((QOU.BraidKnot.GarnirShapeCard.card_garnirShape hg).trans h)))

/-! ### 4. The two-sided step at one shape -/

section Step

variable [Invertible q]

/-- The Garnir terms fall in `idealAbove`. -/
theorem garnir_mem_idealAbove (hG : GarnirMatch n) (μ : PartOf (n + 1)) (i j : ℕ)
    (hg : (i + 1, j) ∈ μ.1) (X Y : QOU.Hecke.IwahoriHecke K q n) :
    X * xComp K q (garnirComposition μ.2 i j) * Y ∈ idealAbove K q μ := by
  obtain ⟨m⟩ := hG μ.1 μ.2 i j hg
  obtain ⟨a', b', he⟩ := QOU.BraidKnot.CompositionIdeal.exists_xComp_swap K q m X Y
  rw [he]
  refine Submodule.subset_span ⟨⟨QOU.BraidKnot.GarnirShape.garnirShape μ.1 i j,
    (QOU.BraidKnot.GarnirShapeCard.card_garnirShape hg).trans μ.2⟩,
    QOU.BraidKnot.GarnirShape.garnirShape_lexGt hg, a', b', rfl⟩

/-- The inner step at `μ`, with `N = idealAbove μ`. -/
theorem xComp_mul_Tw_mem (hG : GarnirMatch n) (μ : PartOf (n + 1))
    {t : Specht.Tableau μ.1} (ht : IsRowStandard t) :
    xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 t)
      ∈ spanStd K q μ.2 ⊔ idealAbove K q μ :=
  xComp_mul_Tw_mem_spanStd_sup K q μ.2 (idealAbove K q μ)
    (fun i j hg _ X Y => by convert garnir_mem_idealAbove K q hG μ i j hg X Y) ht

/-- **Left half.** `T_{d(s)}* x_λ T_{d(u)}` for `s` row standard and `u` standard. -/
theorem left_mem (hG : GarnirMatch n) (μ : PartOf (n + 1))
    {s u : Specht.Tableau μ.1} (hs : IsRowStandard s) (hu : IsStandard u) :
    hstar K q n (Tw K q n (D μ.2 s)) * xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 u)
      ∈ spanPairs K q μ.1 μ.2 ⊔ idealAbove K q μ := by
  -- `Z = T_{d(u)}* (x_λ T_{d(s)})` lies in the span, by the right half
  have hZ : hstar K q n (Tw K q n (D μ.2 u)) * (xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 s))
      ∈ spanPairs K q μ.1 μ.2 ⊔ idealAbove K q μ := by
    refine map_mem_of_mem_span_sup K q
      (LinearMap.mulLeft K (hstar K q n (Tw K q n (D μ.2 u)))) ?_ ?_ (xComp_mul_Tw_mem K q hG μ hs)
    · rintro y ⟨v, hv, rfl⟩
      refine Submodule.mem_sup_left (Submodule.subset_span ⟨u, v, hu, hv, ?_⟩)
      simp only [LinearMap.mulLeft_apply, mStar, mul_assoc]
    · intro y hy
      have := idealAbove_mul_mem K q μ (hstar K q n (Tw K q n (D μ.2 u))) 1 hy
      rw [mul_one] at this
      exact Submodule.mem_sup_right this
  -- apply `*`
  have hstar := map_mem_of_mem_span_sup K q (starLin K q) (S := {y | ∃ u v : Specht.Tableau μ.1,
      IsStandard u ∧ IsStandard v ∧ y = mStar K q μ.1 μ.2 u v})
    (N := idealAbove K q μ) (M := spanPairs K q μ.1 μ.2 ⊔ idealAbove K q μ) ?_ ?_ hZ
  · simpa [starLin, hstar_mul, hstar_hstar, hstar_xComp, mul_assoc] using hstar
  · rintro y ⟨u', v', hu', hv', rfl⟩
    exact Submodule.mem_sup_left (Submodule.subset_span ⟨v', u', hv', hu',
      hstar_mStar K q μ.1 μ.2 u' v'⟩)
  · intro y hy
    exact Submodule.mem_sup_right (hstar_mem_idealAbove K q μ hy)

/-- **Both halves.** `T_{d(s)}* x_λ T_{d(t)}` for `s`, `t` row standard. -/
theorem rowStd_mem (hG : GarnirMatch n) (μ : PartOf (n + 1))
    {s t : Specht.Tableau μ.1} (hs : IsRowStandard s) (ht : IsRowStandard t) :
    hstar K q n (Tw K q n (D μ.2 s)) * xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 t)
      ∈ spanPairs K q μ.1 μ.2 ⊔ idealAbove K q μ := by
  rw [mul_assoc]
  refine map_mem_of_mem_span_sup K q
    (LinearMap.mulLeft K (hstar K q n (Tw K q n (D μ.2 s)))) ?_ ?_ (xComp_mul_Tw_mem K q hG μ ht)
  · rintro y ⟨u, hu, rfl⟩
    simpa only [LinearMap.mulLeft_apply, mul_assoc] using left_mem K q hG μ hs hu
  · intro y hy
    have := idealAbove_mul_mem K q μ (hstar K q n (Tw K q n (D μ.2 s))) 1 hy
    rw [mul_one] at this
    exact Submodule.mem_sup_right this

/-- A left-distinguished `e` is `d(t)` for a row-standard `t`. -/
theorem exists_rowStd_of_isDistinguishedL (μ : PartOf (n + 1)) {e : Perm (Fin (n + 1))}
    (he : IsDistinguishedL (rowComp μ.1 μ.2) e) :
    ∃ t : Specht.Tableau μ.1, IsRowStandard t ∧ D μ.2 t = e := by
  refine ⟨((toFinSucc μ.2).symm e) • refTab μ.1, ?_, ?_⟩
  · rw [← isDistinguishedL_iff_isRowStandard μ.2]
    simpa [D, dOf_smul_refTab] using he
  · simp [D, dOf_smul_refTab]

/-! ### 5. The outer induction -/

/-- **Mathas' Lemma 3.14.** Every `X x_λ Y` lies in the span of the standard Murphy elements
of shapes `ν ⊵_lex λ`. -/
theorem mul_xComp_mul_mem_spanMurphy (hG : GarnirMatch n) (μ : PartOf (n + 1))
    (X Y : QOU.Hecke.IwahoriHecke K q n) :
    X * xComp K q (rowComp μ.1 μ.2) * Y
      ∈ spanMurphy K q (fun ν => ν = μ ∨ lexGtOn (n + 1) ν μ) := by
  induction μ using QOU.BraidKnot.PartitionLexWellFounded.lexGtOn_induction
    generalizing X Y with
  | ih μ IH =>
  -- the ideal above `μ` and the standard pairs of `μ` both lie in the target
  have hN : idealAbove K q μ ≤ spanMurphy K q (fun ν => ν = μ ∨ lexGtOn (n + 1) ν μ) := by
    refine Submodule.span_le.2 ?_
    rintro y ⟨ν, hν, X', Y', rfl⟩
    refine spanMurphy_mono K q ?_ (IH ν hν X' Y')
    rintro ν' (rfl | h')
    · exact Or.inr hν
    · exact Or.inr ((QOU.BraidKnot.PartitionLexWellFounded.instIsTransLexGtOn (n + 1)).trans
        _ _ _ h' hν)
  have hP : spanPairs K q μ.1 μ.2 ≤ spanMurphy K q (fun ν => ν = μ ∨ lexGtOn (n + 1) ν μ) := by
    refine Submodule.span_le.2 ?_
    rintro y ⟨u, v, hu, hv, rfl⟩
    exact Submodule.subset_span ⟨μ, u, v, Or.inl rfl, hu, hv, rfl⟩
  -- Lemma 3.9: `X x_λ Y` is a combination of double-coset terms
  have h39 := QOU.BraidKnot.CompositionDoubleCoset.mul_xComp_mul_mem K q (rowComp μ.1 μ.2) X Y
  refine (Submodule.span_le.2 ?_ : QOU.BraidKnot.CompositionDoubleCoset.spanDoubleCoset K q
    (rowComp μ.1 μ.2) ≤ _) h39
  rintro y ⟨d, e, hd, he, rfl⟩
  obtain ⟨t, ht, rfl⟩ := exists_rowStd_of_isDistinguishedL μ he
  have hd' : IsDistinguishedL (rowComp μ.1 μ.2) d⁻¹ := by
    simpa [IsDistinguishedL] using hd
  obtain ⟨s, hs, hsd⟩ := exists_rowStd_of_isDistinguishedL μ hd'
  have hTd : Tw K q n d = hstar K q n (Tw K q n (D μ.2 s)) := by
    rw [hstar_Tw, hsd, inv_inv]
  rw [hTd]
  exact sup_le hP hN (rowStd_mem K q hG μ hs ht)

end Step

/-! ### 6. Spanning: the one-column shape gives every `T_w` -/

/-- The one-column shape `(1^{n+1})`. -/
def column (n : ℕ) : YoungDiagram :=
  YoungDiagram.ofRowLens (List.replicate (n + 1) 1) (List.pairwise_replicate.2 (Or.inr le_rfl))

theorem rowLens_column (n : ℕ) : (column n).rowLens = List.replicate (n + 1) 1 :=
  YoungDiagram.rowLens_ofRowLens_eq_self fun x hx => by
    rw [List.eq_of_mem_replicate hx]; exact Nat.one_pos

theorem nOf_column (n : ℕ) : Specht.nOf (column n) = n + 1 := by
  rw [← rowLens_sum, rowLens_column, List.sum_replicate, smul_eq_mul, mul_one]

/-- The one-column shape, as a shape of size `n + 1`. -/
def columnPart (n : ℕ) : PartOf (n + 1) := ⟨column n, nOf_column n⟩

/-- The row composition of the one-column shape is `(1, …, 1)`. -/
theorem rowComp_column : rowComp (column n) (nOf_column n) = Composition.ones (n + 1) :=
  Composition.ext (by rw [rowComp_blocks, rowLens_column, Composition.ones_blocks])

/-- **`x_{(1^{n+1})} = 1`**: every block has one element, so the Young subgroup is trivial. -/
theorem xComp_column : xComp K q (rowComp (column n) (nOf_column n)) = 1 := by
  have hmem : ∀ σ : Perm (Fin (n + 1)),
      σ ∈ youngOfComp (rowComp (column n) (nOf_column n)) ↔ σ = 1 := by
    intro σ
    rw [rowComp_column]
    refine ⟨fun hσ => ?_, fun h => h ▸ one_mem _⟩
    rw [mem_youngOfComp] at hσ
    -- the index of `(1, …, 1)` is the identity
    have hidx : ∀ X : Fin (n + 1), ((Composition.ones (n + 1)).index X : ℕ) = X := by
      intro X
      have h1 := (Composition.ones (n + 1)).sizeUpTo_index_le X
      have h2 := (Composition.ones (n + 1)).lt_sizeUpTo_index_succ X
      rw [Composition.ones_sizeUpTo] at h1 h2
      rw [Fin.val_succ] at h2
      have := X.2
      omega
    refine Equiv.ext fun l => ?_
    have h := congrArg Fin.val (hσ (σ l))
    rw [hidx, hidx] at h
    simp only [Equiv.Perm.coe_one, id_eq]
    have : σ.symm (σ l) = l := σ.symm_apply_apply l
    rw [this] at h
    exact (Fin.ext h).symm
  unfold xComp QOU.BraidKnot.HeckeMurphy.murphySum
  have hset : (Finset.univ.filter fun w : Perm (Fin (n + 1)) =>
      w ∈ youngOfComp (rowComp (column n) (nOf_column n))) = {1} := by
    ext w; simp [hmem]
  rw [hset, Finset.sum_singleton, Tw_one]

/-- **The standard Murphy elements span `H_n(q)`**, given the Garnir match: the outer claim at
the one-column shape covers every `T_w = 1 · x_{(1^{n+1})} · T_w`. -/
theorem spanMurphy_eq_top [Invertible q] (hG : GarnirMatch n) :
    spanMurphy (n := n) K q (fun _ => True) = ⊤ := by
  refine top_le_iff.mp ?_
  have h := (basisTwOfField K q n).span_eq
  rw [coe_basisTwOfField] at h
  rw [← h]
  refine Submodule.span_le.2 ?_
  rintro y ⟨w, rfl⟩
  have hw := mul_xComp_mul_mem_spanMurphy K q hG (columnPart n) 1 (Tw K q n w)
  have hx : xComp K q (rowComp (columnPart n).1 (columnPart n).2) = 1 := xComp_column K q
  rw [hx, one_mul, one_mul] at hw
  exact spanMurphy_mono K q (fun _ _ => trivial) hw

end QOU.BraidKnot.MurphySpanning
