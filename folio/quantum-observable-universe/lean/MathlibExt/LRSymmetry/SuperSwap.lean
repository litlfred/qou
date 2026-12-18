import MathlibExt.LRSymmetry.SuperDefs

/-!
# Exchanging an even and an odd block of the alphabet

The weight distribution of super semistandard fillings does not depend on the
order of the letters: exchanging two adjacent letters of different parity
(`k` even, `k+1` odd, say) is a weight-swapping bijection. The cells holding
`k` or `k+1` form a skew shape `θ` with no `2 × 2` square, i.e. a union of
ribbons; in the order `k < k+1` every cell of `θ` but the north-east end of each
ribbon is forced (`k` if its right neighbour is in `θ`, `k+1` if the cell above
is), and in the order `k+1 < k` every cell but the south-west end is forced.
The ends are equinumerous (`|θ|` minus the number of adjacent pairs), so the
number of completions with `p` letters `k` is the same binomial coefficient on
both sides.

Implementation (`SSwap.exch_E`): with `k` even, the bijection is
`T ↦ s ∘ T ∘ sig θ`, where `s` swaps the letters `k`, `k+1` and `sig θ` sends each
cell of `θ` to its left neighbour in `θ`, else to its lower neighbour in `θ`, else
(a south-west end) to a north-east end through a fixed bijection of the two
equinumerous sets of ends; off `θ` it is the identity. Its inverse is
`T' ↦ s ∘ T' ∘ (sig θ)⁻¹`.

Moving all odd letters of a two-block alphabet past all even letters is a product
of such exchanges (`SSwap.good_cyc`, `SSwap.good_blk`), which gives `superSum_block`.

Ref: Berele–Regev (1987); Macdonald (1995), I.5 Ex. 23.
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ}

namespace SSwap

variable {N : ℕ} {nu la : YoungDiagram}

theorem skew_between {p q m : ℕ × ℕ} (hp : p ∈ skewCells nu la)
    (hq : q ∈ skewCells nu la) (h1 : p.1 ≤ m.1) (h2 : p.2 ≤ m.2) (h3 : m.1 ≤ q.1)
    (h4 : m.2 ≤ q.2) : m ∈ skewCells nu la := by
  simp only [skewCells, mem_sdiff, YoungDiagram.mem_cells] at hp hq ⊢
  exact ⟨nu.up_left_mem h3 h4 hq.1, fun hm => hp.2 (la.up_left_mem h1 h2 hm)⟩

theorem super_row_le {ε : Fin N → Bool} {T : Filling N nu la} (hT : IsSuper ε T)
    {c d : SkewCell nu la} (h1 : c.1.1 = d.1.1) (h2 : c.1.2 ≤ d.1.2) : T c ≤ T d := by
  rcases h2.lt_or_eq with h | h
  · exact (hT.1 c d h1 h).1
  · have : c = d := Subtype.ext (Prod.ext h1 h)
    rw [this]

theorem super_col_le {ε : Fin N → Bool} {T : Filling N nu la} (hT : IsSuper ε T)
    {c d : SkewCell nu la} (h1 : c.1.1 ≤ d.1.1) (h2 : c.1.2 = d.1.2) : T c ≤ T d := by
  rcases h1.lt_or_eq with h | h
  · exact (hT.2 c d h2 h).1
  · have : c = d := Subtype.ext (Prod.ext h h2)
    rw [this]

theorem super_mono {ε : Fin N → Bool} {T : Filling N nu la} (hT : IsSuper ε T)
    {c d : SkewCell nu la} (h1 : c.1.1 ≤ d.1.1) (h2 : c.1.2 ≤ d.1.2) : T c ≤ T d := by
  have hm : (c.1.1, d.1.2) ∈ skewCells nu la :=
    skew_between c.2 d.2 (le_refl _) h2 h1 (le_refl _)
  exact le_trans (super_row_le hT (c := c) (d := ⟨_, hm⟩) rfl h2)
    (super_col_le hT (c := ⟨_, hm⟩) (d := d) h1 rfl)

/-- The letter `x` is `k` or `k + 1`. -/
def inAB (k : ℕ) (x : Fin N) : Prop := (x : ℕ) = k ∨ (x : ℕ) = k + 1

instance (k : ℕ) (x : Fin N) : Decidable (inAB k x) := by unfold inAB; infer_instance

theorem super_between {ε : Fin N → Bool} {T : Filling N nu la} (hT : IsSuper ε T) {k : ℕ}
    {c d : SkewCell nu la} (hc : inAB k (T c)) (hd : inAB k (T d)) (q : ℕ × ℕ)
    (h1 : c.1.1 ≤ q.1) (h2 : c.1.2 ≤ q.2) (h3 : q.1 ≤ d.1.1) (h4 : q.2 ≤ d.1.2) :
    ∃ p : SkewCell nu la, p.1 = q ∧ inAB k (T p) := by
  have hq : q ∈ skewCells nu la := skew_between c.2 d.2 h1 h2 h3 h4
  refine ⟨⟨q, hq⟩, rfl, ?_⟩
  have e1 := super_mono hT (c := c) (d := ⟨q, hq⟩) h1 h2
  have e2 := super_mono hT (c := ⟨q, hq⟩) (d := d) h3 h4
  rw [Fin.le_def] at e1 e2
  unfold inAB at *; omega

/-- `d` is the right neighbour of `c`. -/
def Hor (c d : SkewCell nu la) : Prop := d.1 = (c.1.1, c.1.2 + 1)
/-- `d` is the cell directly below `c`. -/
def Ver (c d : SkewCell nu la) : Prop := d.1 = (c.1.1 + 1, c.1.2)

instance : DecidableRel (Hor (nu := nu) (la := la)) := fun c d => by unfold Hor; infer_instance
instance : DecidableRel (Ver (nu := nu) (la := la)) := fun c d => by unfold Ver; infer_instance

/-- `k` even, `k + 1` odd. -/
def WorldE (k : ℕ) (ε : Fin N → Bool) : Prop :=
  ∀ x : Fin N, ((x : ℕ) = k → ε x = false) ∧ ((x : ℕ) = k + 1 → ε x = true)
/-- `k` odd, `k + 1` even. -/
def WorldO (k : ℕ) (ε : Fin N → Bool) : Prop :=
  ∀ x : Fin N, ((x : ℕ) = k → ε x = true) ∧ ((x : ℕ) = k + 1 → ε x = false)

theorem Hor.row {c d : SkewCell nu la} (h : Hor c d) : c.1.1 = d.1.1 := by
  unfold Hor at h; rw [h]
