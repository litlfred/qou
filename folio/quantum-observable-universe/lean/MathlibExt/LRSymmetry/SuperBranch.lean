import MathlibExt.LRSymmetry.Branching
import MathlibExt.LRSymmetry.SuperDefs

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Branching of super tableaux, and transposition

A super filling of `ν` over a two-block alphabet splits into the cells holding the
first block (a Young diagram `κ ≤ ν`) and the skew filling of `ν / κ` by the second
block. A filling all of whose letters are odd is the transpose of a semistandard
filling of the transposed shape.

* `superSum_even` — with every letter even, super = semistandard.
* `superSum_odd` — with every letter odd, `T ↦ (c ↦ T (c.swap))` is a
  weight-preserving bijection onto semistandard fillings of `ν' / λ'`.
* `superSum_branch` — for any parity `ε` on `Fin (n + n)`, the cells holding
  letters `< n` form a Young diagram `κ ≤ ν` (a super filling of a straight shape
  is weakly monotone in both coordinates); restriction and gluing are inverse
  bijections, as in `ssytSum_branch`.
* `superSum_branch_EO`, `superSum_branch_OE` — the two-block cases.

Ref: Macdonald (1995), I.5 (5.9), I.5 Ex. 23; A. Berele, A. Regev, *Hook Young
diagrams with applications to combinatorics and to representations of Lie
superalgebras*, Adv. Math. 64 (1987) 118–175.
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ}

private theorem sb_mem_bot {k : YoungDiagram} {x : ℕ × ℕ} :
    x ∈ skewCells k ⊥ ↔ x ∈ k := by
  simp [skewCells]

private theorem sb_mem_skew {k la : YoungDiagram} {x : ℕ × ℕ} :
    x ∈ skewCells k la ↔ x ∈ k ∧ x ∉ la := by
  simp [skewCells]

/-! ## All letters even -/

/-- With every letter even, a super filling is a semistandard filling. -/
theorem isSuper_allEven_iff {N : ℕ} {nu la : YoungDiagram} (T : Filling N nu la) :
    IsSuper (fun _ => false) T ↔ IsSSYT T := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun c d hr hc => ?_, fun c d hc hr => ?_⟩
    · rcases eq_or_lt_of_le hc with h | h
      · have : c = d := Subtype.ext (Prod.ext hr h)
        rw [this]
      · exact (h1 c d hr h).1
    · obtain ⟨hle, hne⟩ := h2 c d hc hr
      exact lt_of_le_of_ne hle (fun e => Bool.false_ne_true (hne e))
  · rintro ⟨h1, h2⟩
    exact ⟨fun c d hr hc => ⟨h1 c d hr hc.le, fun _ => rfl⟩,
      fun c d hc hr => ⟨(h2 c d hc hr).le, fun e => absurd e (h2 c d hc hr).ne⟩⟩

theorem superSum_even {N : ℕ} {R : Type*} [AddCommMonoid R] (nu la : YoungDiagram)
    (f : (Fin N → ℕ) → R) :
    superSum (fun _ : Fin N => false) nu la f = ssytSum N nu la f := by
  unfold superSum ssytSum
  congr 1
  ext T
  simp only [mem_filter, mem_univ, true_and, isSuper_allEven_iff]

/-! ## All letters odd: transposition -/

/-- Transport a filling along the swap of coordinates. -/
private def sbTr {N : ℕ} {nu la mu ka : YoungDiagram}
    (h : ∀ x, x ∈ skewCells mu ka → x.swap ∈ skewCells nu la) (T : Filling N nu la) :
    Filling N mu ka :=
  fun c => T ⟨c.1.swap, h c.1 c.2⟩

private theorem sb_mem_tr {nu la : YoungDiagram} {x : ℕ × ℕ} :
    x ∈ skewCells nu.transpose la.transpose ↔ x.swap ∈ skewCells nu la := by
  obtain ⟨i, j⟩ := x
  simp [skewCells, YoungDiagram.mem_transpose]

