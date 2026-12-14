import BraidKnotOctonion.MurphySpanning
import BraidKnotOctonion.NumSYTBridge
import Mathlib.RingTheory.FiniteType

/-!
# The Murphy basis of `H_n(q)`

Bean `qou-4lft` and bean `qou-phir`, step 3 of the plan on issue #13014.

> **Theorem (Murphy; Mathas 3.20, (C1)).** Over any commutative ring `K` with `q` invertible,
> the elements `m_{st} = T_{d(s)}* · x_λ · T_{d(t)}`, for `λ` a partition of `n + 1` and `s`, `t`
> standard `λ`-tableaux, form a `K`-basis of `H_n(q)`.

Spanning is `MurphySpanning.spanMurphy_eq_top`. What this file adds:

1. **Reindexing.** The family is indexed by `HeckeMurphyYoung.MurphyIndex (n + 1)`, the type
   `basisOfSpanning` expects. Every standard tableau comes from a standard Young tableau
   (`tableauToSYT`, `sytToTableau_tableauToSYT`), and every shape from a partition, so the
   reindexed family has the same span.
2. **Independence, ring first.** `MurphyIndex (n + 1)` has `(n + 1)!` elements
   (`murphyIndexEquivPerm`, the Robinson–Schensted correspondence), as many as the `T_w` basis.
   So the coefficient map `K^{MurphyIndex} → H` is a surjection between free modules of the same
   finite rank, and a surjective endomorphism of a finitely generated module over a commutative
   ring is injective (`OrzechProperty`, Vasconcelos). Over a field the same family also gives
   `HeckeMurphyYoung.basisOfSpanning` (`murphyBasisOfField`).

-- Ref: [mathas1999] Mathas (1999), Theorem 3.20, p. 35; [murphy1995] Murphy (1995)
-/

namespace QOU.BraidKnot.MurphyBasis

open scoped Classical

open Equiv
open QOU.Hecke.TwBasis
open QOU.BraidKnot.RowStandardTableau QOU.BraidKnot.SpechtStandardBasis
open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex murphyIndexEquivPerm)
open QOU.BraidKnot.MurphySpanning (mStar spanMurphy spanMurphy_eq_top)

variable {μ : YoungDiagram}

/-! ### 1. A standard tableau is a standard Young tableau -/

