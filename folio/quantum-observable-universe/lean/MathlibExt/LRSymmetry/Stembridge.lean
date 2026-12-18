import MathlibExt.LRSymmetry.BenderKnuth

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Stembridge's sign-reversing involution, row reading order

For a skew shape `ν / λ` and a partition `β` with at most `n` rows,
`Σ_{T ∈ SSYT_n(ν/λ)} eps (wt T + δ) (β + δ) = #LR_n(ν/λ, β)`.

A semistandard `T` that is not a lattice tableau has a first cell `x` (in the
reverse reading order) at which the reading word stops being a lattice word;
`x` holds some `k+1`, and applying the Bender–Knuth involution `σ_k` to the
cells read after `x` (`bk k (some x)`) is a sign-reversing involution on these
`T`: `wt T* + δ = s_k (wt T + δ)`, so `eps` changes sign. The survivors are the
lattice tableaux, whose weight is a partition, and for two strictly decreasing
vectors `eps γ η = [γ = η]`.

Ref: J. R. Stembridge, *A concise proof of the Littlewood–Richardson rule*,
Electron. J. Combin. 9 (2002) N5 (there with column truncations; here with the
row reading order of `IsLRTableau`).
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ}

/-! ### Alternant coefficients -/

/-- (E1) Composing the first argument of `eps` with a transposition changes its sign. -/
theorem eps_comp_swap (gamma eta : Fin n → ℕ) {a b : Fin n} (hab : a ≠ b) :
    eps (gamma ∘ Equiv.swap a b) eta = - eps gamma eta := by
  unfold eps
  rw [← Finset.sum_neg_distrib]
  refine Fintype.sum_equiv (Equiv.mulRight (Equiv.swap a b)) _ _ (fun w => ?_)
  have hiff : (gamma ∘ Equiv.swap a b = eta ∘ w) ↔
      (gamma = eta ∘ ⇑(Equiv.mulRight (Equiv.swap a b) w)) := by
    constructor
    · intro h; funext i; have := congrFun h (Equiv.swap a b i); simpa using this
    · intro h; funext i; have := congrFun h (Equiv.swap a b i); simpa using this
  rw [if_congr hiff rfl rfl]
  split_ifs <;> simp [Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hab]

/-- A strictly monotone permutation of `Fin n` is the identity. -/
theorem perm_eq_one_of_strictMono {w : Equiv.Perm (Fin n)} (h : StrictMono w) : w = 1 := by
  have hinv : StrictMono (⇑w⁻¹) := by
    intro a b hab
    rw [← h.lt_iff_lt]; simpa using hab
  ext i
  have h1 := h.le_apply (x := i)
  have h2 := hinv.le_apply (x := w i)
  simp at h2
  simp; exact congrArg Fin.val (le_antisymm h2 h1)

/-- (E2) For strictly decreasing vectors, `eps γ η = [γ = η]`. -/
theorem eps_of_strictAnti {gamma eta : Fin n → ℕ} (hg : StrictAnti gamma) (he : StrictAnti eta) :
    eps gamma eta = if gamma = eta then 1 else 0 := by
  unfold eps
  rw [Finset.sum_eq_single (1 : Equiv.Perm (Fin n))]
  · simp
  · intro w _ hw
    rw [if_neg]
    intro h
    apply hw
    apply perm_eq_one_of_strictMono
    intro i j hij
    have := hg hij
    rw [h] at this
    exact he.lt_iff_gt.mp this
  · intro h; exact absurd (mem_univ _) h

/-- (W) Adding the staircase to a weakly decreasing vector makes it strictly decreasing. -/
theorem shiftWt_strictAnti {gamma : Fin n → ℕ} (h : Antitone gamma) :
    StrictAnti (shiftWt gamma) := by
  intro i j hij
  unfold shiftWt
  have h1 := h hij.le
  have h2 := j.isLt
  have h3 : (i : ℕ) < j := hij
  omega

theorem shiftWt_injective : Function.Injective (shiftWt (n := n)) := by
  intro a b h; funext i; have := congrFun h i; unfold shiftWt at this; omega