private theorem sbTr_isSSYT {N : ℕ} {nu la mu ka : YoungDiagram}
    (h : ∀ x, x ∈ skewCells mu ka → x.swap ∈ skewCells nu la) {T : Filling N nu la}
    (hT : IsSuper (fun _ => true) T) : IsSSYT (sbTr h T) := by
  refine ⟨fun c d hr hc => ?_, fun c d hc hr => ?_⟩
  · rcases eq_or_lt_of_le hc with e | e
    · have : c = d := Subtype.ext (Prod.ext hr e)
      rw [this]
    · exact (hT.2 ⟨c.1.swap, h c.1 c.2⟩ ⟨d.1.swap, h d.1 d.2⟩ hr e).1
  · obtain ⟨hle, hne⟩ := hT.1 ⟨c.1.swap, h c.1 c.2⟩ ⟨d.1.swap, h d.1 d.2⟩ hc hr
    exact lt_of_le_of_ne hle (fun e => Bool.noConfusion (hne e))

private theorem sbTr_isSuper {N : ℕ} {nu la mu ka : YoungDiagram}
    (h : ∀ x, x ∈ skewCells mu ka → x.swap ∈ skewCells nu la) {T : Filling N nu la}
    (hT : IsSSYT T) : IsSuper (fun _ => true) (sbTr h T) := by
  refine ⟨fun c d hr hc => ?_, fun c d hc hr => ?_⟩
  · have := hT.2 ⟨c.1.swap, h c.1 c.2⟩ ⟨d.1.swap, h d.1 d.2⟩ hr hc
    exact ⟨this.le, fun e => absurd e this.ne⟩
  · exact ⟨hT.1 ⟨c.1.swap, h c.1 c.2⟩ ⟨d.1.swap, h d.1 d.2⟩ hc hr.le, fun _ => rfl⟩

private theorem sbTr_wt {N : ℕ} {nu la mu ka : YoungDiagram}
    (h : ∀ x, x ∈ skewCells mu ka → x.swap ∈ skewCells nu la)
    (h' : ∀ x, x ∈ skewCells nu la → x.swap ∈ skewCells mu ka) (T : Filling N nu la) :
    wt (sbTr h T) = wt T := by
  funext i
  unfold wt
  refine card_bij' (fun c _ => ⟨c.1.swap, h c.1 c.2⟩) (fun c _ => ⟨c.1.swap, h' c.1 c.2⟩)
    ?_ ?_ ?_ ?_
  · intro c hc
    simpa [sbTr] using hc
  · intro c hc
    simpa [sbTr] using hc
  · intro c _; rfl
  · intro c _; rfl

/-- Fillings with every letter odd are transposed semistandard fillings. -/
theorem superSum_odd {R : Type*} [AddCommMonoid R] (nu la : YoungDiagram)
    (f : (Fin n → ℕ) → R) :
    superSum (fun _ : Fin n => true) nu la f = ssytSum n nu.transpose la.transpose f := by
  have hF : ∀ x, x ∈ skewCells nu.transpose la.transpose → x.swap ∈ skewCells nu la :=
    fun x hx => sb_mem_tr.mp hx
  have hB : ∀ x, x ∈ skewCells nu la → x.swap ∈ skewCells nu.transpose la.transpose :=
    fun x hx => sb_mem_tr.mpr (by simpa using hx)
  unfold superSum ssytSum
  refine sum_bij' (fun T _ => sbTr hF T) (fun T _ => sbTr hB T) ?_ ?_ ?_ ?_ ?_
  · intro T hT
    exact mem_filter.mpr ⟨mem_univ _, sbTr_isSSYT hF (mem_filter.mp hT).2⟩
  · intro T hT
    exact mem_filter.mpr ⟨mem_univ _, sbTr_isSuper hB (mem_filter.mp hT).2⟩
  · intro T _; rfl
  · intro T _; rfl
  · intro T _
    rw [sbTr_wt hF hB T]

/-! ## Branching for an arbitrary parity -/

/-- A filling extended by `0` to a function on all of `ℕ × ℕ`. -/
private def sbExt {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la) (x : ℕ × ℕ) : ℕ :=
  if h : x ∈ skewCells nu la then (T ⟨x, h⟩ : ℕ) else 0

private theorem sbExt_apply {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la)
    (c : SkewCell nu la) : sbExt T c.1 = (T c : ℕ) := by
  simp [sbExt, c.2]

private theorem sbExt_eq {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la) {x : ℕ × ℕ}
    (hx : x ∈ skewCells nu la) : sbExt T x = (T ⟨x, hx⟩ : ℕ) := by
  simp [sbExt, hx]

