import MathlibExt.LRSymmetry.Defs

/-!
# Branching over a two-block alphabet

A semistandard filling of `ν` by `Fin (n + n)` splits into the cells holding
entries `< n`, which form a Young diagram `κ ≤ ν` filled semistandardly by
`Fin n`, and the skew filling of `ν / κ` by the remaining entries shifted down
by `n`:

`Σ_{T ∈ SSYT_{n+n}(ν)} g(wt₁ T) h(wt₂ T) = Σ_{κ ≤ ν} (Σ_{A ∈ SSYT_n(κ)} g(wt A)) (Σ_{B ∈ SSYT_n(ν/κ)} h(wt B))`.

This is the tableau form of the coproduct `s_ν(x, y) = Σ_{κ ≤ ν} s_κ(x) s_{ν/κ}(y)`
(I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed. (1995), I.5).
The proof is a bijection: `T ↦ (T|_κ, T|_{ν/κ} - n)` with `κ` the cells holding
entries `< n` (a lower set, since `T` is monotone in both coordinates), inverse
to gluing.
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ}

/-- A finite set of cells closed under going up and left (checked on the finite box
    below each cell, so that it is decidable). -/
private def IsLowerFinset (s : Finset (ℕ × ℕ)) : Prop :=
  ∀ a ∈ s, ∀ b ∈ range (a.1 + 1) ×ˢ range (a.2 + 1), b ∈ s

private instance : DecidablePred IsLowerFinset := fun s => by
  unfold IsLowerFinset; infer_instance

private theorem isLowerFinset_iff (s : Finset (ℕ × ℕ)) :
    IsLowerFinset s ↔ IsLowerSet (s : Set (ℕ × ℕ)) := by
  constructor
  · intro h a b hba ha
    exact h a ha b (mem_product.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le hba.1),
      mem_range.mpr (Nat.lt_succ_of_le hba.2)⟩)
  · intro h a ha b hb
    obtain ⟨h1, h2⟩ := mem_product.mp hb
    exact h ⟨Nat.le_of_lt_succ (mem_range.mp h1), Nat.le_of_lt_succ (mem_range.mp h2)⟩ ha