theorem rowVec_antitone (beta : YoungDiagram) : Antitone (rowVec n beta) :=
  fun i j hij => YoungDiagram.rowLen_anti beta i j hij

/-! ### The reading order -/

theorem readLE_refl (a : ℕ × ℕ) : readLE a a := by unfold readLE; omega

-- `readLE_trans` is in `BenderKnuth.lean`.

theorem readLE_total (a b : ℕ × ℕ) : readLE a b ∨ readLE b a := by unfold readLE; omega

theorem readLE_antisymm {a b : ℕ × ℕ} (h1 : readLE a b) (h2 : readLE b a) : a = b := by
  unfold readLE at *; ext <;> omega

/-- The reading order as a linear order key. -/
def readKey (a : ℕ × ℕ) : Lex (ℕ × ℕᵒᵈ) := toLex (a.1, OrderDual.toDual a.2)

theorem readLE_iff_key (a b : ℕ × ℕ) : readLE a b ↔ readKey a ≤ readKey b := by
  unfold readKey readLE; rw [Prod.Lex.le_iff]; simp [OrderDual.toDual_le_toDual]

section cells

variable {nu la : YoungDiagram}

theorem exists_readMax (s : Finset (SkewCell nu la)) (hs : s.Nonempty) :
    ∃ p ∈ s, ∀ d ∈ s, readLE d.1 p.1 := by
  obtain ⟨p, hp, h⟩ := s.exists_max_image (fun d => readKey d.1) hs
  exact ⟨p, hp, fun d hd => (readLE_iff_key _ _).2 (h d hd)⟩

theorem exists_readMin (s : Finset (SkewCell nu la)) (hs : s.Nonempty) :
    ∃ p ∈ s, ∀ d ∈ s, readLE p.1 d.1 := by
  obtain ⟨p, hp, h⟩ := s.exists_min_image (fun d => readKey d.1) hs
  exact ⟨p, hp, fun d hd => (readLE_iff_key _ _).2 (h d hd)⟩

theorem after_some (y d : ℕ × ℕ) : After (some y) d ↔ ¬ readLE d y :=
  ⟨fun h => h y rfl, fun h y' hy => by cases hy; exact h⟩

/-- A position between two cells of a skew shape (weakly south-east of `c`,
    weakly north-west of `e`) is a cell. -/
theorem mem_skew_between {c e : SkewCell nu la} {p : ℕ × ℕ} (hc1 : c.1.1 ≤ p.1)
    (hc2 : c.1.2 ≤ p.2) (he1 : p.1 ≤ e.1.1) (he2 : p.2 ≤ e.1.2) : p ∈ skewCells nu la := by
  have hc := c.2; have he := e.2
  simp only [skewCells, mem_sdiff, YoungDiagram.mem_cells] at hc he ⊢
  exact ⟨nu.up_left_mem he1 he2 he.1, fun hp => hc.2 (la.up_left_mem hc1 hc2 hp)⟩

end cells

/-! ### Prefix counts and the first lattice failure -/

section counts

variable {nu la : YoungDiagram}

/-- Number of cells read at or before `c` holding `j`. -/
def cntLE (T : Filling n nu la) (c : ℕ × ℕ) (j : ℕ) : ℕ :=
  (univ.filter fun d : SkewCell nu la => readLE d.1 c ∧ (T d : ℕ) = j).card

/-- Number of cells read strictly before `c` holding `j`. -/
def cntLT (T : Filling n nu la) (c : ℕ × ℕ) (j : ℕ) : ℕ :=
  (univ.filter fun d : SkewCell nu la => ¬ readLE c d.1 ∧ (T d : ℕ) = j).card

/-- The reading word of `T` up to `c` violates the lattice condition at `c`. -/
def Fails (T : Filling n nu la) (c : ℕ × ℕ) : Prop :=
  ∃ i : Fin n, cntLE T c i < cntLE T c ((i : ℕ) + 1)

instance (T : Filling n nu la) (c : ℕ × ℕ) : Decidable (Fails T c) := by
  unfold Fails; infer_instance