private theorem sbExt_lt {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la) {x : ℕ × ℕ}
    (hx : x ∈ skewCells nu la) : sbExt T x < m := by
  rw [sbExt_eq T hx]; exact (T _).2

private theorem sb_wt_eq_card {m : ℕ} {nu la : YoungDiagram} (T : Filling m nu la)
    (f : ℕ × ℕ → ℕ) (hf : ∀ c : SkewCell nu la, f c.1 = (T c : ℕ)) (i : Fin m) :
    wt T i = ((skewCells nu la).filter fun x => f x = (i : ℕ)).card := by
  rw [wt, ← card_filter_subtype]
  congr 1
  ext c
  simp [Fin.ext_iff, hf c]

/-- A super filling of a straight shape is weakly monotone in both coordinates. -/
private theorem sb_super_mono {m : ℕ} {ε : Fin m → Bool} {nu : YoungDiagram}
    {T : Filling m nu ⊥} (hT : IsSuper ε T)
    (c d : SkewCell nu ⊥) (h1 : c.1.1 ≤ d.1.1) (h2 : c.1.2 ≤ d.1.2) : T c ≤ T d := by
  have hd := sb_mem_bot.mp d.2
  have hm : (c.1.1, d.1.2) ∈ skewCells nu ⊥ :=
    sb_mem_bot.mpr (nu.up_left_mem (i2 := d.1.1) (j2 := d.1.2) h1 le_rfl hd)
  have a : T c ≤ T ⟨_, hm⟩ := by
    rcases eq_or_lt_of_le h2 with h | h
    · have : c = ⟨_, hm⟩ := Subtype.ext (Prod.ext rfl h)
      rw [← this]
    · exact (hT.1 c ⟨_, hm⟩ rfl h).1
  have b : T ⟨_, hm⟩ ≤ T d := by
    rcases eq_or_lt_of_le h1 with h | h
    · have : (⟨_, hm⟩ : SkewCell nu ⊥) = d := Subtype.ext (Prod.ext h rfl)
      rw [this]
    · exact (hT.2 ⟨_, hm⟩ d rfl h).1
  exact a.trans b

variable {nu : YoungDiagram}

/-- The cells of `T` holding entries `< n` are exactly `κ`. -/
private def SbLow (kappa : YoungDiagram) (T : Filling (n + n) nu ⊥) : Prop :=
  ∀ x, x ∈ kappa ↔ x ∈ nu ∧ sbExt T x < n

private theorem sb_lowCells_isLowerSet {ε : Fin (n + n) → Bool} {T : Filling (n + n) nu ⊥}
    (hT : IsSuper ε T) :
    IsLowerSet ((nu.cells.filter fun x => sbExt T x < n : Finset (ℕ × ℕ)) : Set (ℕ × ℕ)) := by
  intro a b hba ha
  rw [mem_coe, mem_filter, YoungDiagram.mem_cells] at ha ⊢
  have hb : b ∈ nu := nu.isLowerSet hba ha.1
  refine ⟨hb, lt_of_le_of_lt ?_ ha.2⟩
  have ha' : a ∈ skewCells nu ⊥ := sb_mem_bot.mpr ha.1
  have hb' : b ∈ skewCells nu ⊥ := sb_mem_bot.mpr hb
  have := sb_super_mono hT ⟨b, hb'⟩ ⟨a, ha'⟩ hba.1 hba.2
  rw [Fin.le_iff_val_le_val, ← sbExt_apply, ← sbExt_apply] at this
  exact this

/-- The subdiagram of entries `< n`. -/
private def sbKap (ε : Fin (n + n) → Bool) (T : Filling (n + n) nu ⊥) : YoungDiagram :=
  if hT : IsSuper ε T then ⟨nu.cells.filter fun x => sbExt T x < n, sb_lowCells_isLowerSet hT⟩
  else ⊥

private theorem sb_mem_kap {ε : Fin (n + n) → Bool} {T : Filling (n + n) nu ⊥}
    (hT : IsSuper ε T) (x : ℕ × ℕ) : x ∈ sbKap ε T ↔ x ∈ nu ∧ sbExt T x < n := by
  rw [sbKap, dif_pos hT, ← YoungDiagram.mem_cells]
  simp only [mem_filter, YoungDiagram.mem_cells]