theorem Hor.col {c d : SkewCell nu la} (h : Hor c d) : d.1.2 = c.1.2 + 1 := by
  unfold Hor at h; rw [h]
theorem Ver.col {c d : SkewCell nu la} (h : Ver c d) : c.1.2 = d.1.2 := by
  unfold Ver at h; rw [h]
theorem Ver.row {c d : SkewCell nu la} (h : Ver c d) : d.1.1 = c.1.1 + 1 := by
  unfold Ver at h; rw [h]

theorem forcedE {k : ℕ} {ε : Fin N → Bool} (hW : WorldE k ε) {T : Filling N nu la}
    (hT : IsSuper ε T) {c d : SkewCell nu la} (hc : inAB k (T c)) (hd : inAB k (T d)) :
    (Hor c d → (T c : ℕ) = k) ∧ (Ver c d → (T d : ℕ) = k + 1) := by
  constructor
  · intro h
    obtain ⟨hle, heq⟩ := hT.1 c d h.row (by rw [h.col]; omega)
    rw [Fin.le_def] at hle
    by_contra hne
    unfold inAB at hc hd
    have h' := heq (Fin.ext (by omega))
    rw [(hW (T c)).2 (by omega)] at h'
    exact Bool.noConfusion h'
  · intro h
    obtain ⟨hle, heq⟩ := hT.2 c d h.col (by rw [h.row]; omega)
    rw [Fin.le_def] at hle
    by_contra hne
    unfold inAB at hc hd
    have h' := heq (Fin.ext (by omega))
    rw [(hW (T c)).1 (by omega)] at h'
    exact Bool.noConfusion h'

theorem forcedO {k : ℕ} {ε : Fin N → Bool} (hW : WorldO k ε) {T : Filling N nu la}
    (hT : IsSuper ε T) {c d : SkewCell nu la} (hc : inAB k (T c)) (hd : inAB k (T d)) :
    (Hor c d → (T d : ℕ) = k + 1) ∧ (Ver c d → (T c : ℕ) = k) := by
  constructor
  · intro h
    obtain ⟨hle, heq⟩ := hT.1 c d h.row (by rw [h.col]; omega)
    rw [Fin.le_def] at hle
    by_contra hne
    unfold inAB at hc hd
    have h' := heq (Fin.ext (by omega))
    rw [(hW (T c)).1 (by omega)] at h'
    exact Bool.noConfusion h'
  · intro h
    obtain ⟨hle, heq⟩ := hT.2 c d h.col (by rw [h.row]; omega)
    rw [Fin.le_def] at hle
    by_contra hne
    unfold inAB at hc hd
    have h' := heq (Fin.ext (by omega))
    rw [(hW (T c)).2 (by omega)] at h'
    exact Bool.noConfusion h'


/-! ### Regions, neighbours and the cyclic relabelling `sig` -/

/-- The cells holding `k` or `k + 1`. -/
noncomputable def reg (k : ℕ) (T : Filling N nu la) : Finset (SkewCell nu la) :=
  univ.filter fun c => inAB k (T c)

theorem mem_reg {k : ℕ} {T : Filling N nu la} {c : SkewCell nu la} :
    c ∈ reg k T ↔ inAB k (T c) := by
  simp [reg]

def hasR (R : Finset (SkewCell nu la)) (c : SkewCell nu la) : Prop := ∃ d ∈ R, Hor c d
def hasL (R : Finset (SkewCell nu la)) (c : SkewCell nu la) : Prop := ∃ d ∈ R, Hor d c
def hasD (R : Finset (SkewCell nu la)) (c : SkewCell nu la) : Prop := ∃ d ∈ R, Ver c d
def hasU (R : Finset (SkewCell nu la)) (c : SkewCell nu la) : Prop := ∃ d ∈ R, Ver d c

instance (R : Finset (SkewCell nu la)) : DecidablePred (hasR R) := fun c => by
  unfold hasR; infer_instance
instance (R : Finset (SkewCell nu la)) : DecidablePred (hasL R) := fun c => by
  unfold hasL; infer_instance
instance (R : Finset (SkewCell nu la)) : DecidablePred (hasD R) := fun c => by
  unfold hasD; infer_instance
instance (R : Finset (SkewCell nu la)) : DecidablePred (hasU R) := fun c => by
  unfold hasU; infer_instance

/-- No cell has both its right and upper neighbours in `R`, nor both its left and
    lower neighbours. -/
def NoCorner (R : Finset (SkewCell nu la)) : Prop :=
  (∀ c ∈ R, ¬ (hasR R c ∧ hasU R c)) ∧ (∀ c ∈ R, ¬ (hasL R c ∧ hasD R c))

/-- North-east ends. -/
noncomputable def NE (R : Finset (SkewCell nu la)) : Finset (SkewCell nu la) :=
  R.filter fun c => ¬ hasR R c ∧ ¬ hasU R c

/-- South-west ends. -/
noncomputable def SW (R : Finset (SkewCell nu la)) : Finset (SkewCell nu la) :=
  R.filter fun c => ¬ hasL R c ∧ ¬ hasD R c