theorem not_isLattice_iff (T : Filling n nu la) :
    ¬ IsLattice T ↔ ∃ c : SkewCell nu la, Fails T c.1 := by
  unfold IsLattice Fails cntLE
  simp only [not_forall, not_le]

theorem cntLE_eq (T : Filling n nu la) (x : SkewCell nu la) (j : ℕ) :
    cntLE T x.1 j = cntLT T x.1 j + if (T x : ℕ) = j then 1 else 0 := by
  unfold cntLE cntLT
  split_ifs with h
  · rw [← card_insert_of_notMem (a := x)]
    · congr 1
      ext d
      simp only [mem_filter, mem_univ, true_and, mem_insert]
      by_cases hdx : d = x
      · subst hdx; simp [readLE_refl, h]
      · have hne : d.1 ≠ x.1 := fun e => hdx (Subtype.ext e)
        have : readLE d.1 x.1 ↔ ¬ readLE x.1 d.1 := by
          constructor
          · intro h1 h2; exact hne (readLE_antisymm h1 h2)
          · intro h1; exact (readLE_total _ _).resolve_right h1
        simp [hdx, this]
    · simp [readLE_refl]
  · rw [add_zero]
    congr 1
    ext d
    simp only [mem_filter, mem_univ, true_and]
    by_cases hdx : d = x
    · subst hdx; simp [h]
    · have hne : d.1 ≠ x.1 := fun e => hdx (Subtype.ext e)
      have : readLE d.1 x.1 ↔ ¬ readLE x.1 d.1 := by
        constructor
        · intro h1 h2; exact hne (readLE_antisymm h1 h2)
        · intro h1; exact (readLE_total _ _).resolve_right h1
      rw [this]

/-- Lattice inequality for the cells read strictly before `y`, when no such cell fails. -/
theorem cntLT_succ_le (T : Filling n nu la) (y : ℕ × ℕ)
    (hy : ∀ c : SkewCell nu la, ¬ readLE y c.1 → ¬ Fails T c.1) (i : ℕ) (hi : i < n) :
    cntLT T y (i + 1) ≤ cntLT T y i := by
  set s := univ.filter fun d : SkewCell nu la => ¬ readLE y d.1 with hs_def
  rcases s.eq_empty_or_nonempty with hs | hs
  · have h0 : ∀ j, cntLT T y j = 0 := by
      intro j; unfold cntLT; rw [card_eq_zero, filter_eq_empty_iff]
      intro d _ hd
      have : d ∈ s := by simp [s, hd.1]
      rw [hs] at this; simp at this
    rw [h0, h0]
  · obtain ⟨p, hp, hmax⟩ := exists_readMax s hs
    have hps : ¬ readLE y p.1 := by simpa [s] using hp
    have hiff : ∀ d : SkewCell nu la, ¬ readLE y d.1 ↔ readLE d.1 p.1 := by
      intro d; constructor
      · intro hd; exact hmax d (by simp [s, hd])
      · intro hd hyd; exact hps (readLE_trans hyd hd)
    have hc : ∀ j, cntLT T y j = cntLE T p.1 j := by
      intro j; unfold cntLT cntLE; congr 1; apply filter_congr; intro d _; rw [hiff]
    rw [hc, hc]
    have := hy p hps
    unfold Fails at this; push_neg at this
    exact this ⟨i, hi⟩

/-- `x` is the first cell, in the reading order, at which `T` fails to be lattice. -/
def IsFirstFail (T : Filling n nu la) (x : SkewCell nu la) : Prop :=
  Fails T x.1 ∧ ∀ c : SkewCell nu la, Fails T c.1 → readLE x.1 c.1

instance (T : Filling n nu la) (x : SkewCell nu la) : Decidable (IsFirstFail T x) := by
  unfold IsFirstFail; infer_instance

theorem IsFirstFail.prefix {T : Filling n nu la} {x : SkewCell nu la} (hx : IsFirstFail T x)
    {y : ℕ × ℕ} (hyx : readLE y x.1) :
    ∀ c : SkewCell nu la, ¬ readLE y c.1 → ¬ Fails T c.1 := by
  intro c hc hf; exact hc (readLE_trans hyx (hx.2 c hf))