private theorem sb_le_of_low {kappa : YoungDiagram} {T : Filling (n + n) nu ⊥}
    (h : SbLow kappa T) : kappa ≤ nu := by
  rw [← YoungDiagram.cells_subset_iff]
  intro x hx
  rw [YoungDiagram.mem_cells] at hx ⊢
  exact ((h x).mp hx).1

/-- Restriction to `κ`. -/
private def sbResA (kappa : YoungDiagram) (T : Filling (n + n) nu ⊥) (h : SbLow kappa T) :
    Filling n kappa ⊥ :=
  fun c => ⟨sbExt T c.1, ((h c.1).mp (sb_mem_bot.mp c.2)).2⟩

/-- Restriction to `ν / κ`, shifted down by `n`. -/
private def sbResB (kappa : YoungDiagram) (T : Filling (n + n) nu ⊥) (h : SbLow kappa T) :
    Filling n nu kappa :=
  fun c => ⟨sbExt T c.1 - n, by
    have hc := sb_mem_skew.mp c.2
    have h1 := sbExt_lt T (sb_mem_bot.mpr hc.1)
    have h2 : ¬ sbExt T c.1 < n := fun h' => hc.2 ((h c.1).mpr ⟨hc.1, h'⟩)
    omega⟩

/-- Gluing a filling of `κ` with a filling of `ν / κ`. -/
private def sbGlue (kappa : YoungDiagram) (A : Filling n kappa ⊥) (B : Filling n nu kappa) :
    Filling (n + n) nu ⊥ :=
  fun c => if h : c.1 ∈ kappa then Fin.castAdd n (A ⟨c.1, sb_mem_bot.mpr h⟩)
    else Fin.natAdd n (B ⟨c.1, sb_mem_skew.mpr ⟨sb_mem_bot.mp c.2, h⟩⟩)

private theorem sbGlue_val_lt {kappa : YoungDiagram} (A : Filling n kappa ⊥)
    (B : Filling n nu kappa) (c : SkewCell nu ⊥) :
    (sbGlue kappa A B c : ℕ) < n ↔ c.1 ∈ kappa := by
  unfold sbGlue
  split_ifs with h
  · simp [h]
  · simp [h]