/-- The Young diagrams contained in `ν`. -/
noncomputable def subdiagrams (nu : YoungDiagram) : Finset YoungDiagram :=
  let S : Finset (Finset (ℕ × ℕ)) :=
    nu.cells.powerset.filter IsLowerFinset
  S.attach.image fun s : {s // s ∈ S} =>
    have h : IsLowerFinset s.1 := (mem_filter.mp s.2).2
    ⟨s.1, (isLowerFinset_iff _).mp h⟩

theorem mem_subdiagrams {nu kappa : YoungDiagram} : kappa ∈ subdiagrams nu ↔ kappa ≤ nu := by
  rw [← YoungDiagram.cells_subset_iff]
  unfold subdiagrams
  rw [mem_image]
  constructor
  · rintro ⟨s, _, rfl⟩
    exact mem_powerset.mp (mem_filter.mp s.2).1
  · intro hk
    exact ⟨⟨kappa.cells, mem_filter.mpr ⟨mem_powerset.mpr hk, (isLowerFinset_iff _).mpr kappa.isLowerSet⟩⟩,
      mem_attach _ _, rfl⟩

/-! ## Branching -/

private theorem mem_skewCells_bot' {k : YoungDiagram} {x : ℕ × ℕ} :
    x ∈ skewCells k ⊥ ↔ x ∈ k := by
  simp [skewCells]

private theorem mem_skewCells_iff {k la : YoungDiagram} {x : ℕ × ℕ} :
    x ∈ skewCells k la ↔ x ∈ k ∧ x ∉ la := by
  simp [skewCells]

/-- A semistandard filling of a straight shape is monotone in both coordinates. -/
private theorem ssyt_mono {m : ℕ} {nu : YoungDiagram} {T : Filling m nu ⊥} (hT : IsSSYT T)
    (c d : SkewCell nu ⊥) (h1 : c.1.1 ≤ d.1.1) (h2 : c.1.2 ≤ d.1.2) : T c ≤ T d := by
  have hd := mem_skewCells_bot'.mp d.2
  have hm : (c.1.1, d.1.2) ∈ skewCells nu ⊥ :=
    mem_skewCells_bot'.mpr (nu.up_left_mem (i2 := d.1.1) (j2 := d.1.2) h1 le_rfl hd)
  have a := hT.1 c ⟨_, hm⟩ rfl h2
  rcases eq_or_lt_of_le h1 with h | h
  · have : (⟨_, hm⟩ : SkewCell nu ⊥) = d := Subtype.ext (Prod.ext h rfl)
    rw [← this]; exact a
  · exact a.trans (hT.2 ⟨_, hm⟩ d rfl h).le

/-- A filling extended by `0` to a function on all of `ℕ × ℕ`. -/
private def ext {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la) (x : ℕ × ℕ) : ℕ :=
  if h : x ∈ skewCells nu la then (T ⟨x, h⟩ : ℕ) else 0

private theorem ext_apply {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la)
    (c : SkewCell nu la) : ext T c.1 = (T c : ℕ) := by
  simp [ext, c.2]

private theorem ext_lt {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la) {x : ℕ × ℕ}
    (hx : x ∈ skewCells nu la) : ext T x < m := by
  have := ext_apply T ⟨x, hx⟩
  simp only at this
  rw [this]; exact (T _).2

/-- `wt` as a count of cells of the underlying finset. -/
private theorem wt_eq_card {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la)
    (f : ℕ × ℕ → ℕ) (hf : ∀ c : SkewCell nu la, f c.1 = (T c : ℕ)) (i : Fin m) :
    wt T i = ((skewCells nu la).filter fun x => f x = (i : ℕ)).card := by
  rw [wt, ← card_filter_subtype]
  congr 1
  ext c
  simp [Fin.ext_iff, hf c]

variable {nu : YoungDiagram}

/-- The cells of `T` holding entries `< n` are exactly `κ`. -/
private def IsLow (kappa : YoungDiagram) (T : Filling (n + n) nu ⊥) : Prop :=
  ∀ x, x ∈ kappa ↔ x ∈ nu ∧ ext T x < n

private theorem lowCells_isLowerSet {T : Filling (n + n) nu ⊥} (hT : IsSSYT T) :
    IsLowerSet ((nu.cells.filter fun x => ext T x < n : Finset (ℕ × ℕ)) : Set (ℕ × ℕ)) := by
  intro a b hba ha
  rw [mem_coe, mem_filter, YoungDiagram.mem_cells] at ha ⊢
  have hb : b ∈ nu := nu.isLowerSet hba ha.1
  refine ⟨hb, lt_of_le_of_lt ?_ ha.2⟩
  have ha' : a ∈ skewCells nu ⊥ := mem_skewCells_bot'.mpr ha.1
  have hb' : b ∈ skewCells nu ⊥ := mem_skewCells_bot'.mpr hb
  have := ssyt_mono hT ⟨b, hb'⟩ ⟨a, ha'⟩ hba.1 hba.2
  rw [Fin.le_iff_val_le_val, ← ext_apply, ← ext_apply] at this
  exact this

/-- The subdiagram of entries `< n`. -/
private def kap (T : Filling (n + n) nu ⊥) : YoungDiagram :=
  if hT : IsSSYT T then ⟨nu.cells.filter fun x => ext T x < n, lowCells_isLowerSet hT⟩ else ⊥

private theorem mem_kap {T : Filling (n + n) nu ⊥} (hT : IsSSYT T) (x : ℕ × ℕ) :
    x ∈ kap T ↔ x ∈ nu ∧ ext T x < n := by
  rw [kap, dif_pos hT, ← YoungDiagram.mem_cells]
  simp only [mem_filter, YoungDiagram.mem_cells]

private theorem isLow_kap {T : Filling (n + n) nu ⊥} (hT : IsSSYT T) : IsLow (kap T) T :=
  mem_kap hT

private theorem le_of_isLow {kappa : YoungDiagram} {T : Filling (n + n) nu ⊥}
    (h : IsLow kappa T) : kappa ≤ nu := by
  rw [← YoungDiagram.cells_subset_iff]
  intro x hx
  rw [YoungDiagram.mem_cells] at hx ⊢
  exact ((h x).mp hx).1

/-- Restriction to `κ`. -/
private def resA (kappa : YoungDiagram) (T : Filling (n + n) nu ⊥) (h : IsLow kappa T) :
    Filling n kappa ⊥ :=
  fun c => ⟨ext T c.1, ((h c.1).mp (mem_skewCells_bot'.mp c.2)).2⟩

/-- Restriction to `ν / κ`, shifted down by `n`. -/
private def resB (kappa : YoungDiagram) (T : Filling (n + n) nu ⊥) (h : IsLow kappa T) :
    Filling n nu kappa :=
  fun c => ⟨ext T c.1 - n, by
    have hc := mem_skewCells_iff.mp c.2
    have h1 := ext_lt T (mem_skewCells_bot'.mpr hc.1)
    have h2 : ¬ ext T c.1 < n := fun h' => hc.2 ((h c.1).mpr ⟨hc.1, h'⟩)
    omega⟩

/-- Gluing a filling of `κ` with a filling of `ν / κ`. -/
private def glue (kappa : YoungDiagram) (A : Filling n kappa ⊥) (B : Filling n nu kappa) :
    Filling (n + n) nu ⊥ :=
  fun c => if h : c.1 ∈ kappa then Fin.castAdd n (A ⟨c.1, mem_skewCells_bot'.mpr h⟩)
    else Fin.natAdd n (B ⟨c.1, mem_skewCells_iff.mpr ⟨mem_skewCells_bot'.mp c.2, h⟩⟩)

private theorem glue_val_lt {kappa : YoungDiagram} (A : Filling n kappa ⊥) (B : Filling n nu kappa)
    (c : SkewCell nu ⊥) : (glue kappa A B c : ℕ) < n ↔ c.1 ∈ kappa := by
  unfold glue
  split_ifs with h
  · simp [h]
  · simp [h]

private theorem isLow_glue {kappa : YoungDiagram} (hle : kappa ≤ nu) (A : Filling n kappa ⊥)
    (B : Filling n nu kappa) : IsLow kappa (glue kappa A B) := by
  intro x
  constructor
  · intro hx
    have hxn : x ∈ nu := (YoungDiagram.cells_subset_iff.mpr hle) ((YoungDiagram.mem_cells _).mpr hx)
    have hx' : x ∈ skewCells nu ⊥ := mem_skewCells_bot'.mpr hxn
    refine ⟨hxn, ?_⟩
    have := ext_apply (glue kappa A B) ⟨x, hx'⟩
    simp only at this
    rw [this, glue_val_lt]; exact hx
  · rintro ⟨hxn, hlt⟩
    have hx' : x ∈ skewCells nu ⊥ := mem_skewCells_bot'.mpr hxn
    have := ext_apply (glue kappa A B) ⟨x, hx'⟩
    simp only at this
    rw [this, glue_val_lt] at hlt; exact hlt


private theorem ext_eq {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la) {x : ℕ × ℕ}
    (hx : x ∈ skewCells nu la) : ext T x = (T ⟨x, hx⟩ : ℕ) := by
  simp [ext, hx]

private theorem glue_isSSYT {kappa : YoungDiagram} {A : Filling n kappa ⊥}
    {B : Filling n nu kappa} (hA : IsSSYT A) (hB : IsSSYT B) : IsSSYT (glue kappa A B) := by
  constructor
  · intro c d hrow hcol
    unfold glue
    split_ifs with hc hd hd
    · exact hA.1 _ _ hrow hcol
    · rw [Fin.le_iff_val_le_val, Fin.coe_castAdd, Fin.coe_natAdd]
      have := (A ⟨c.1, mem_skewCells_bot'.mpr hc⟩).2; omega
    · exact absurd (kappa.up_left_mem (i2 := d.1.1) (j2 := d.1.2) (le_of_eq hrow) hcol hd) hc
    · rw [Fin.le_iff_val_le_val, Fin.coe_natAdd, Fin.coe_natAdd]
      have := hB.1 ⟨c.1, mem_skewCells_iff.mpr ⟨mem_skewCells_bot'.mp c.2, hc⟩⟩
        ⟨d.1, mem_skewCells_iff.mpr ⟨mem_skewCells_bot'.mp d.2, hd⟩⟩ hrow hcol
      rw [Fin.le_iff_val_le_val] at this; omega
  · intro c d hcol hrow
    unfold glue
    split_ifs with hc hd hd
    · exact hA.2 _ _ hcol hrow
    · rw [Fin.lt_iff_val_lt_val, Fin.coe_castAdd, Fin.coe_natAdd]
      have := (A ⟨c.1, mem_skewCells_bot'.mpr hc⟩).2; omega
    · exact absurd (kappa.up_left_mem (i2 := d.1.1) (j2 := d.1.2) hrow.le (le_of_eq hcol) hd) hc
    · rw [Fin.lt_iff_val_lt_val, Fin.coe_natAdd, Fin.coe_natAdd]
      have := hB.2 ⟨c.1, mem_skewCells_iff.mpr ⟨mem_skewCells_bot'.mp c.2, hc⟩⟩
        ⟨d.1, mem_skewCells_iff.mpr ⟨mem_skewCells_bot'.mp d.2, hd⟩⟩ hcol hrow
      rw [Fin.lt_iff_val_lt_val] at this; omega

private theorem resA_isSSYT {kappa : YoungDiagram} {T : Filling (n + n) nu ⊥} (hT : IsSSYT T)
    (h : IsLow kappa T) : IsSSYT (resA kappa T h) := by
  have hmem : ∀ c : SkewCell kappa ⊥, c.1 ∈ skewCells nu ⊥ := fun c =>
    mem_skewCells_bot'.mpr ((h c.1).mp (mem_skewCells_bot'.mp c.2)).1
  constructor
  · intro c d hrow hcol
    rw [Fin.le_iff_val_le_val]
    show ext T c.1 ≤ ext T d.1
    rw [ext_eq T (hmem c), ext_eq T (hmem d)]
    exact hT.1 _ _ hrow hcol
  · intro c d hcol hrow
    rw [Fin.lt_iff_val_lt_val]
    show ext T c.1 < ext T d.1
    rw [ext_eq T (hmem c), ext_eq T (hmem d)]
    exact hT.2 _ _ hcol hrow

private theorem resB_isSSYT {kappa : YoungDiagram} {T : Filling (n + n) nu ⊥} (hT : IsSSYT T)
    (h : IsLow kappa T) : IsSSYT (resB kappa T h) := by
  have hmem : ∀ c : SkewCell nu kappa, c.1 ∈ skewCells nu ⊥ := fun c =>
    mem_skewCells_bot'.mpr (mem_skewCells_iff.mp c.2).1
  have hge : ∀ c : SkewCell nu kappa, n ≤ ext T c.1 := fun c => by
    have hc := mem_skewCells_iff.mp c.2
    by_contra h'
    exact hc.2 ((h c.1).mpr ⟨hc.1, by omega⟩)
  constructor
  · intro c d hrow hcol
    rw [Fin.le_iff_val_le_val]
    show ext T c.1 - n ≤ ext T d.1 - n
    have := hT.1 ⟨_, hmem c⟩ ⟨_, hmem d⟩ hrow hcol
    rw [Fin.le_iff_val_le_val, ← ext_eq T (hmem c), ← ext_eq T (hmem d)] at this
    omega
  · intro c d hcol hrow
    rw [Fin.lt_iff_val_lt_val]
    show ext T c.1 - n < ext T d.1 - n
    have := hT.2 ⟨_, hmem c⟩ ⟨_, hmem d⟩ hcol hrow
    rw [Fin.lt_iff_val_lt_val, ← ext_eq T (hmem c), ← ext_eq T (hmem d)] at this
    have := hge c
    omega

private theorem glue_res {kappa : YoungDiagram} (T : Filling (n + n) nu ⊥) (h : IsLow kappa T) :
    glue kappa (resA kappa T h) (resB kappa T h) = T := by
  funext c
  apply Fin.ext
  unfold glue
  split_ifs with hc
  · rw [Fin.coe_castAdd]; exact ext_apply T c
  · rw [Fin.coe_natAdd]
    show n + (ext T c.1 - n) = T c
    have h1 : ¬ ext T c.1 < n := fun h' => hc ((h c.1).mpr ⟨mem_skewCells_bot'.mp c.2, h'⟩)
    rw [ext_apply] at h1 ⊢
    omega

private theorem resA_glue {kappa : YoungDiagram} (A : Filling n kappa ⊥) (B : Filling n nu kappa)
    (h : IsLow kappa (glue kappa A B)) : resA kappa (glue kappa A B) h = A := by
  funext c
  apply Fin.ext
  have hc := mem_skewCells_bot'.mp c.2
  have hcn : c.1 ∈ skewCells nu ⊥ := mem_skewCells_bot'.mpr ((h c.1).mp hc).1
  show ext _ c.1 = _
  rw [ext_eq _ hcn]
  unfold glue
  rw [dif_pos hc, Fin.coe_castAdd]

private theorem resB_glue {kappa : YoungDiagram} (A : Filling n kappa ⊥) (B : Filling n nu kappa)
    (h : IsLow kappa (glue kappa A B)) : resB kappa (glue kappa A B) h = B := by
  funext c
  apply Fin.ext
  have hc := mem_skewCells_iff.mp c.2
  have hcn : c.1 ∈ skewCells nu ⊥ := mem_skewCells_bot'.mpr hc.1
  show ext _ c.1 - n = _
  rw [ext_eq _ hcn]
  unfold glue
  rw [dif_neg hc.2, Fin.coe_natAdd]
  exact Nat.add_sub_cancel_left _ _

private theorem wt_resA {kappa : YoungDiagram} (T : Filling (n + n) nu ⊥) (h : IsLow kappa T)
    (i : Fin n) : wt (resA kappa T h) i = wt T (Fin.castAdd n i) := by
  rw [wt_eq_card _ (ext T) (fun c => rfl), wt_eq_card T (ext T) (ext_apply T)]
  congr 1
  ext x
  simp only [mem_filter, mem_skewCells_bot', Fin.coe_castAdd]
  constructor
  · rintro ⟨hx, he⟩; exact ⟨((h x).mp hx).1, he⟩
  · rintro ⟨hx, he⟩; exact ⟨(h x).mpr ⟨hx, he ▸ i.2⟩, he⟩

private theorem wt_resB {kappa : YoungDiagram} (T : Filling (n + n) nu ⊥) (h : IsLow kappa T)
    (i : Fin n) : wt (resB kappa T h) i = wt T (Fin.natAdd n i) := by
  rw [wt_eq_card _ (fun x => ext T x - n) (fun c => rfl), wt_eq_card T (ext T) (ext_apply T)]
  congr 1
  ext x
  simp only [mem_filter, mem_skewCells_bot', Fin.coe_natAdd]
  simp only [mem_skewCells_iff]
  have hx := h x
  constructor
  · rintro ⟨⟨hxn, hxk⟩, he⟩
    have : ¬ ext T x < n := fun h' => hxk (hx.mpr ⟨hxn, h'⟩)
    exact ⟨hxn, by omega⟩
  · rintro ⟨hxn, he⟩
    exact ⟨⟨hxn, fun hk => by have := (hx.mp hk).2; omega⟩, by omega⟩


private theorem isLow_of_mem {kappa : YoungDiagram} {T : Filling (n + n) nu ⊥}
    (hT : T ∈ ((univ.filter fun T : Filling (n + n) nu ⊥ => IsSSYT T).filter
      fun T => kap T = kappa)) : IsLow kappa T := by
  obtain ⟨h1, h2⟩ := mem_filter.mp hT
  rw [← h2]; exact isLow_kap (mem_filter.mp h1).2

theorem ssytSum_branch {R : Type*} [CommSemiring R] (nu : YoungDiagram)
    (g h : (Fin n → ℕ) → R) :
    ssytSum (n + n) nu ⊥
        (fun w => g (fun i => w (Fin.castAdd n i)) * h (fun i => w (Fin.natAdd n i))) =
      ∑ kappa ∈ subdiagrams nu, ssytSum n kappa ⊥ g * ssytSum n nu kappa h := by
  unfold ssytSum
  rw [← sum_fiberwise_of_maps_to (s := univ.filter fun T : Filling (n + n) nu ⊥ => IsSSYT T)
    (t := subdiagrams nu) (g := kap)
    (fun T hT => mem_subdiagrams.mpr (le_of_isLow (isLow_kap (mem_filter.mp hT).2)))]
  refine sum_congr rfl fun kappa hk => ?_
  have hle := mem_subdiagrams.mp hk
  rw [sum_mul_sum, ← sum_product']
  refine sum_bij' (fun T hT => (resA kappa T (isLow_of_mem hT), resB kappa T (isLow_of_mem hT)))
    (fun p _ => glue kappa p.1 p.2) ?_ ?_ ?_ ?_ ?_
  · intro T hT
    have hS := (mem_filter.mp (mem_filter.mp hT).1).2
    exact mem_product.mpr ⟨mem_filter.mpr ⟨mem_univ _, resA_isSSYT hS (isLow_of_mem hT)⟩,
      mem_filter.mpr ⟨mem_univ _, resB_isSSYT hS (isLow_of_mem hT)⟩⟩
  · intro p hp
    obtain ⟨hA, hB⟩ := mem_product.mp hp
    have hG := glue_isSSYT (mem_filter.mp hA).2 (mem_filter.mp hB).2
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _, hG⟩, ?_⟩
    apply YoungDiagram.ext
    ext x
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, mem_kap hG]
    exact (isLow_glue hle p.1 p.2 x).symm
  · intro T hT
    exact glue_res T (isLow_of_mem hT)
  · intro p hp
    exact Prod.ext (resA_glue _ _ (isLow_glue hle _ _)) (resB_glue _ _ (isLow_glue hle _ _))
  · intro T hT
    simp only
    congr 2
    · funext i; exact (wt_resA T (isLow_of_mem hT) i).symm
    · funext i; exact (wt_resB T (isLow_of_mem hT) i).symm

end LittlewoodRichardson