theorem IsFirstFail.unique {T : Filling n nu la} {x x' : SkewCell nu la} (h : IsFirstFail T x)
    (h' : IsFirstFail T x') : x = x' :=
  Subtype.ext (readLE_antisymm (h.2 _ h'.1) (h'.2 _ h.1))

theorem exists_firstFail {T : Filling n nu la} (h : ¬ IsLattice T) : ∃ x, IsFirstFail T x := by
  rw [not_isLattice_iff] at h
  obtain ⟨c, hc⟩ := h
  obtain ⟨x, hx, hmin⟩ := exists_readMin (univ.filter fun c : SkewCell nu la => Fails T c.1)
    ⟨c, by simp [hc]⟩
  exact ⟨x, by simpa using hx, fun c hc => hmin c (by simp [hc])⟩

/-- (F1) At the first failure `x`, `T x = k + 1` and the reading word up to `x` has
    one more `k+1` than `k`. -/
theorem IsFirstFail.val {T : Filling n nu la} {x : SkewCell nu la} (hx : IsFirstFail T x) :
    ∃ k : ℕ, (T x : ℕ) = k + 1 ∧ cntLT T x.1 (k + 1) = cntLT T x.1 k ∧
      cntLE T x.1 (k + 1) = cntLE T x.1 k + 1 := by
  obtain ⟨i, hi⟩ := hx.1
  have hL := cntLT_succ_le T x.1 (hx.prefix (readLE_refl _)) i i.isLt
  rw [cntLE_eq, cntLE_eq] at hi
  have hTx : (T x : ℕ) = i + 1 := by
    by_contra h; rw [if_neg h] at hi; split_ifs at hi <;> omega
  have hne : (T x : ℕ) ≠ i := by omega
  rw [if_pos hTx, if_neg hne] at hi
  refine ⟨i, hTx, by omega, ?_⟩
  rw [cntLE_eq, cntLE_eq, if_pos hTx, if_neg hne]; omega

end counts

/-! ### Admissibility at the first failure -/

section admissible

variable {nu la : YoungDiagram}

/-- (F2), the substantive clause: at the first failure `x` (holding `k+1`), no cell read
    after `x` holding `k+1` sits directly below a cell read up to `x` holding `k`. -/
theorem firstFail_clause4 {T : Filling n nu la} (hT : IsSSYT T) {x : SkewCell nu la}
    (hx : IsFirstFail T x) {k : ℕ} (hk : (T x : ℕ) = k + 1)
    (hcnt : cntLT T x.1 (k + 1) = cntLT T x.1 k)
    (c d : SkewCell nu la) (hc : readLE c.1 x.1) (hd : ¬ readLE d.1 x.1)
    (hdc : d.1 = (c.1.1 + 1, c.1.2)) (hck : (T c : ℕ) = k) (hdk : (T d : ℕ) = k + 1) :
    False := by
  have hrow : c.1.1 < x.1.1 := by
    rcases hc with h | ⟨h1, h2⟩
    · exact h
    · exfalso
      have := Fin.le_iff_val_le_val.1 (hT.1 x c h1.symm h2)
      omega
  have hd1 : d.1.1 = c.1.1 + 1 := by rw [hdc]
  have hd2 : d.1.2 = c.1.2 := by rw [hdc]
  have hxr : x.1.1 = c.1.1 + 1 ∧ c.1.2 < x.1.2 := by unfold readLE at hd; omega
  -- the rightmost `k` in the row of `c`
  obtain ⟨y, hy, hymax⟩ := (univ.filter fun e : SkewCell nu la =>
      e.1.1 = c.1.1 ∧ (T e : ℕ) = k).exists_max_image (fun e => e.1.2) ⟨c, by simp [hck]⟩
  simp only [mem_filter, mem_univ, true_and] at hy hymax
  have hcy : c.1.2 ≤ y.1.2 := hymax c ⟨rfl, hck⟩
  have hyx : readLE y.1 x.1 := by unfold readLE; omega
  have hkn : k + 1 < n := by have := (T x).isLt; omega
  have hLy := cntLT_succ_le T y.1 (hx.prefix hyx) k (by omega)
  -- cells of row `r` (that of `x`) holding `k+1` lie in columns `≤ y.col`
  have hcolbound : ∀ e : SkewCell nu la, e.1.1 = x.1.1 → c.1.2 ≤ e.1.2 →
      (T e : ℕ) = k + 1 → e.1.2 ≤ y.1.2 := by
    intro e he1 he2 he3
    have hf := mem_skew_between (c := c) (e := e) (p := (c.1.1, e.1.2)) le_rfl he2
      (by simp only; omega) le_rfl
    let f : SkewCell nu la := ⟨(c.1.1, e.1.2), hf⟩
    have h1 := Fin.le_iff_val_le_val.1 (hT.1 c f rfl he2)
    have h2 := Fin.lt_iff_val_lt_val.1 (hT.2 f e rfl (by simp only [f]; omega))
    exact (hymax f ⟨rfl, by omega⟩)
  have hup : cntLT T x.1 (k + 1) ≤ cntLT T y.1 (k + 1) + (Ioc x.1.2 y.1.2).card := by
    unfold cntLT
    have hB3 : (univ.filter fun e : SkewCell nu la =>
        e.1.1 = x.1.1 ∧ e.1.2 ∈ Ioc x.1.2 y.1.2).card ≤ (Ioc x.1.2 y.1.2).card := by
      apply card_le_card_of_injOn (fun e => e.1.2)
      · intro e he
        simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at he
        exact he.2
      · intro e he e' he' hee
        simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at he he'
        exact Subtype.ext (Prod.ext (by omega) hee)
    refine le_trans (card_le_card (t := (univ.filter fun e : SkewCell nu la =>
        ¬ readLE y.1 e.1 ∧ (T e : ℕ) = k + 1) ∪ (univ.filter fun e : SkewCell nu la =>
        e.1.1 = x.1.1 ∧ e.1.2 ∈ Ioc x.1.2 y.1.2)) ?_)
      (le_trans (card_union_le _ _) (by omega))
    intro e he
    simp only [mem_filter, mem_univ, true_and, mem_union, mem_Ioc] at he ⊢
    obtain ⟨he1, he2⟩ := he
    by_cases hb : readLE y.1 e.1
    · right
      have hcase : (e.1.1 = c.1.1 ∧ e.1.2 ≤ y.1.2) ∨ (e.1.1 = x.1.1 ∧ x.1.2 < e.1.2) := by
        unfold readLE at hb he1; omega
      rcases hcase with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exfalso
        have := Fin.le_iff_val_le_val.1 (hT.1 e y (by omega) h2)
        omega
      · exact ⟨h1, h2, hcolbound e h1 (by omega) he2⟩
    · left; exact ⟨hb, he2⟩
  have hlow : cntLT T y.1 k + (Icc c.1.2 y.1.2).card ≤ cntLT T x.1 k := by
    unfold cntLT
    have hB2 : (Icc c.1.2 y.1.2).card ≤ (univ.filter fun e : SkewCell nu la =>
        e.1.1 = c.1.1 ∧ e.1.2 ≤ y.1.2 ∧ (T e : ℕ) = k).card := by
      refine le_trans (card_le_card ?_) (card_image_le (f := fun e : SkewCell nu la => e.1.2))
      intro j hj
      rw [mem_Icc] at hj
      rw [mem_image]
      have hf := mem_skew_between (c := c) (e := y) (p := (c.1.1, j)) le_rfl hj.1
        (by simp only; omega) hj.2
      refine ⟨⟨(c.1.1, j), hf⟩, ?_, rfl⟩
      simp only [mem_filter, mem_univ, true_and]
      refine ⟨hj.2, ?_⟩
      have h1 := Fin.le_iff_val_le_val.1 (hT.1 c ⟨(c.1.1, j), hf⟩ rfl hj.1)
      have h2 := Fin.le_iff_val_le_val.1 (hT.1 ⟨(c.1.1, j), hf⟩ y (by simp only; omega) hj.2)
      try simp only at h1 h2
      omega
    calc _ ≤ (univ.filter fun e : SkewCell nu la => ¬ readLE y.1 e.1 ∧ (T e : ℕ) = k).card +
          (univ.filter fun e : SkewCell nu la =>
            e.1.1 = c.1.1 ∧ e.1.2 ≤ y.1.2 ∧ (T e : ℕ) = k).card := by omega
      _ = ((univ.filter fun e : SkewCell nu la => ¬ readLE y.1 e.1 ∧ (T e : ℕ) = k) ∪
          (univ.filter fun e : SkewCell nu la =>
            e.1.1 = c.1.1 ∧ e.1.2 ≤ y.1.2 ∧ (T e : ℕ) = k)).card := by
        rw [card_union_of_disjoint]
        rw [disjoint_filter]
        intro e _ h1 h2
        apply h1.1
        unfold readLE; omega
      _ ≤ _ := by
        apply card_le_card
        intro e he
        simp only [mem_filter, mem_univ, true_and, mem_union] at he ⊢
        rcases he with ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
        · exact ⟨fun h => h1 (readLE_trans hyx h), h2⟩
        · refine ⟨?_, h3⟩
          unfold readLE; omega
  have := Nat.card_Ioc x.1.2 y.1.2
  have := Nat.card_Icc c.1.2 y.1.2
  omega

/-- (F2) `bk k (some x)` is admissible at the first failure `x`. -/
theorem admissible_of_firstFail {T : Filling n nu la} (hT : IsSSYT T) {x : SkewCell nu la}
    (hx : IsFirstFail T x) {k : ℕ} (hk : (T x : ℕ) = k + 1)
    (hcnt : cntLT T x.1 (k + 1) = cntLT T x.1 k) : BKAdmissible k (some x.1) T := by
  refine ⟨by have := (T x).isLt; omega, hT, ?_, ?_⟩
  · intro y hy; cases hy; exact ⟨x, rfl, hk⟩
  · intro c d hc hd hdc hck hdk
    rw [after_some, not_not] at hc
    rw [after_some] at hd
    exact firstFail_clause4 hT hx hk hcnt c d hc hd hdc hck hdk

/-- `bk k (some x)` does not change the counts up to any cell read up to `x`. -/
theorem bk_cntLE {k : ℕ} {x : ℕ × ℕ} {T : Filling n nu la} (c : ℕ × ℕ) (hc : readLE c x)
    (j : ℕ) : cntLE (bk k (some x) T) c j = cntLE T c j := by
  unfold cntLE; congr 1; apply filter_congr; intro d _
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨h1, ?_⟩
    rwa [bk_eq_of_not_after d (by rw [after_some, not_not]; exact readLE_trans h1 hc)] at h2
  · rintro ⟨h1, h2⟩
    refine ⟨h1, ?_⟩
    rwa [bk_eq_of_not_after d (by rw [after_some, not_not]; exact readLE_trans h1 hc)]

/-- (F3) The first failure is unchanged by `bk k (some x)`. -/
theorem IsFirstFail.bk {T : Filling n nu la} {x : SkewCell nu la} (hx : IsFirstFail T x)
    (k : ℕ) : IsFirstFail (bk k (some x.1) T) x := by
  refine ⟨?_, ?_⟩
  · obtain ⟨i, hi⟩ := hx.1
    exact ⟨i, by rw [bk_cntLE _ (readLE_refl _), bk_cntLE _ (readLE_refl _)]; exact hi⟩
  · intro c hc
    by_contra h
    have hcx : readLE c.1 x.1 := (readLE_total _ _).resolve_left h
    obtain ⟨i, hi⟩ := hc
    rw [bk_cntLE _ hcx, bk_cntLE _ hcx] at hi
    exact h (hx.2 c ⟨i, hi⟩)

theorem wt_split (T : Filling n nu la) (x : ℕ × ℕ) (i : Fin n) :
    wt T i = cntLE T x i + (univ.filter fun c : SkewCell nu la =>
      After (some x) c.1 ∧ T c = i).card := by
  unfold wt cntLE
  rw [← card_union_of_disjoint]
  · congr 1; ext d
    simp only [mem_filter, mem_univ, true_and, mem_union, after_some, Fin.val_inj]
    tauto
  · rw [disjoint_filter]
    intro d _ h1 h2
    rw [after_some] at h2
    exact h2.1 h1.1

/-- (F4) The weight of `bk k (some x) T` against that of `T`. -/
theorem wt_bk {T : Filling n nu la} {x : ℕ × ℕ} {k : ℕ} (h : BKAdmissible k (some x) T)
    (i : Fin n) :
    wt (bk k (some x) T) i +
        cntLE T x (Equiv.swap (⟨k, by have := h.1; omega⟩ : Fin n) ⟨k + 1, h.1⟩ i) =
      wt T (Equiv.swap (⟨k, by have := h.1; omega⟩ : Fin n) ⟨k + 1, h.1⟩ i) + cntLE T x i := by
  rw [wt_split (bk k (some x) T) x, wt_split T x, bk_cntLE _ (readLE_refl _), bk_wt_after h]
  omega

theorem shiftWt_bk {T : Filling n nu la} {x : ℕ × ℕ} {k : ℕ} (h : BKAdmissible k (some x) T)
    (hcnt : cntLE T x (k + 1) = cntLE T x k + 1) :
    shiftWt (wt (bk k (some x) T)) =
      shiftWt (wt T) ∘ Equiv.swap (⟨k, by have := h.1; omega⟩ : Fin n) ⟨k + 1, h.1⟩ := by
  funext i
  have hw := wt_bk h i
  have hkn := h.1
  unfold shiftWt
  simp only [Function.comp_apply]
  rw [Equiv.swap_apply_def] at hw ⊢
  split_ifs at hw ⊢ with h1 h2
  · subst h1; simp only at hw ⊢; omega
  · subst h2; simp only at hw ⊢; omega
  · omega

end admissible

/-! ### The involution and the two halves of the sum -/

section involution

variable {nu la : YoungDiagram}

/-- Stembridge's involution: `bk k (some x)` at the first lattice failure `x`, where
    `T x = k + 1`; the identity on lattice fillings. -/
noncomputable def stemInv (T : Filling n nu la) : Filling n nu la :=
  if h : ∃ x, IsFirstFail T x then bk ((T h.choose : ℕ) - 1) (some h.choose.1) T else T

theorem stemInv_eq {T : Filling n nu la} {x : SkewCell nu la} (hx : IsFirstFail T x) :
    stemInv T = bk ((T x : ℕ) - 1) (some x.1) T := by
  have h : ∃ x, IsFirstFail T x := ⟨x, hx⟩
  have hc : h.choose = x := h.choose_spec.unique hx
  unfold stemInv
  rw [dif_pos h, hc]

theorem stemInv_facts {T : Filling n nu la} (hT : IsSSYT T) (hL : ¬ IsLattice T) :
    IsSSYT (stemInv T) ∧ ¬ IsLattice (stemInv T) ∧ stemInv (stemInv T) = T ∧
      ∃ a b : Fin n, a ≠ b ∧ shiftWt (wt (stemInv T)) = shiftWt (wt T) ∘ Equiv.swap a b := by
  obtain ⟨x, hx⟩ := exists_firstFail hL
  obtain ⟨k, hk, hcLT, hcLE⟩ := hx.val
  have adm := admissible_of_firstFail hT hx hk hcLT
  have hS : stemInv T = bk k (some x.1) T := by
    rw [stemInv_eq hx, hk, Nat.add_sub_cancel]
  have hx' := hx.bk k
  have hTx : bk k (some x.1) T x = T x :=
    bk_eq_of_not_after x (by rw [after_some, not_not]; exact readLE_refl _)
  rw [hS]
  refine ⟨bk_isSSYT adm, (not_isLattice_iff _).2 ⟨x, hx'.1⟩, ?_, ?_⟩
  · rw [stemInv_eq hx', hTx, hk, Nat.add_sub_cancel, bk_bk adm]
  · exact ⟨_, _, fun e => by simp [Fin.ext_iff] at e, shiftWt_bk adm hcLE⟩

theorem sum_nonlattice (eta : Fin n → ℕ) :
    ∑ T ∈ (univ.filter fun T : Filling n nu la => IsSSYT T).filter (fun T => ¬ IsLattice T),
      eps (shiftWt (wt T)) eta = 0 := by
  have key : ∀ T ∈ (univ.filter fun T : Filling n nu la => IsSSYT T).filter
      (fun T => ¬ IsLattice T),
      eps (shiftWt (wt (stemInv T))) eta = - eps (shiftWt (wt T)) eta := by
    intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    obtain ⟨-, -, -, a, b, hab, hw⟩ := stemInv_facts hT.1 hT.2
    rw [hw, eps_comp_swap _ _ hab]
  refine sum_involution (fun T _ => stemInv T) ?_ ?_ ?_ ?_
  · intro T hT; rw [key T hT]; ring
  · intro T hT hne heq
    apply hne
    have := key T hT
    try simp only at heq
    rw [heq] at this
    omega
  · intro T hT
    have hT' := hT
    simp only [mem_filter, mem_univ, true_and] at hT' ⊢
    obtain ⟨h1, h2, -⟩ := stemInv_facts hT'.1 hT'.2
    exact ⟨h1, h2⟩
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    exact (stemInv_facts hT.1 hT.2).2.2.1

/-- (W) A lattice filling has weakly decreasing weight. -/
theorem wt_succ_le_of_lattice {T : Filling n nu la} (h : IsLattice T) (j : ℕ) (hj : j + 1 < n) :
    wt T ⟨j + 1, hj⟩ ≤ wt T ⟨j, by omega⟩ := by
  rcases (univ : Finset (SkewCell nu la)).eq_empty_or_nonempty with he | hne
  · unfold wt; rw [he]; simp
  · obtain ⟨p, -, hp⟩ := exists_readMax univ hne
    have := h p ⟨j, by omega⟩
    unfold wt
    have e1 : ∀ m : Fin n, (univ.filter fun c : SkewCell nu la => T c = m) =
        univ.filter fun d : SkewCell nu la => readLE d.1 p.1 ∧ (T d : ℕ) = m := by
      intro m; apply filter_congr; intro d _; simp [hp d (mem_univ _), Fin.ext_iff]
    rw [e1, e1]; simpa using this

theorem wt_antitone_of_lattice {T : Filling n nu la} (h : IsLattice T) : Antitone (wt T) := by
  intro i j hij
  let g : ℕ → ℕ := fun m => if hm : m < n then wt T ⟨m, hm⟩ else 0
  have hg : Antitone g := antitone_nat_of_succ_le fun m => by
    simp only [g]
    by_cases h1 : m + 1 < n
    · rw [dif_pos h1, dif_pos (by omega)]; exact wt_succ_le_of_lattice h m h1
    · rw [dif_neg h1]; exact Nat.zero_le _
  have := hg (show (i : ℕ) ≤ j from hij)
  simpa [g] using this

theorem sum_lattice (beta : YoungDiagram) :
    ∑ T ∈ (univ.filter fun T : Filling n nu la => IsSSYT T).filter (fun T => IsLattice T),
      eps (shiftWt (wt T)) (shiftWt (rowVec n beta)) = (LRcount n nu la beta : ℤ) := by
  have heta : StrictAnti (shiftWt (rowVec n beta)) := shiftWt_strictAnti (rowVec_antitone beta)
  rw [sum_congr rfl (g := fun T => if wt T = rowVec n beta then (1 : ℤ) else 0)]
  · rw [sum_boole, filter_filter, filter_filter, LRcount]
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    rw [eps_of_strictAnti (shiftWt_strictAnti (wt_antitone_of_lattice hT.2)) heta]
    exact if_congr shiftWt_injective.eq_iff rfl rfl

end involution

theorem stembridge (nu la beta : YoungDiagram) (_hle : la ≤ nu) (_hbeta : beta.card ≤ n) :
    ssytSum n nu la (fun w => eps (shiftWt w) (shiftWt (rowVec n beta))) =
      (LRcount n nu la beta : ℤ) := by
  unfold ssytSum
  rw [← sum_filter_add_sum_filter_not _ (fun T => IsLattice T), sum_lattice, sum_nonlattice,
    add_zero]

end LittlewoodRichardson