private theorem sbLow_glue {kappa : YoungDiagram} (hle : kappa ≤ nu) (A : Filling n kappa ⊥)
    (B : Filling n nu kappa) : SbLow kappa (sbGlue kappa A B) := by
  intro x
  constructor
  · intro hx
    have hxn : x ∈ nu :=
      (YoungDiagram.cells_subset_iff.mpr hle) ((YoungDiagram.mem_cells _).mpr hx)
    have hx' : x ∈ skewCells nu ⊥ := sb_mem_bot.mpr hxn
    refine ⟨hxn, ?_⟩
    rw [sbExt_eq _ hx', sbGlue_val_lt]; exact hx
  · rintro ⟨hxn, hlt⟩
    have hx' : x ∈ skewCells nu ⊥ := sb_mem_bot.mpr hxn
    rw [sbExt_eq _ hx', sbGlue_val_lt] at hlt; exact hlt

private theorem sb_cast_lt_nat (a b : Fin n) : Fin.castAdd n a < Fin.natAdd n b := by
  rw [Fin.lt_iff_val_lt_val, Fin.coe_castAdd, Fin.coe_natAdd]
  have := a.2; omega

private theorem sb_castAdd_inj {a b : Fin n} (e : Fin.castAdd n a = Fin.castAdd n b) : a = b :=
  Fin.ext (by have := congrArg Fin.val e; simpa using this)

private theorem sb_natAdd_inj {a b : Fin n} (e : Fin.natAdd n a = Fin.natAdd n b) : a = b :=
  Fin.ext (by have := congrArg Fin.val e; simpa using this)

private theorem sb_castAdd_le {a b : Fin n} (e : Fin.castAdd n a ≤ Fin.castAdd n b) : a ≤ b := by
  rw [Fin.le_iff_val_le_val] at e ⊢; simpa using e

private theorem sb_natAdd_le {a b : Fin n} (e : Fin.natAdd n a ≤ Fin.natAdd n b) : a ≤ b := by
  rw [Fin.le_iff_val_le_val] at e ⊢; simpa using e

private theorem sb_castAdd_le' {a b : Fin n} (e : a ≤ b) : Fin.castAdd n a ≤ Fin.castAdd n b := by
  rw [Fin.le_iff_val_le_val] at e ⊢; simpa using e

private theorem sb_natAdd_le' {a b : Fin n} (e : a ≤ b) : Fin.natAdd n a ≤ Fin.natAdd n b := by
  rw [Fin.le_iff_val_le_val] at e ⊢; simpa using e

/-- One clause of `IsSuper` for the glued filling, with the parity bit `p`. -/
private theorem sbGlue_clause {ε : Fin (n + n) → Bool} (p : Bool) {kappa : YoungDiagram}
    {A : Filling n kappa ⊥} {B : Filling n nu kappa} (c d : SkewCell nu ⊥)
    (hcd : d.1 ∈ kappa → c.1 ∈ kappa)
    (hA : ∀ (hc : c.1 ∈ kappa) (hd : d.1 ∈ kappa),
      A ⟨c.1, sb_mem_bot.mpr hc⟩ ≤ A ⟨d.1, sb_mem_bot.mpr hd⟩ ∧
        (A ⟨c.1, sb_mem_bot.mpr hc⟩ = A ⟨d.1, sb_mem_bot.mpr hd⟩ →
          ε (Fin.castAdd n (A ⟨c.1, sb_mem_bot.mpr hc⟩)) = p))
    (hB : ∀ (hc : c.1 ∉ kappa) (hd : d.1 ∉ kappa),
      B ⟨c.1, sb_mem_skew.mpr ⟨sb_mem_bot.mp c.2, hc⟩⟩ ≤
          B ⟨d.1, sb_mem_skew.mpr ⟨sb_mem_bot.mp d.2, hd⟩⟩ ∧
        (B ⟨c.1, sb_mem_skew.mpr ⟨sb_mem_bot.mp c.2, hc⟩⟩ =
            B ⟨d.1, sb_mem_skew.mpr ⟨sb_mem_bot.mp d.2, hd⟩⟩ →
          ε (Fin.natAdd n (B ⟨c.1, sb_mem_skew.mpr ⟨sb_mem_bot.mp c.2, hc⟩⟩)) = p)) :
    sbGlue kappa A B c ≤ sbGlue kappa A B d ∧
      (sbGlue kappa A B c = sbGlue kappa A B d → ε (sbGlue kappa A B c) = p) := by
  unfold sbGlue
  split_ifs with hc hd hd
  · obtain ⟨h1, h2⟩ := hA hc hd
    exact ⟨sb_castAdd_le' h1, fun e => h2 (sb_castAdd_inj e)⟩
  · have := sb_cast_lt_nat (A ⟨c.1, sb_mem_bot.mpr hc⟩)
      (B ⟨d.1, sb_mem_skew.mpr ⟨sb_mem_bot.mp d.2, hd⟩⟩)
    exact ⟨this.le, fun e => absurd e this.ne⟩
  · exact absurd (hcd hd) hc
  · obtain ⟨h1, h2⟩ := hB hc hd
    exact ⟨sb_natAdd_le' h1, fun e => h2 (sb_natAdd_inj e)⟩

private theorem sbGlue_isSuper {ε : Fin (n + n) → Bool} {kappa : YoungDiagram}
    {A : Filling n kappa ⊥} {B : Filling n nu kappa}
    (hA : IsSuper (fun i => ε (Fin.castAdd n i)) A)
    (hB : IsSuper (fun i => ε (Fin.natAdd n i)) B) : IsSuper ε (sbGlue kappa A B) := by
  constructor
  · intro c d hrow hcol
    exact sbGlue_clause false c d
      (fun hd => kappa.up_left_mem (i2 := d.1.1) (j2 := d.1.2) (le_of_eq hrow) hcol.le hd)
      (fun _ _ => hA.1 _ _ hrow hcol) (fun _ _ => hB.1 _ _ hrow hcol)
  · intro c d hcol hrow
    exact sbGlue_clause true c d
      (fun hd => kappa.up_left_mem (i2 := d.1.1) (j2 := d.1.2) hrow.le (le_of_eq hcol) hd)
      (fun _ _ => hA.2 _ _ hcol hrow) (fun _ _ => hB.2 _ _ hcol hrow)

private theorem sbResA_cast {kappa : YoungDiagram} {T : Filling (n + n) nu ⊥}
    (h : SbLow kappa T) (c : SkewCell kappa ⊥) :
    Fin.castAdd n (sbResA kappa T h c) =
      T ⟨c.1, sb_mem_bot.mpr ((h c.1).mp (sb_mem_bot.mp c.2)).1⟩ := by
  apply Fin.ext
  rw [Fin.coe_castAdd]
  exact sbExt_eq T _

private theorem sbResB_nat {kappa : YoungDiagram} {T : Filling (n + n) nu ⊥}
    (h : SbLow kappa T) (c : SkewCell nu kappa) :
    Fin.natAdd n (sbResB kappa T h c) =
      T ⟨c.1, sb_mem_bot.mpr (sb_mem_skew.mp c.2).1⟩ := by
  apply Fin.ext
  rw [Fin.coe_natAdd]
  have hc := sb_mem_skew.mp c.2
  have h2 : ¬ sbExt T c.1 < n := fun h' => hc.2 ((h c.1).mpr ⟨hc.1, h'⟩)
  show n + (sbExt T c.1 - n) = _
  rw [sbExt_eq T (sb_mem_bot.mpr hc.1)] at h2 ⊢
  omega

private theorem sbResA_isSuper {ε : Fin (n + n) → Bool} {kappa : YoungDiagram}
    {T : Filling (n + n) nu ⊥} (hT : IsSuper ε T) (h : SbLow kappa T) :
    IsSuper (fun i => ε (Fin.castAdd n i)) (sbResA kappa T h) := by
  constructor
  · intro c d hrow hcol
    have := hT.1 ⟨c.1, sb_mem_bot.mpr ((h c.1).mp (sb_mem_bot.mp c.2)).1⟩ ⟨d.1, sb_mem_bot.mpr ((h d.1).mp (sb_mem_bot.mp d.2)).1⟩ hrow hcol
    rw [← sbResA_cast h c, ← sbResA_cast h d] at this
    exact ⟨sb_castAdd_le this.1, fun e => this.2 (congrArg _ e)⟩
  · intro c d hcol hrow
    have := hT.2 ⟨c.1, sb_mem_bot.mpr ((h c.1).mp (sb_mem_bot.mp c.2)).1⟩ ⟨d.1, sb_mem_bot.mpr ((h d.1).mp (sb_mem_bot.mp d.2)).1⟩ hcol hrow
    rw [← sbResA_cast h c, ← sbResA_cast h d] at this
    exact ⟨sb_castAdd_le this.1, fun e => this.2 (congrArg _ e)⟩

private theorem sbResB_isSuper {ε : Fin (n + n) → Bool} {kappa : YoungDiagram}
    {T : Filling (n + n) nu ⊥} (hT : IsSuper ε T) (h : SbLow kappa T) :
    IsSuper (fun i => ε (Fin.natAdd n i)) (sbResB kappa T h) := by
  constructor
  · intro c d hrow hcol
    have := hT.1 ⟨c.1, sb_mem_bot.mpr (sb_mem_skew.mp c.2).1⟩ ⟨d.1, sb_mem_bot.mpr (sb_mem_skew.mp d.2).1⟩ hrow hcol
    rw [← sbResB_nat h c, ← sbResB_nat h d] at this
    exact ⟨sb_natAdd_le this.1, fun e => this.2 (congrArg _ e)⟩
  · intro c d hcol hrow
    have := hT.2 ⟨c.1, sb_mem_bot.mpr (sb_mem_skew.mp c.2).1⟩ ⟨d.1, sb_mem_bot.mpr (sb_mem_skew.mp d.2).1⟩ hcol hrow
    rw [← sbResB_nat h c, ← sbResB_nat h d] at this
    exact ⟨sb_natAdd_le this.1, fun e => this.2 (congrArg _ e)⟩

private theorem sbGlue_res {kappa : YoungDiagram} (T : Filling (n + n) nu ⊥)
    (h : SbLow kappa T) : sbGlue kappa (sbResA kappa T h) (sbResB kappa T h) = T := by
  funext c
  unfold sbGlue
  split_ifs with hc
  · exact sbResA_cast h _
  · exact sbResB_nat h _

private theorem sbResA_glue {kappa : YoungDiagram} (A : Filling n kappa ⊥)
    (B : Filling n nu kappa) (h : SbLow kappa (sbGlue kappa A B)) :
    sbResA kappa (sbGlue kappa A B) h = A := by
  funext c
  apply Fin.ext
  have hc := sb_mem_bot.mp c.2
  have hcn : c.1 ∈ skewCells nu ⊥ := sb_mem_bot.mpr ((h c.1).mp hc).1
  show sbExt _ c.1 = _
  rw [sbExt_eq _ hcn]
  unfold sbGlue
  rw [dif_pos hc, Fin.coe_castAdd]

private theorem sbResB_glue {kappa : YoungDiagram} (A : Filling n kappa ⊥)
    (B : Filling n nu kappa) (h : SbLow kappa (sbGlue kappa A B)) :
    sbResB kappa (sbGlue kappa A B) h = B := by
  funext c
  apply Fin.ext
  have hc := sb_mem_skew.mp c.2
  have hcn : c.1 ∈ skewCells nu ⊥ := sb_mem_bot.mpr hc.1
  show sbExt _ c.1 - n = _
  rw [sbExt_eq _ hcn]
  unfold sbGlue
  rw [dif_neg hc.2, Fin.coe_natAdd]
  exact Nat.add_sub_cancel_left _ _

private theorem sb_wt_resA {kappa : YoungDiagram} (T : Filling (n + n) nu ⊥) (h : SbLow kappa T)
    (i : Fin n) : wt (sbResA kappa T h) i = wt T (Fin.castAdd n i) := by
  rw [sb_wt_eq_card _ (sbExt T) (fun c => rfl), sb_wt_eq_card T (sbExt T) (sbExt_apply T)]
  congr 1
  ext x
  simp only [mem_filter, sb_mem_bot, Fin.coe_castAdd]
  constructor
  · rintro ⟨hx, he⟩; exact ⟨((h x).mp hx).1, he⟩
  · rintro ⟨hx, he⟩; exact ⟨(h x).mpr ⟨hx, he ▸ i.2⟩, he⟩

private theorem sb_wt_resB {kappa : YoungDiagram} (T : Filling (n + n) nu ⊥) (h : SbLow kappa T)
    (i : Fin n) : wt (sbResB kappa T h) i = wt T (Fin.natAdd n i) := by
  rw [sb_wt_eq_card _ (fun x => sbExt T x - n) (fun c => rfl),
    sb_wt_eq_card T (sbExt T) (sbExt_apply T)]
  congr 1
  ext x
  simp only [mem_filter, sb_mem_bot, Fin.coe_natAdd]
  simp only [sb_mem_skew]
  have hx := h x
  constructor
  · rintro ⟨⟨hxn, hxk⟩, he⟩
    have : ¬ sbExt T x < n := fun h' => hxk (hx.mpr ⟨hxn, h'⟩)
    exact ⟨hxn, by omega⟩
  · rintro ⟨hxn, he⟩
    exact ⟨⟨hxn, fun hk => by have := (hx.mp hk).2; omega⟩, by omega⟩