theorem Hor.inj_right {c d d' : SkewCell nu la} (h : Hor c d) (h' : Hor c d') : d = d' :=
  Subtype.ext (h.trans h'.symm)

theorem Hor.inj_left {c c' d : SkewCell nu la} (h : Hor c d) (h' : Hor c' d) : c = c' := by
  have h1 := h.row; have h2 := h.col; have h3 := h'.row; have h4 := h'.col
  exact Subtype.ext (Prod.ext (by omega) (by omega))

theorem Ver.inj_right {c d d' : SkewCell nu la} (h : Ver c d) (h' : Ver c d') : d = d' :=
  Subtype.ext (h.trans h'.symm)

theorem Ver.inj_left {c c' d : SkewCell nu la} (h : Ver c d) (h' : Ver c' d) : c = c' := by
  have h1 := h.row; have h2 := h.col; have h3 := h'.row; have h4 := h'.col
  exact Subtype.ext (Prod.ext (by omega) (by omega))

theorem card_adj {α : Type*} (R : Finset α) (P : α → α → Prop) [DecidableRel P]
    (h1 : ∀ c d d', P c d → P c d' → d = d') (h2 : ∀ c c' d, P c d → P c' d → c = c') :
    (R.filter fun c => ∃ d ∈ R, P c d).card = (R.filter fun d => ∃ c ∈ R, P c d).card := by
  apply Finset.card_bij (fun c hc => (Finset.mem_filter.mp hc).2.choose)
  · intro c hc
    obtain ⟨hd, hP⟩ := (mem_filter.mp hc).2.choose_spec
    exact mem_filter.mpr ⟨hd, c, (mem_filter.mp hc).1, hP⟩
  · intro c1 hc1 c2 hc2 heq
    have e1 := (mem_filter.mp hc1).2.choose_spec.2
    have e2 := (mem_filter.mp hc2).2.choose_spec.2
    rw [heq] at e1
    exact h2 _ _ _ e1 e2
  · intro d hd
    obtain ⟨hdR, c, hcR, hP⟩ := mem_filter.mp hd
    have hc : c ∈ R.filter fun c => ∃ d ∈ R, P c d := mem_filter.mpr ⟨hcR, d, hdR, hP⟩
    exact ⟨c, hc, h1 _ _ _ (mem_filter.mp hc).2.choose_spec.2 hP⟩

theorem card_split {α : Type*} [DecidableEq α] (R : Finset α) (p q : α → Prop) [DecidablePred p]
    [DecidablePred q]
    (hpq : ∀ c ∈ R, ¬ (p c ∧ q c)) :
    (R.filter fun c => ¬ p c ∧ ¬ q c).card + (R.filter p).card + (R.filter q).card
      = R.card := by
  have hdis : Disjoint (R.filter p) (R.filter q) := by
    rw [disjoint_filter]; intro c hc hp hq; exact hpq c hc ⟨hp, hq⟩
  have hor : R.filter (fun c => p c ∨ q c) = R.filter p ∪ R.filter q := filter_or _ _ _
  have e1 := card_union_of_disjoint hdis
  have e2 := Finset.card_filter_add_card_filter_not (s := R) (fun c => p c ∨ q c)
  rw [hor, e1] at e2
  have e3 : (R.filter fun c => ¬ (p c ∨ q c)) = R.filter fun c => ¬ p c ∧ ¬ q c := by
    ext c; simp only [mem_filter, not_or]
  rw [e3] at e2
  omega

theorem card_SW_NE {R : Finset (SkewCell nu la)} (h : NoCorner R) :
    (SW R).card = (NE R).card := by
  have e1 := card_split R (hasR R) (hasU R) h.1
  have e2 := card_split R (hasL R) (hasD R) h.2
  have e3 : (R.filter (hasR R)).card = (R.filter (hasL R)).card :=
    by
    convert card_adj R Hor (fun _ _ _ => Hor.inj_right) (fun _ _ _ => Hor.inj_left) <;> first | rfl | simp only [hasR, hasL, hasU, hasD]
  have e4 : (R.filter (hasD R)).card = (R.filter (hasU R)).card :=
    by
    convert card_adj R Ver (fun _ _ _ => Ver.inj_right) (fun _ _ _ => Ver.inj_left) <;> first | rfl | simp only [hasR, hasL, hasU, hasD]
  have hNE : NE R = R.filter fun c => ¬ hasR R c ∧ ¬ hasU R c := by
    unfold NE; congr 1
  have hSW : SW R = R.filter fun c => ¬ hasL R c ∧ ¬ hasD R c := by
    unfold SW; congr 1
  rw [hNE, hSW]
  omega

/-- A bijection from the south-west ends to the north-east ends (identity elsewhere). -/
noncomputable def eSW (R : Finset (SkewCell nu la)) (c : SkewCell nu la) : SkewCell nu la :=
  if h : (SW R).card = (NE R).card then
    if hc : c ∈ SW R then ((Finset.equivOfCardEq h) ⟨c, hc⟩).1 else c
  else c

theorem eSW_mem {R : Finset (SkewCell nu la)} (h : NoCorner R) {c : SkewCell nu la}
    (hc : c ∈ SW R) : eSW R c ∈ NE R := by
  unfold eSW
  rw [dif_pos (card_SW_NE h), dif_pos hc]
  exact ((Finset.equivOfCardEq (card_SW_NE h)) ⟨c, hc⟩).2

theorem eSW_inj {R : Finset (SkewCell nu la)} (h : NoCorner R) {c c' : SkewCell nu la}
    (hc : c ∈ SW R) (hc' : c' ∈ SW R) (he : eSW R c = eSW R c') : c = c' := by
  unfold eSW at he
  simp only [dif_pos (card_SW_NE h), dif_pos hc, dif_pos hc'] at he
  have := (Finset.equivOfCardEq (card_SW_NE h)).injective (Subtype.ext he)
  exact congrArg Subtype.val this

/-- The cyclic relabelling along each ribbon of `R`: a cell goes to its left
    neighbour in `R`, else to its lower neighbour in `R`, else (a south-west end)
    to a north-east end. The identity off `R`. -/
noncomputable def sig (R : Finset (SkewCell nu la)) (c : SkewCell nu la) : SkewCell nu la :=
  if c ∈ R then
    if h : hasL R c then h.choose else if h' : hasD R c then h'.choose else eSW R c
  else c

theorem sig_out {R : Finset (SkewCell nu la)} {c : SkewCell nu la} (hc : c ∉ R) :
    sig R c = c := by
  unfold sig; rw [if_neg hc]

theorem sig_left {R : Finset (SkewCell nu la)} {c l : SkewCell nu la} (hc : c ∈ R)
    (hl : l ∈ R) (h : Hor l c) : sig R c = l := by
  have hL : hasL R c := ⟨l, hl, h⟩
  unfold sig; rw [if_pos hc, dif_pos hL]
  exact Hor.inj_left hL.choose_spec.2 h

theorem sig_down {R : Finset (SkewCell nu la)} {c d : SkewCell nu la} (hc : c ∈ R)
    (hL : ¬ hasL R c) (hd : d ∈ R) (h : Ver c d) : sig R c = d := by
  have hD : hasD R c := ⟨d, hd, h⟩
  unfold sig; rw [if_pos hc, dif_neg hL, dif_pos hD]
  exact Ver.inj_right hD.choose_spec.2 h

theorem sig_cases {R : Finset (SkewCell nu la)} (hR : NoCorner R) {c : SkewCell nu la}
    (hc : c ∈ R) :
    (∃ l ∈ R, Hor l c ∧ sig R c = l) ∨ (∃ d ∈ R, Ver c d ∧ sig R c = d) ∨
      (c ∈ SW R ∧ sig R c ∈ NE R) := by
  by_cases hL : hasL R c
  · obtain ⟨l, hl, h⟩ := hL
    exact Or.inl ⟨l, hl, h, sig_left hc hl h⟩
  · by_cases hD : hasD R c
    · obtain ⟨d, hd, h⟩ := hD
      exact Or.inr (Or.inl ⟨d, hd, h, sig_down hc hL hd h⟩)
    · have hsw : c ∈ SW R := by
        unfold SW; rw [mem_filter]; exact ⟨hc, hL, hD⟩
      refine Or.inr (Or.inr ⟨hsw, ?_⟩)
      have : sig R c = eSW R c := by
        unfold sig; rw [if_pos hc, dif_neg hL, dif_neg hD]
      rw [this]; exact eSW_mem hR hsw

theorem mem_NE {R : Finset (SkewCell nu la)} {c : SkewCell nu la} (h : c ∈ NE R) :
    c ∈ R ∧ ¬ hasR R c ∧ ¬ hasU R c := by
  unfold NE at h; rw [mem_filter] at h; exact h

theorem mem_SW {R : Finset (SkewCell nu la)} {c : SkewCell nu la} (h : c ∈ SW R) :
    c ∈ R ∧ ¬ hasL R c ∧ ¬ hasD R c := by
  unfold SW at h; rw [mem_filter] at h; exact h

theorem sig_mem {R : Finset (SkewCell nu la)} (hR : NoCorner R) {c : SkewCell nu la}
    (hc : c ∈ R) : sig R c ∈ R := by
  rcases sig_cases hR hc with ⟨l, hl, _, he⟩ | ⟨d, hd, _, he⟩ | ⟨_, he⟩
  · rw [he]; exact hl
  · rw [he]; exact hd
  · exact (mem_NE he).1

theorem sig_mem_iff {R : Finset (SkewCell nu la)} (hR : NoCorner R) (c : SkewCell nu la) :
    sig R c ∈ R ↔ c ∈ R := by
  by_cases hc : c ∈ R
  · exact ⟨fun _ => hc, fun _ => sig_mem hR hc⟩
  · rw [sig_out hc]

theorem sig_inj_in {R : Finset (SkewCell nu la)} (hR : NoCorner R) {x y : SkewCell nu la}
    (hx : x ∈ R) (hy : y ∈ R) (he : sig R x = sig R y) : x = y := by
  rcases sig_cases hR hx with ⟨l, hl, hlx, ex⟩ | ⟨d, hd, hxd, ex⟩ | ⟨hxs, ex⟩ <;>
    rcases sig_cases hR hy with ⟨l', hl', hly, ey⟩ | ⟨d', hd', hyd, ey⟩ | ⟨hys, ey⟩
  · rw [ex, ey] at he; subst he; exact Hor.inj_right hlx hly
  · rw [ex, ey] at he; subst he
    exact absurd ⟨⟨x, hx, hlx⟩, ⟨y, hy, hyd⟩⟩ (hR.1 l hl)
  · rw [ex] at he; rw [← he] at ey
    exact absurd ⟨x, hx, hlx⟩ (mem_NE ey).2.1
  · rw [ex, ey] at he; subst he
    exact absurd ⟨⟨y, hy, hly⟩, ⟨x, hx, hxd⟩⟩ (hR.1 d hd)
  · rw [ex, ey] at he; subst he; exact Ver.inj_left hxd hyd
  · rw [ex] at he; rw [← he] at ey
    exact absurd ⟨x, hx, hxd⟩ (mem_NE ey).2.2
  · rw [ey] at he; rw [he] at ex
    exact absurd ⟨y, hy, hly⟩ (mem_NE ex).2.1
  · rw [ey] at he; rw [he] at ex
    exact absurd ⟨y, hy, hyd⟩ (mem_NE ex).2.2
  · have e1 : sig R x = eSW R x := by
      have := mem_SW hxs
      unfold sig; rw [if_pos hx, dif_neg this.2.1, dif_neg this.2.2]
    have e2 : sig R y = eSW R y := by
      have := mem_SW hys
      unfold sig; rw [if_pos hy, dif_neg this.2.1, dif_neg this.2.2]
    rw [e1, e2] at he
    exact eSW_inj hR hxs hys he

theorem sig_bij {R : Finset (SkewCell nu la)} (hR : NoCorner R) : Function.Bijective (sig R) := by
  rw [← Finite.injective_iff_bijective]
  intro x y he
  by_cases hx : x ∈ R <;> by_cases hy : y ∈ R
  · exact sig_inj_in hR hx hy he
  · rw [sig_out hy] at he; exact absurd (he ▸ sig_mem hR hx) hy
  · rw [sig_out hx] at he; exact absurd (he.symm ▸ sig_mem hR hy) hx
  · rwa [sig_out hx, sig_out hy] at he

/-- The inverse of `sig R`. -/
noncomputable def sigInv (R : Finset (SkewCell nu la)) (c : SkewCell nu la) : SkewCell nu la :=
  if h : ∃ d, sig R d = c then h.choose else c

theorem sig_sigInv {R : Finset (SkewCell nu la)} (hR : NoCorner R) (c : SkewCell nu la) :
    sig R (sigInv R c) = c := by
  have h : ∃ d, sig R d = c := (sig_bij hR).2 c
  unfold sigInv; rw [dif_pos h]; exact h.choose_spec

theorem sigInv_sig {R : Finset (SkewCell nu la)} (hR : NoCorner R) (c : SkewCell nu la) :
    sigInv R (sig R c) = c :=
  (sig_bij hR).1 (sig_sigInv hR _)

theorem sigInv_mem_iff {R : Finset (SkewCell nu la)} (hR : NoCorner R) (c : SkewCell nu la) :
    sigInv R c ∈ R ↔ c ∈ R := by
  rw [← sig_mem_iff hR, sig_sigInv hR]

/-! ### The letter swap and weights -/

/-- The transposition of the letters `k` and `k + 1`. -/
def sw (k : ℕ) (hk : k + 1 < N) : Equiv.Perm (Fin N) :=
  Equiv.swap ⟨k, by omega⟩ ⟨k + 1, hk⟩

theorem sw_val {k : ℕ} (hk : k + 1 < N) (x : Fin N) :
    ((sw k hk x : Fin N) : ℕ) = if (x : ℕ) = k then k + 1 else if (x : ℕ) = k + 1 then k else x := by
  unfold sw
  rw [Equiv.swap_apply_def]
  by_cases h1 : (x : ℕ) = k
  · have : x = ⟨k, by omega⟩ := Fin.ext h1
    simp [this]
  · by_cases h2 : (x : ℕ) = k + 1
    · have : x = ⟨k + 1, hk⟩ := Fin.ext h2
      simp [this]
    · have e1 : x ≠ ⟨k, by omega⟩ := fun h => h1 (by rw [h])
      have e2 : x ≠ ⟨k + 1, hk⟩ := fun h => h2 (by rw [h])
      simp [e1, e2, h1, h2]

theorem sw_sw {k : ℕ} (hk : k + 1 < N) (x : Fin N) : sw k hk (sw k hk x) = x := by
  unfold sw; exact Equiv.swap_apply_self _ _ _

theorem inAB_sw {k : ℕ} (hk : k + 1 < N) (x : Fin N) : inAB k (sw k hk x) ↔ inAB k x := by
  unfold inAB; rw [sw_val]; split_ifs <;> omega

theorem sw_out {k : ℕ} (hk : k + 1 < N) {x : Fin N} (hx : ¬ inAB k x) : sw k hk x = x := by
  apply Fin.ext; rw [sw_val]; unfold inAB at hx; split_ifs <;> omega

theorem wt_sw_comp {k : ℕ} (hk : k + 1 < N) (T : Filling N nu la)
    {π : SkewCell nu la → SkewCell nu la} (hπ : Function.Bijective π) (x : Fin N) :
    wt (fun c => sw k hk (T (π c))) x = wt T (sw k hk x) := by
  unfold wt
  have e : (univ.filter fun c => sw k hk (T (π c)) = x) =
      univ.filter fun c => T (π c) = sw k hk x := by
    ext c; simp only [mem_filter, mem_univ, true_and]
    constructor
    · intro h; rw [← h, sw_sw]
    · intro h; rw [h, sw_sw]
  rw [e]
  apply Finset.card_nbij π
  · intro c hc; simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hc ⊢; exact hc
  · intro a _ b _ h; exact hπ.1 h
  · intro d hd
    obtain ⟨c, rfl⟩ := hπ.2 d
    simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hd
    exact ⟨c, by simpa using hd, rfl⟩

theorem reg_sw_comp {k : ℕ} (hk : k + 1 < N) (T : Filling N nu la)
    {π : SkewCell nu la → SkewCell nu la} (hπ : ∀ c, π c ∈ reg k T ↔ c ∈ reg k T) :
    reg k (fun c => sw k hk (T (π c))) = reg k T := by
  ext c
  rw [mem_reg, inAB_sw, ← mem_reg, hπ]

/-! ### Validity of a modified filling -/

theorem pair_ok {k : ℕ} {ε0 ε : Fin N → Bool} (hag : ∀ x, ¬ inAB k x → ε x = ε0 x) (bv : Bool)
    {x0 y0 x y : Fin N} (h0 : x0 ≤ y0 ∧ (x0 = y0 → ε0 x0 = bv))
    (hx : inAB k x0 → inAB k x) (hx' : ¬ inAB k x0 → x = x0)
    (hy : inAB k y0 → inAB k y) (hy' : ¬ inAB k y0 → y = y0)
    (hboth : inAB k x0 → inAB k y0 → x ≤ y ∧ (x = y → ε x = bv)) :
    x ≤ y ∧ (x = y → ε x = bv) := by
  by_cases ha : inAB k x0 <;> by_cases hb : inAB k y0
  · exact hboth ha hb
  · have h1 := hx ha; have h2 := hy' hb
    have h3 := h0.1
    rw [Fin.le_def] at h3 ⊢
    subst h2
    unfold inAB at h1 ha hb
    refine ⟨by omega, fun h => ?_⟩
    have := congrArg Fin.val h; omega
  · have h1 := hx' ha; have h2 := hy hb
    have h3 := h0.1
    rw [Fin.le_def] at h3 ⊢
    subst h1
    unfold inAB at h2 ha hb
    refine ⟨by omega, fun h => ?_⟩
    have := congrArg Fin.val h; omega
  · rw [hx' ha, hy' hb, hag _ ha]; exact h0

theorem validO {k : ℕ} {ε0 ε : Fin N → Bool} (hW : WorldO k ε)
    (hag : ∀ x, ¬ inAB k x → ε x = ε0 x) {T0 : Filling N nu la} (hT0 : IsSuper ε0 T0)
    (U : Filling N nu la) (hU1 : ∀ c, inAB k (T0 c) → inAB k (U c))
    (hU2 : ∀ c, ¬ inAB k (T0 c) → U c = T0 c)
    (hpH : ∀ c d, inAB k (T0 c) → inAB k (T0 d) → Hor c d → (U d : ℕ) = k + 1)
    (hpV : ∀ c d, inAB k (T0 c) → inAB k (T0 d) → Ver c d → (U c : ℕ) = k) :
    IsSuper ε U := by
  constructor
  · intro c d h1 h2
    refine pair_ok hag false (hT0.1 c d h1 h2) (hU1 c) (hU2 c) (hU1 d) (hU2 d) ?_
    intro hc hd
    obtain ⟨p, hp, hpin⟩ := super_between hT0 hc hd (d.1.1, d.1.2 - 1)
      (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega)
    have hH : Hor p d := by
      unfold Hor; rw [hp]; ext <;> simp; omega
    have hUd := hpH p d hpin hd hH
    have hUc := hU1 c hc
    unfold inAB at hUc
    rw [Fin.le_def]
    refine ⟨by omega, fun h => ?_⟩
    have := congrArg Fin.val h
    exact (hW (U c)).2 (by omega)
  · intro c d h1 h2
    refine pair_ok hag true (hT0.2 c d h1 h2) (hU1 c) (hU2 c) (hU1 d) (hU2 d) ?_
    intro hc hd
    obtain ⟨p, hp, hpin⟩ := super_between hT0 hc hd (c.1.1 + 1, c.1.2)
      (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega)
    have hV : Ver c p := by
      unfold Ver; rw [hp]
    have hUc := hpV c p hc hpin hV
    have hUd := hU1 d hd
    unfold inAB at hUd
    rw [Fin.le_def]
    refine ⟨by omega, fun _ => ?_⟩
    exact (hW (U c)).1 hUc

theorem validE {k : ℕ} {ε0 ε : Fin N → Bool} (hW : WorldE k ε)
    (hag : ∀ x, ¬ inAB k x → ε x = ε0 x) {T0 : Filling N nu la} (hT0 : IsSuper ε0 T0)
    (U : Filling N nu la) (hU1 : ∀ c, inAB k (T0 c) → inAB k (U c))
    (hU2 : ∀ c, ¬ inAB k (T0 c) → U c = T0 c)
    (hpH : ∀ c d, inAB k (T0 c) → inAB k (T0 d) → Hor c d → (U c : ℕ) = k)
    (hpV : ∀ c d, inAB k (T0 c) → inAB k (T0 d) → Ver c d → (U d : ℕ) = k + 1) :
    IsSuper ε U := by
  constructor
  · intro c d h1 h2
    refine pair_ok hag false (hT0.1 c d h1 h2) (hU1 c) (hU2 c) (hU1 d) (hU2 d) ?_
    intro hc hd
    obtain ⟨p, hp, hpin⟩ := super_between hT0 hc hd (c.1.1, c.1.2 + 1)
      (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega)
    have hH : Hor c p := by
      unfold Hor; rw [hp]
    have hUc := hpH c p hc hpin hH
    have hUd := hU1 d hd
    unfold inAB at hUd
    rw [Fin.le_def]
    refine ⟨by omega, fun _ => ?_⟩
    exact (hW (U c)).1 hUc
  · intro c d h1 h2
    refine pair_ok hag true (hT0.2 c d h1 h2) (hU1 c) (hU2 c) (hU1 d) (hU2 d) ?_
    intro hc hd
    obtain ⟨p, hp, hpin⟩ := super_between hT0 hc hd (d.1.1 - 1, d.1.2)
      (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega)
    have hV : Ver p d := by
      unfold Ver; rw [hp]; ext <;> simp; omega
    have hUd := hpV p d hpin hd hV
    have hUc := hU1 c hc
    unfold inAB at hUc
    rw [Fin.le_def]
    refine ⟨by omega, fun h => ?_⟩
    have := congrArg Fin.val h
    exact (hW (U c)).2 (by omega)

/-! ### The regions of super fillings have no corners -/

theorem Hor.of {c d : SkewCell nu la} (h1 : d.1.1 = c.1.1) (h2 : d.1.2 = c.1.2 + 1) :
    Hor c d := Prod.ext h1 h2

theorem Ver.of {c d : SkewCell nu la} (h1 : d.1.1 = c.1.1 + 1) (h2 : d.1.2 = c.1.2) :
    Ver c d := Prod.ext h1 h2

theorem noCorner_E {k : ℕ} {ε : Fin N → Bool} (hW : WorldE k ε) {T : Filling N nu la}
    (hT : IsSuper ε T) : NoCorner (reg k T) := by
  constructor
  · rintro c hc ⟨⟨d, hd, hcd⟩, ⟨u, hu, huc⟩⟩
    rw [mem_reg] at hc hd hu
    have e1 := (forcedE hW hT hc hd).1 hcd
    have e2 := (forcedE hW hT hu hc).2 huc
    omega
  · rintro c hc ⟨⟨l, hl, hlc⟩, ⟨d, hd, hcd⟩⟩
    rw [mem_reg] at hc hd hl
    have a1 := hlc.row; have a2 := hlc.col; have a3 := hcd.row; have a4 := hcd.col
    obtain ⟨p, hp, hpin⟩ := super_between hT hl hd (c.1.1 + 1, c.1.2 - 1)
      (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega)
      (by dsimp only; omega)
    have b1 : Hor p d := Hor.of (by rw [hp]; dsimp only; omega) (by rw [hp]; dsimp only; omega)
    have b2 : Ver l p := Ver.of (by rw [hp]; dsimp only; omega) (by rw [hp]; dsimp only; omega)
    have e1 := (forcedE hW hT hpin hd).1 b1
    have e2 := (forcedE hW hT hl hpin).2 b2
    omega

theorem noCorner_O {k : ℕ} {ε : Fin N → Bool} (hW : WorldO k ε) {T : Filling N nu la}
    (hT : IsSuper ε T) : NoCorner (reg k T) := by
  constructor
  · rintro c hc ⟨⟨r, hr, hcr⟩, ⟨u, hu, huc⟩⟩
    rw [mem_reg] at hc hr hu
    have a1 := hcr.row; have a2 := hcr.col; have a3 := huc.row; have a4 := huc.col
    obtain ⟨p, hp, hpin⟩ := super_between hT hu hr (c.1.1 - 1, c.1.2 + 1)
      (by dsimp only; omega) (by dsimp only; omega) (by dsimp only; omega)
      (by dsimp only; omega)
    have b1 : Hor u p := Hor.of (by rw [hp]; dsimp only; omega) (by rw [hp]; dsimp only; omega)
    have b2 : Ver p r := Ver.of (by rw [hp]; dsimp only; omega) (by rw [hp]; dsimp only; omega)
    have e1 := (forcedO hW hT hu hpin).1 b1
    have e2 := (forcedO hW hT hpin hr).2 b2
    omega
  · rintro c hc ⟨⟨l, hl, hlc⟩, ⟨d, hd, hcd⟩⟩
    rw [mem_reg] at hc hd hl
    have e1 := (forcedO hW hT hl hc).1 hlc
    have e2 := (forcedO hW hT hc hd).2 hcd
    omega

/-! ### The adjacent exchange -/

/-- Relabel along the ribbons and swap the letters: `s ∘ T ∘ sig`. -/
noncomputable def phi (k : ℕ) (hk : k + 1 < N) (T : Filling N nu la) : Filling N nu la :=
  fun c => sw k hk (T (sig (reg k T) c))

/-- The inverse relabelling `s ∘ T ∘ sig⁻¹`. -/
noncomputable def psi (k : ℕ) (hk : k + 1 < N) (T : Filling N nu la) : Filling N nu la :=
  fun c => sw k hk (T (sigInv (reg k T) c))

theorem worldO_comp {k : ℕ} {hk : k + 1 < N} {ε : Fin N → Bool} (hW : WorldE k ε) :
    WorldO k (ε ∘ sw k hk) := by
  intro x
  constructor
  · intro hx
    exact (hW _).2 (by rw [sw_val]; simp [hx])
  · intro hx
    exact (hW _).1 (by rw [sw_val]; split_ifs <;> omega)

theorem agree_comp {k : ℕ} {hk : k + 1 < N} {ε : Fin N → Bool} (x : Fin N) (hx : ¬ inAB k x) :
    (ε ∘ sw k hk) x = ε x := by
  simp only [Function.comp, sw_out hk hx]

theorem phi_super {k : ℕ} {hk : k + 1 < N} {ε : Fin N → Bool} (hW : WorldE k ε)
    {T : Filling N nu la} (hT : IsSuper ε T) : IsSuper (ε ∘ sw k hk) (phi k hk T) := by
  have hR := noCorner_E hW hT
  apply validO (worldO_comp hW) agree_comp hT
  · intro c hc
    show inAB k (sw k hk (T (sig (reg k T) c)))
    rw [inAB_sw, ← mem_reg]; exact sig_mem hR (mem_reg.mpr hc)
  · intro c hc
    show sw k hk (T (sig (reg k T) c)) = T c
    rw [sig_out (mt mem_reg.mp hc), sw_out hk hc]
  · intro c d hc hd hcd
    show ((sw k hk (T (sig (reg k T) d)) : Fin N) : ℕ) = k + 1
    rw [sig_left (mem_reg.mpr hd) (mem_reg.mpr hc) hcd, sw_val, (forcedE hW hT hc hd).1 hcd]
    simp
  · intro c d hc hd hcd
    have hL : ¬ hasL (reg k T) c := fun h => hR.2 c (mem_reg.mpr hc) ⟨h, d, mem_reg.mpr hd, hcd⟩
    show ((sw k hk (T (sig (reg k T) c)) : Fin N) : ℕ) = k
    rw [sig_down (mem_reg.mpr hc) hL (mem_reg.mpr hd) hcd, sw_val, (forcedE hW hT hc hd).2 hcd]
    simp

theorem psi_super {k : ℕ} {hk : k + 1 < N} {ε : Fin N → Bool} (hW : WorldE k ε)
    {T : Filling N nu la} (hT : IsSuper (ε ∘ sw k hk) T) : IsSuper ε (psi k hk T) := by
  have hO : WorldO k (ε ∘ sw k hk) := worldO_comp hW
  have hR := noCorner_O hO hT
  apply validE hW (fun x hx => (agree_comp x hx).symm) hT
  · intro c hc
    show inAB k (sw k hk (T (sigInv (reg k T) c)))
    rw [inAB_sw, ← mem_reg, sigInv_mem_iff hR]; exact mem_reg.mpr hc
  · intro c hc
    show sw k hk (T (sigInv (reg k T) c)) = T c
    have e := sigInv_sig hR c
    rw [sig_out (mt mem_reg.mp hc)] at e
    rw [e, sw_out hk hc]
  · intro c d hc hd hcd
    have e : sigInv (reg k T) c = d := by
      rw [← sig_left (mem_reg.mpr hd) (mem_reg.mpr hc) hcd]; exact sigInv_sig hR d
    show ((sw k hk (T (sigInv (reg k T) c)) : Fin N) : ℕ) = k
    rw [e, sw_val, (forcedO hO hT hc hd).1 hcd]
    simp
  · intro c d hc hd hcd
    have hL : ¬ hasL (reg k T) c := fun h => hR.2 c (mem_reg.mpr hc) ⟨h, d, mem_reg.mpr hd, hcd⟩
    have e : sigInv (reg k T) d = c := by
      rw [← sig_down (mem_reg.mpr hc) hL (mem_reg.mpr hd) hcd]; exact sigInv_sig hR c
    show ((sw k hk (T (sigInv (reg k T) d)) : Fin N) : ℕ) = k + 1
    rw [e, sw_val, (forcedO hO hT hc hd).2 hcd]
    simp

theorem psi_phi {k : ℕ} {hk : k + 1 < N} {ε : Fin N → Bool} (hW : WorldE k ε)
    {T : Filling N nu la} (hT : IsSuper ε T) : psi k hk (phi k hk T) = T := by
  have hR := noCorner_E hW hT
  have hreg : reg k (phi k hk T) = reg k T := reg_sw_comp hk T (sig_mem_iff hR)
  funext c
  show sw k hk (phi k hk T (sigInv (reg k (phi k hk T)) c)) = T c
  rw [hreg]
  show sw k hk (sw k hk (T (sig (reg k T) (sigInv (reg k T) c)))) = T c
  rw [sig_sigInv hR, sw_sw]

theorem phi_psi {k : ℕ} {hk : k + 1 < N} {ε : Fin N → Bool} (hW : WorldE k ε)
    {T : Filling N nu la} (hT : IsSuper (ε ∘ sw k hk) T) : phi k hk (psi k hk T) = T := by
  have hR := noCorner_O (worldO_comp hW) hT
  have hreg : reg k (psi k hk T) = reg k T := reg_sw_comp hk T (sigInv_mem_iff hR)
  funext c
  show sw k hk (psi k hk T (sig (reg k (psi k hk T)) c)) = T c
  rw [hreg]
  show sw k hk (sw k hk (T (sigInv (reg k T) (sig (reg k T) c)))) = T c
  rw [sigInv_sig hR, sw_sw]

theorem exch_E {R : Type*} [AddCommMonoid R] {k : ℕ} (hk : k + 1 < N) {ε : Fin N → Bool}
    (hW : WorldE k ε) (nu la : YoungDiagram) (f : (Fin N → ℕ) → R) :
    superSum ε nu la (fun w => f (w ∘ sw k hk)) = superSum (ε ∘ sw k hk) nu la f := by
  unfold superSum
  apply Finset.sum_nbij' (phi k hk) (psi k hk)
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT ⊢
    exact phi_super hW hT
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT ⊢
    exact psi_super hW hT
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    exact psi_phi hW hT
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    exact phi_psi hW hT
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    have hR := noCorner_E hW hT
    show f (wt T ∘ sw k hk) = f (wt (phi k hk T))
    congr 1
    funext x
    exact (wt_sw_comp hk T (sig_bij hR) x).symm

/-! ### Composing exchanges -/

universe u

/-- Reading the weights through `π` transports the super sum from `ε` to `ε ∘ π`. -/
def Good (ε : Fin N → Bool) (π : Fin N → Fin N) (nu la : YoungDiagram) : Prop :=
  ∀ (R : Type u) [AddCommMonoid R] (f : (Fin N → ℕ) → R),
    superSum ε nu la (fun w => f (w ∘ π)) = superSum (ε ∘ π) nu la f

theorem good_id (ε : Fin N → Bool) : Good.{u} ε id nu la := fun _ _ _ => rfl

theorem good_comp {ε : Fin N → Bool} {π τ : Fin N → Fin N} (h1 : Good.{u} ε π nu la)
    (h2 : Good.{u} (ε ∘ π) τ nu la) : Good.{u} ε (π ∘ τ) nu la :=
  fun R _ f => (h1 R (fun v => f (v ∘ τ))).trans (h2 R f)

theorem good_swap {k : ℕ} (hk : k + 1 < N) {ε : Fin N → Bool}
    (h : ε ⟨k, by omega⟩ ≠ ε ⟨k + 1, hk⟩) : Good.{u} ε (sw k hk) nu la := by
  intro R _ f
  cases hε : ε ⟨k, by omega⟩
  · have hW : WorldE k ε := by
      intro x
      constructor
      · intro hx; rw [show x = ⟨k, by omega⟩ from Fin.ext hx]; exact hε
      · intro hx; rw [show x = ⟨k + 1, hk⟩ from Fin.ext hx]
        rw [hε] at h; cases h' : ε ⟨k + 1, hk⟩ <;> simp_all
    exact exch_E hk hW nu la f
  · have hW : WorldE k (ε ∘ sw k hk) := by
      intro x
      constructor
      · intro hx
        have : sw k hk x = ⟨k + 1, hk⟩ := Fin.ext (by rw [sw_val]; simp [hx])
        show ε (sw k hk x) = false
        rw [this]; rw [hε] at h; cases h' : ε ⟨k + 1, hk⟩ <;> simp_all
      · intro hx
        have : sw k hk x = ⟨k, by omega⟩ := Fin.ext (by rw [sw_val]; show _ = k; split_ifs <;> omega)
        show ε (sw k hk x) = true
        rw [this]; exact hε
    have e := exch_E hk hW nu la (fun w => f (w ∘ sw k hk))
    have e1 : (fun w : Fin N → ℕ => f (w ∘ sw k hk ∘ sw k hk)) = f := by
      funext w; congr 1; funext x; simp [Function.comp, sw_sw]
    have e2 : ε ∘ sw k hk ∘ sw k hk = ε := by
      funext x; simp [Function.comp, sw_sw]
    simp only [Function.comp_assoc] at e
    rw [e1, e2] at e
    exact e.symm

/-- Move the letter at position `a` past the next `m` letters. -/
def cyc (a m : ℕ) (h : a + m < N) : Fin N → Fin N := fun x =>
  ⟨if a ≤ (x : ℕ) ∧ (x : ℕ) < a + m then x + 1 else if (x : ℕ) = a + m then a else x,
    by have := x.isLt; split_ifs <;> omega⟩

theorem good_cyc (a : ℕ) : ∀ (m : ℕ) (h : a + m < N) (ε : Fin N → Bool),
    (∀ x y : Fin N, (x : ℕ) = a → a < (y : ℕ) → (y : ℕ) ≤ a + m → ε y ≠ ε x) →
    Good.{u} ε (cyc a m h) nu la := by
  intro m
  induction m with
  | zero =>
    intro h ε _
    have e : cyc a 0 h = (id : Fin N → Fin N) := by
      funext x; apply Fin.ext; simp only [cyc, id]; split_ifs <;> omega
    rw [e]; exact good_id ε
  | succ m ih =>
    intro h ε hε
    have h' : a + m < N := by omega
    have hk : a + m + 1 < N := by omega
    have e : cyc a (m + 1) h = cyc a m h' ∘ sw (a + m) hk := by
      funext x; apply Fin.ext; simp only [cyc, Function.comp, sw_val]; split_ifs <;> omega
    rw [e]
    refine good_comp (ih h' ε (fun x y hx hy1 hy2 => hε x y hx hy1 (by omega))) (good_swap hk ?_)
    have c1 : cyc a m h' ⟨a + m, by omega⟩ = ⟨a, by omega⟩ := by
      apply Fin.ext; simp only [cyc]; split_ifs <;> omega
    have c2 : cyc a m h' ⟨a + m + 1, hk⟩ = ⟨a + m + 1, hk⟩ := by
      apply Fin.ext; simp only [cyc]; split_ifs <;> omega
    simp only [Function.comp, c1, c2]
    exact fun h2 => hε ⟨a, by omega⟩ ⟨a + m + 1, hk⟩ rfl (by dsimp only; omega) (by dsimp only; omega) h2.symm

/-- After moving the last `t` even letters past the odd block. -/
def blk (n t : ℕ) : Fin (n + n) → Fin (n + n) := fun x =>
  ⟨if (x : ℕ) < n - t then x else if (x : ℕ) < n + n - t then x + t else x - n,
    by have := x.isLt; split_ifs <;> omega⟩

theorem good_blk {n : ℕ} : ∀ t, t ≤ n → Good.{u} (blockEO n) (blk n t) nu la := by
  intro t
  induction t with
  | zero =>
    intro _
    have e : blk n 0 = (id : Fin (n + n) → Fin (n + n)) := by
      funext x; apply Fin.ext; simp only [blk, id]; split_ifs <;> omega
    rw [e]; exact good_id _
  | succ t ih =>
    intro ht
    have hc : n - t - 1 + n < n + n := by omega
    have e : blk n (t + 1) = blk n t ∘ cyc (n - t - 1) n hc := by
      funext x; apply Fin.ext; simp only [blk, cyc, Function.comp]; split_ifs <;> omega
    rw [e]
    refine good_comp (ih (by omega)) (good_cyc (n - t - 1) n hc _ ?_)
    intro x y hx hy1 hy2
    have e1 : n ≤ ((blk n t y : Fin (n + n)) : ℕ) := by
      simp only [blk]; split_ifs <;> omega
    have e2 : ¬ n ≤ ((blk n t x : Fin (n + n)) : ℕ) := by
      simp only [blk]; split_ifs <;> omega
    simp only [Function.comp, blockEO, e1, e2, decide_true, decide_false]
    exact Bool.noConfusion

theorem blk_n_natAdd (n : ℕ) (i : Fin n) : blk n n (Fin.natAdd n i) = Fin.castAdd n i := by
  apply Fin.ext; simp only [blk, Fin.natAdd, Fin.castAdd, Fin.castLE]; split_ifs <;> omega

theorem blk_n_castAdd (n : ℕ) (i : Fin n) : blk n n (Fin.castAdd n i) = Fin.natAdd n i := by
  apply Fin.ext; simp only [blk, Fin.natAdd, Fin.castAdd, Fin.castLE]; split_ifs <;> omega

theorem blockEO_blk (n : ℕ) : blockEO n ∘ blk n n = blockOE n := by
  funext x
  have := x.isLt
  simp only [Function.comp, blockEO, blockOE, blk]
  by_cases h : (x : ℕ) < n
  · have e : n ≤ (x : ℕ) + n := by omega
    simp [h, e]
  · have e : ¬ n ≤ (x : ℕ) - n := by omega
    simp [h, e]

end SSwap

open SSwap in
/-- **Block exchange**: summing over fillings with the even block first is the same
    as summing over fillings with the odd block first, once the weights are read
    by block (`x` = even block, `y` = odd block). -/
theorem superSum_block {R : Type*} [AddCommMonoid R] (nu la : YoungDiagram)
    (f : (Fin n → ℕ) → (Fin n → ℕ) → R) :
    superSum (blockEO n) nu la (fun w => f (fun i => w (Fin.castAdd n i)) (fun i => w (Fin.natAdd n i))) =
      superSum (blockOE n) nu la (fun w => f (fun i => w (Fin.natAdd n i)) (fun i => w (Fin.castAdd n i))) := by
  have h := good_blk (nu := nu) (la := la) n le_rfl R
    (fun v => f (fun i => v (Fin.natAdd n i)) (fun i => v (Fin.castAdd n i)))
  simp only [Function.comp, blk_n_natAdd, blk_n_castAdd] at h
  rw [h, ← blockEO_blk]

end LittlewoodRichardson