/-- **The standard Young tableau of a standard tableau**: the entry of a cell is its label. -/
noncomputable def tableauToSYT (u : Specht.Tableau μ) (hu : IsStandard u) :
    StandardYoungTableau μ where
  entry i j := if h : (i, j) ∈ μ then (u.symm ⟨(i, j), (YoungDiagram.mem_cells _).2 h⟩ : ℕ) else 0
  lt_card i j h := by rw [dif_pos h]; exact (u.symm _).2
  zero_off i j h := dif_neg h
  inj_on i j i' j' h h' he := by
    rw [dif_pos h, dif_pos h'] at he
    have := u.symm.injective (Fin.ext he)
    simp only [Subtype.mk.injEq, Prod.mk.injEq] at this
    exact this
  row_strict i j h := by
    have h0 : (i, j) ∈ μ := μ.up_left_mem le_rfl (by omega) h
    rw [dif_pos h0, dif_pos h]
    refine Fin.lt_iff_val_lt_val.1 (hu.1 _ _ ?_ ?_)
    · simp [Specht.rowPattern]
    · simp [Specht.colPattern]
  col_strict i j h := by
    have h0 : (i, j) ∈ μ := μ.up_left_mem (by omega) le_rfl h
    rw [dif_pos h0, dif_pos h]
    refine Fin.lt_iff_val_lt_val.1 (hu.2 _ _ ?_ ?_)
    · simp [Specht.colPattern]
    · simp [Specht.rowPattern]

theorem sytToTableau_tableauToSYT (u : Specht.Tableau μ) (hu : IsStandard u) :
    sytToTableau (tableauToSYT u hu) = u := by
  refine Equiv.ext fun l => ?_
  rw [sytToTableau, Equiv.symm_apply_eq]
  refine Fin.ext ?_
  show (l : ℕ) = (tableauToSYT u hu).entry (u l : ℕ × ℕ).1 (u l : ℕ × ℕ).2
  have hmem : ((u l : ℕ × ℕ).1, (u l : ℕ × ℕ).2) ∈ μ := (YoungDiagram.mem_cells _).1 (u l).2
  simp only [tableauToSYT, dif_pos hmem]
  congr 1
  rw [eq_comm, Equiv.symm_apply_eq]

/-! ### 2. The reindexed family spans -/

variable {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-- **The Murphy family on `MurphyIndex`**: `m_{st}` for a partition and a pair of standard Young
tableaux of its shape. -/
noncomputable def murphyStarFamily (x : MurphyIndex (n + 1)) : QOU.Hecke.IwahoriHecke K q n :=
  mStar K q (QOU.Mathlib.partitionShape x.1) (QOU.Mathlib.partitionShape_card x.1)
    (sytToTableau (toBraidKnotSYT x.2.1)) (sytToTableau (toBraidKnotSYT x.2.2))

theorem spanMurphy_le_span_range :
    spanMurphy (n := n) K q (fun _ => True)
      ≤ Submodule.span K (Set.range (murphyStarFamily K q)) := by
  refine Submodule.span_le.2 ?_
  rintro y ⟨⟨ν, hν⟩, u, v, -, hu, hv, rfl⟩
  obtain ⟨p, rfl⟩ := QOU.Mathlib.exists_partitionShape_eq ν hν
  refine Submodule.subset_span ⟨⟨p, (sytEquiv _ (tableauToSYT u hu),
    sytEquiv _ (tableauToSYT v hv))⟩, ?_⟩
  have e1 : toBraidKnotSYT (sytEquiv _ (tableauToSYT u hu)) = tableauToSYT u hu :=
    (sytEquiv _).symm_apply_apply _
  have e2 : toBraidKnotSYT (sytEquiv _ (tableauToSYT v hv)) = tableauToSYT v hv :=
    (sytEquiv _).symm_apply_apply _
  simp only [murphyStarFamily, e1, e2, sytToTableau_tableauToSYT]

/-- **The Murphy family spans `H_n(q)`.** -/
theorem top_le_span_murphyStarFamily [Invertible q] :
    ⊤ ≤ Submodule.span K (Set.range (murphyStarFamily (n := n) K q)) := by
  rw [← spanMurphy_eq_top K q]
  exact spanMurphy_le_span_range K q

/-! ### 3. Independence over any commutative ring -/

/-- **The Murphy family is linearly independent**, over any commutative ring with `q`
invertible. Its coefficient map is surjective, and it becomes an endomorphism of a finite free
module once the target is identified with `K^{S_{n+1}}` (the `T_w` basis) and `S_{n+1}` with
`MurphyIndex (n + 1)` (Robinson–Schensted); surjective endomorphisms of such modules are
injective. -/
theorem linearIndependent_murphyStarFamily [Invertible q] :
    LinearIndependent K (murphyStarFamily (n := n) K q) := by
  set L := Finsupp.linearCombination K (murphyStarFamily (n := n) K q)
  have hL : Function.Surjective L := by
    rw [← LinearMap.range_eq_top, Finsupp.range_linearCombination]
    exact top_le_iff.1 (top_le_span_murphyStarFamily K q)
  let e := (basisTwOfField K q n).repr
  let g : (MurphyIndex (n + 1) →₀ K) ≃ₗ[K] (Equiv.Perm (Fin (n + 1)) →₀ K) :=
    Finsupp.domLCongr (murphyIndexEquivPerm (n + 1))
  let f : (MurphyIndex (n + 1) →₀ K) →ₗ[K] (MurphyIndex (n + 1) →₀ K) :=
    g.symm.toLinearMap ∘ₗ e.toLinearMap ∘ₗ L
  have hf : Function.Surjective f :=
    g.symm.surjective.comp (e.surjective.comp hL)
  have hfi := OrzechProperty.injective_of_surjective_endomorphism f hf
  have hLi : Function.Injective L := by
    intro a b hab
    exact hfi (by simp only [f, LinearMap.coe_comp, Function.comp_apply, hab])
  exact hLi

/-- **The Murphy basis of `H_n(q)`**, over any commutative ring with `q` invertible. -/
noncomputable def murphyBasis [Invertible q] :
    Module.Basis (MurphyIndex (n + 1)) K (QOU.Hecke.IwahoriHecke K q n) :=
  Module.Basis.mk (linearIndependent_murphyStarFamily K q) (top_le_span_murphyStarFamily K q)

@[simp] theorem murphyBasis_apply [Invertible q] (x : MurphyIndex (n + 1)) :
    murphyBasis (n := n) K q x = murphyStarFamily K q x :=
  Module.Basis.mk_apply _ _ _

/-- **`basisOfSpanning` discharged.** Over a field with `q ≠ 0`, the spanning hypothesis of
`HeckeMurphyYoung.basisOfSpanning` holds for the Murphy family. -/
noncomputable def murphyBasisOfField (F : Type*) [Field F] (q : F) (hq : q ≠ 0) :
    Module.Basis (MurphyIndex (n + 1)) F (QOU.Hecke.IwahoriHecke F q n) :=
  haveI := invertibleOfNonzero hq
  QOU.BraidKnot.HeckeMurphyYoung.basisOfSpanning F q n (murphyStarFamily F q)
    (top_le_span_murphyStarFamily F q)

end QOU.BraidKnot.MurphyBasis