private theorem sbLow_of_mem {ε : Fin (n + n) → Bool} {kappa : YoungDiagram}
    {T : Filling (n + n) nu ⊥}
    (hT : T ∈ ((univ.filter fun T : Filling (n + n) nu ⊥ => IsSuper ε T).filter
      fun T => sbKap ε T = kappa)) : SbLow kappa T := by
  obtain ⟨h1, h2⟩ := mem_filter.mp hT
  rw [← h2]; exact sb_mem_kap (mem_filter.mp h1).2

/-- Branching of super fillings over a two-block alphabet, for any parity. -/
theorem superSum_branch {R : Type*} [CommSemiring R] (ε : Fin (n + n) → Bool)
    (nu : YoungDiagram) (g h : (Fin n → ℕ) → R) :
    superSum ε nu ⊥
        (fun w => g (fun i => w (Fin.castAdd n i)) * h (fun i => w (Fin.natAdd n i))) =
      ∑ kappa ∈ subdiagrams nu,
        superSum (fun i => ε (Fin.castAdd n i)) kappa ⊥ g *
          superSum (fun i => ε (Fin.natAdd n i)) nu kappa h := by
  unfold superSum
  rw [← sum_fiberwise_of_maps_to (s := univ.filter fun T : Filling (n + n) nu ⊥ => IsSuper ε T)
    (t := subdiagrams nu) (g := sbKap ε)
    (fun T hT => mem_subdiagrams.mpr (sb_le_of_low (sb_mem_kap (mem_filter.mp hT).2)))]
  refine sum_congr rfl fun kappa hk => ?_
  have hle := mem_subdiagrams.mp hk
  rw [sum_mul_sum, ← sum_product']
  refine sum_bij'
    (fun T hT => (sbResA kappa T (sbLow_of_mem hT), sbResB kappa T (sbLow_of_mem hT)))
    (fun p _ => sbGlue kappa p.1 p.2) ?_ ?_ ?_ ?_ ?_
  · intro T hT
    have hS := (mem_filter.mp (mem_filter.mp hT).1).2
    exact mem_product.mpr
      ⟨mem_filter.mpr ⟨mem_univ _, sbResA_isSuper hS (sbLow_of_mem hT)⟩,
        mem_filter.mpr ⟨mem_univ _, sbResB_isSuper hS (sbLow_of_mem hT)⟩⟩
  · intro p hp
    obtain ⟨hA, hB⟩ := mem_product.mp hp
    have hG := sbGlue_isSuper (mem_filter.mp hA).2 (mem_filter.mp hB).2
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _, hG⟩, ?_⟩
    apply YoungDiagram.ext
    ext x
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, sb_mem_kap hG]
    exact (sbLow_glue hle p.1 p.2 x).symm
  · intro T hT
    exact sbGlue_res T (sbLow_of_mem hT)
  · intro p _
    exact Prod.ext (sbResA_glue _ _ (sbLow_glue hle _ _)) (sbResB_glue _ _ (sbLow_glue hle _ _))
  · intro T hT
    simp only
    congr 2
    · funext i; exact (sb_wt_resA T (sbLow_of_mem hT) i).symm
    · funext i; exact (sb_wt_resB T (sbLow_of_mem hT) i).symm

/-! ## The two-block cases -/

private theorem blockEO_castAdd : (fun i : Fin n => blockEO n (Fin.castAdd n i)) =
    fun _ => false := by
  funext i; simp [blockEO, i.2]

private theorem blockEO_natAdd : (fun i : Fin n => blockEO n (Fin.natAdd n i)) =
    fun _ => true := by
  funext i; simp [blockEO]

private theorem blockOE_castAdd : (fun i : Fin n => blockOE n (Fin.castAdd n i)) =
    fun _ => true := by
  funext i; simp [blockOE, i.2]

private theorem blockOE_natAdd : (fun i : Fin n => blockOE n (Fin.natAdd n i)) =
    fun _ => false := by
  funext i; simp [blockOE]

/-- Branching with the even block first. -/
theorem superSum_branch_EO {R : Type*} [CommSemiring R] (nu : YoungDiagram)
    (g h : (Fin n → ℕ) → R) :
    superSum (blockEO n) nu ⊥
        (fun w => g (fun i => w (Fin.castAdd n i)) * h (fun i => w (Fin.natAdd n i))) =
      ∑ kappa ∈ subdiagrams nu,
        ssytSum n kappa ⊥ g * ssytSum n nu.transpose kappa.transpose h := by
  rw [superSum_branch, blockEO_castAdd, blockEO_natAdd]
  refine sum_congr rfl fun kappa _ => ?_
  rw [superSum_even, superSum_odd]

/-- Branching with the odd block first. -/
theorem superSum_branch_OE {R : Type*} [CommSemiring R] (nu : YoungDiagram)
    (g h : (Fin n → ℕ) → R) :
    superSum (blockOE n) nu ⊥
        (fun w => g (fun i => w (Fin.castAdd n i)) * h (fun i => w (Fin.natAdd n i))) =
      ∑ kappa ∈ subdiagrams nu,
        ssytSum n kappa.transpose ⊥ g * ssytSum n nu kappa h := by
  rw [superSum_branch, blockOE_castAdd, blockOE_natAdd]
  refine sum_congr rfl fun kappa _ => ?_
  rw [superSum_even, superSum_odd]
  rfl

end LittlewoodRichardson
