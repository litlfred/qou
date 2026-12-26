/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.ZeroPieces
import QOU.BraidsAndKnots.GenBraid.Subdivide
import QOU.BraidsAndKnots.GenBraid.Linear

set_option autoImplicit false

/-!
# Generic braids given by lists of configurations

A generic braid is determined, up to Δ-equivalence, by its strand positions at the breakpoints
(the breakpoints themselves do not matter, `GenBraid.deltaEquiv_of_pos_eq`). So it can be given
by a list `l` of **configurations** `X : Fin n → ℝ × ℝ`, the `(y, z)` of every strand at one
breakpoint. The list is admissible (`Adm σ l`) when it starts at the standard configuration,
ends at the standard configuration permuted by `σ`, stays at `y ≤ -1`, and no **piece** (two
consecutive configurations joined by straight strands) makes two strands meet (`PieceOK`).
Its closure is the closure of the generic braid with these positions (`cl σ l`).

Three moves on lists change the braid but not the Δ-class of the closure:

* **repeat** a configuration (`leq_stut`, from `GenBraid.deltaEquiv_stutter_all`);
* **insert** a convex combination `(1 - c) A + c B` between consecutive configurations `A`, `B`
  (`leq_ins`, from `GenBraid.deltaEquiv_insertAt`);
* move all configurations along **straight lines** to those of another list of the same length,
  when every intermediate list has no bad piece (`leq_iso`, from
  `GenBraid.deltaEquiv_of_linear`).

## What is a DEFINITION here

* `GenBraid.Cfg n` — a configuration; `GenBraid.stdCfg σ` — the standard one, permuted.
* `GenBraid.PieceOK X Y` — the straight strands from `X` to `Y` never meet.
* `GenBraid.Adm σ l` — the list is admissible.
* `GenBraid.brd σ K l`, `GenBraid.cl σ l` — the braid of the list and its closure.
* `GenBraid.LEq σ l l'` — both lists are admissible and their closures are Δ-equivalent.

## What is a THEOREM here

* `GenBraid.distinctPos_iff_isChain` — the strands never meet iff no piece is bad.
* `GenBraid.leq_stut`, `GenBraid.leq_ins`, `GenBraid.leq_iso` — the three moves.
* `GenBraid.leq_genClosure` — a generic braid is the braid of its list of positions.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl)

namespace GenBraid

variable {n : ℕ}

/-- A configuration: the `(y, z)` of every strand at one breakpoint. -/
abbrev Cfg (n : ℕ) := Fin n → ℝ × ℝ

/-- The standard configuration, permuted by `σ`: strand `p` at `(-lvl (σ p), 0)`. -/
def stdCfg (σ : Equiv.Perm (Fin n)) : Cfg n := fun p => (-lvl (σ p), 0)

/-- **The straight strands from `X` to `Y` never meet.** -/
def PieceOK (X Y : Cfg n) : Prop :=
  ∀ u ∈ Icc (0 : ℝ) 1, ∀ p q : Fin n, (1 - u) • X p + u • Y p = (1 - u) • X q + u • Y q → p = q

/-- **An admissible list of configurations** for the permutation `σ`. -/
structure Adm (σ : Equiv.Perm (Fin n)) (l : List (Cfg n)) : Prop where
  head : l.head? = some (stdCfg 1)
  last : l.getLast? = some (stdCfg σ)
  low : ∀ X ∈ l, ∀ p, (X p).1 ≤ -1
  chain : l.IsChain PieceOK

lemma Adm.ne_nil {σ : Equiv.Perm (Fin n)} {l : List (Cfg n)} (h : Adm σ l) : l ≠ [] := by
  rintro rfl; exact absurd h.head (by simp)

lemma Adm.length_pos {σ : Equiv.Perm (Fin n)} {l : List (Cfg n)} (h : Adm σ l) :
    0 < l.length := List.length_pos_of_ne_nil h.ne_nil

lemma getD_eq' {l : List (Cfg n)} {i : ℕ} (hi : i < l.length) : l.getD i 0 = l[i] := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]; rfl

lemma getD_zero_of_head {l : List (Cfg n)} {X : Cfg n} (h : l.head? = some X) :
    l.getD 0 0 = X := by
  rw [List.getD_eq_getElem?_getD, ← List.head?_eq_getElem?, h]; rfl

lemma getD_last_of_getLast {l : List (Cfg n)} {X : Cfg n} (h : l.getLast? = some X) :
    l.getD (l.length - 1) 0 = X := by
  rw [List.getD_eq_getElem?_getD, ← List.getLast?_eq_getElem?, h]; rfl

lemma head?_eq_of_getD {l : List (Cfg n)} {X : Cfg n} (hl : 0 < l.length) (h : l.getD 0 0 = X) :
    l.head? = some X := by
  rw [List.head?_eq_getElem?, List.getElem?_eq_getElem hl, ← getD_eq' hl, h]

lemma getLast?_eq_of_getD {l : List (Cfg n)} {X : Cfg n} (hl : 0 < l.length)
    (h : l.getD (l.length - 1) 0 = X) : l.getLast? = some X := by
  rw [List.getLast?_eq_getElem?, List.getElem?_eq_getElem (by omega), ← getD_eq' (by omega), h]

lemma getD_mem {l : List (Cfg n)} {i : ℕ} (hi : i < l.length) : l.getD i 0 ∈ l := by
  rw [getD_eq' hi]; exact List.getElem_mem hi

/-- **The strands never meet iff no piece is bad.** -/
theorem distinctPos_iff_isChain {K : ℕ} (l : List (Cfg n)) (hK : l.length = K + 1) :
    DistinctPos (fun p (i : Fin (K + 1)) => l.getD i.val 0 p) ↔ l.IsChain PieceOK := by
  rw [List.isChain_iff_getElem]
  constructor
  · intro h i hi u hu p q hpq
    have := h ⟨i, by omega⟩ u hu p q
    simp only [Fin.coe_castSucc, Fin.val_succ] at this
    rw [getD_eq' (by omega), getD_eq' hi] at this
    exact this hpq
  · intro h j u hu p q hpq
    simp only [Fin.coe_castSucc, Fin.val_succ] at hpq
    rw [getD_eq' (by omega), getD_eq' (by omega)] at hpq
    exact h j.val (by omega) u hu p q hpq

/-- **The braid of an admissible list**, with the standard breakpoints. -/
noncomputable def brd (σ : Equiv.Perm (Fin n)) (K : ℕ) (l : List (Cfg n))
    (hK : l.length = K + 1) (h : Adm σ l) : GenBraid n K :=
  mkStd (fun p i => l.getD i.val 0 p) σ
    (fun p => by show l.getD 0 0 p = _; rw [getD_zero_of_head h.head]; rfl)
    (fun p => by
      show l.getD K 0 p = _
      rw [show K = l.length - 1 by omega, getD_last_of_getLast h.last]; rfl)
    (fun p i => h.low _ (getD_mem (by have := i.isLt; omega)) p)

lemma brd_pos (σ : Equiv.Perm (Fin n)) (K : ℕ) (l : List (Cfg n)) (hK : l.length = K + 1)
    (h : Adm σ l) (p : Fin n) (i : Fin (K + 1)) : (brd σ K l hK h).pos p i = l.getD i.val 0 p :=
  rfl

lemma brd_perm (σ : Equiv.Perm (Fin n)) (K : ℕ) (l : List (Cfg n)) (hK : l.length = K + 1)
    (h : Adm σ l) : (brd σ K l hK h).perm = σ := rfl

lemma brd_distinct (σ : Equiv.Perm (Fin n)) (K : ℕ) (l : List (Cfg n)) (hK : l.length = K + 1)
    (h : Adm σ l) : (brd σ K l hK h).Distinct := by
  rw [distinct_iff]; exact (distinctPos_iff_isChain l hK).2 h.chain

/-- **The closure of an admissible list.** -/
noncomputable def cl (σ : Equiv.Perm (Fin n)) (l : List (Cfg n)) (h : Adm σ l) :
    PolygonalLink ℝ (Fin 3 → ℝ) :=
  (brd σ (l.length - 1) l (by have := h.length_pos; omega) h).genClosure (brd_distinct _ _ _ _ h)

lemma cl_eq (σ : Equiv.Perm (Fin n)) (K : ℕ) (l : List (Cfg n)) (hK : l.length = K + 1)
    (h : Adm σ l) : cl σ l h = (brd σ K l hK h).genClosure (brd_distinct _ _ _ _ h) := by
  obtain rfl : K = l.length - 1 := by omega
  rfl

/-- **Both lists are admissible and their closures are Δ-equivalent.** -/
def LEq (σ : Equiv.Perm (Fin n)) (l l' : List (Cfg n)) : Prop :=
  ∃ (h : Adm σ l) (h' : Adm σ l'), DeltaEquiv (cl σ l h) (cl σ l' h')

lemma LEq.symm {σ : Equiv.Perm (Fin n)} {l l' : List (Cfg n)} (e : LEq σ l l') : LEq σ l' l := by
  obtain ⟨h, h', e⟩ := e
  exact ⟨h', h, Relation.EqvGen.symm _ _ e⟩

lemma LEq.trans {σ : Equiv.Perm (Fin n)} {l l' l'' : List (Cfg n)} (e : LEq σ l l')
    (e' : LEq σ l' l'') : LEq σ l l'' := by
  obtain ⟨h, h', e⟩ := e
  obtain ⟨h1, h'', f⟩ := e'
  exact ⟨h, h'', e.trans _ _ _ f⟩

lemma LEq.refl {σ : Equiv.Perm (Fin n)} {l : List (Cfg n)} (h : Adm σ l) : LEq σ l l :=
  ⟨h, h, Relation.EqvGen.refl _⟩

lemma LEq.left {σ : Equiv.Perm (Fin n)} {l l' : List (Cfg n)} (e : LEq σ l l') : Adm σ l :=
  e.1

lemma LEq.right {σ : Equiv.Perm (Fin n)} {l l' : List (Cfg n)} (e : LEq σ l l') : Adm σ l' :=
  e.2.1

/-! ## List bookkeeping -/

lemma getD_app_left (pre l : List (Cfg n)) {i : ℕ} (h : i < pre.length) :
    (pre ++ l).getD i 0 = pre.getD i 0 := by
  rw [List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_append_left h]

lemma getD_app_right (pre l : List (Cfg n)) {i : ℕ} (h : pre.length ≤ i) :
    (pre ++ l).getD i 0 = l.getD (i - pre.length) 0 := by
  rw [List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_append_right h]

lemma getD_cons_zero' (A : Cfg n) (l : List (Cfg n)) : (A :: l).getD 0 0 = A := rfl

lemma getD_cons_succ' (A : Cfg n) (l : List (Cfg n)) (i : ℕ) :
    (A :: l).getD (i + 1) 0 = l.getD i 0 := rfl

/-- The points of a configuration of an admissible list are distinct. -/
lemma Adm.inj {σ : Equiv.Perm (Fin n)} {l : List (Cfg n)} (h : Adm σ l) {X : Cfg n}
    (hX : X ∈ l) : Function.Injective X := by
  obtain ⟨s, t, rfl⟩ := List.append_of_mem hX
  have hc := h.chain
  rcases t with _ | ⟨Y, t⟩
  · rcases List.eq_nil_or_concat s with rfl | ⟨s', W, rfl⟩
    · have := h.head
      simp only [List.nil_append, List.head?_cons, Option.some.injEq] at this
      subst this
      intro p q hpq
      have := congrArg Prod.fst hpq
      simp only [stdCfg, neg_inj] at this
      exact GeomBraid.lvl_injective this
    · rw [List.concat_eq_append, List.append_assoc, List.singleton_append,
        List.isChain_append_cons_cons] at hc
      intro p q hpq
      refine hc.2.1 1 ⟨zero_le_one, le_rfl⟩ p q ?_
      simp [hpq]
  · rw [List.isChain_append_cons_cons] at hc
    intro p q hpq
    refine hc.2.1 0 ⟨le_rfl, zero_le_one⟩ p q ?_
    simp [hpq]

lemma getLast?_cons_ne (A : Cfg n) {l : List (Cfg n)} (hl : l ≠ []) :
    (A :: l).getLast? = l.getLast? := by
  obtain ⟨B, l', rfl⟩ := List.exists_cons_of_ne_nil hl
  rw [List.getLast?_cons_cons]

lemma pieceOK_self {X : Cfg n} (hX : Function.Injective X) : PieceOK X X := by
  intro u _ p q h
  simp only [← add_smul, sub_add_cancel, one_smul] at h
  exact hX h

/-! ## Repeating a configuration -/

lemma getD_stut (pre suf : List (Cfg n)) (A : Cfg n) (i : ℕ) :
    (pre ++ A :: A :: suf).getD i 0 = (pre ++ A :: suf).getD
      (if i ≤ pre.length then i else if i ≤ pre.length + 1 then pre.length else i - 1) 0 := by
  rcases lt_trichotomy i pre.length with h | h | h
  · rw [if_pos h.le, getD_app_left _ _ h, getD_app_left _ _ h]
  · subst h
    rw [if_pos le_rfl, getD_app_right _ _ le_rfl, getD_app_right _ _ le_rfl, Nat.sub_self]; rfl
  · rw [if_neg (by omega)]
    by_cases h2 : i ≤ pre.length + 1
    · rw [if_pos h2, getD_app_right _ _ (by omega), getD_app_right _ _ le_rfl,
        show i - pre.length = 1 by omega, Nat.sub_self]; rfl
    · rw [if_neg h2, getD_app_right _ _ (by omega), getD_app_right _ _ (by omega),
        show i - pre.length = (i - pre.length - 2) + 1 + 1 by omega,
        show i - 1 - pre.length = (i - pre.length - 2) + 1 by omega]
      rfl

lemma Adm.stut {σ : Equiv.Perm (Fin n)} {pre suf : List (Cfg n)} {A : Cfg n}
    (h : Adm σ (pre ++ A :: suf)) : Adm σ (pre ++ A :: A :: suf) where
  head := by have := h.head; simpa using this
  last := by
    have := h.last
    rcases suf with _ | ⟨B, suf⟩ <;> simpa using this
  low X hX := by
    rcases List.mem_append.1 hX with hX | hX
    · exact h.low X (List.mem_append_left _ hX)
    · rcases List.mem_cons.1 hX with rfl | hX
      · exact h.low X (by simp)
      · exact h.low X (List.mem_append_right _ hX)
  chain := by
    have hc := h.chain
    rw [List.isChain_split] at hc ⊢
    refine ⟨hc.1, ?_⟩
    rw [List.isChain_cons_cons]
    exact ⟨pieceOK_self (h.inj (by simp)), hc.2⟩

/-- **A configuration can be repeated.** -/
theorem leq_stut {σ : Equiv.Perm (Fin n)} {pre suf : List (Cfg n)} {A : Cfg n}
    (h : Adm σ (pre ++ A :: suf)) : LEq σ (pre ++ A :: suf) (pre ++ A :: A :: suf) := by
  have h' := h.stut
  refine ⟨h, h', ?_⟩
  set K := pre.length + suf.length
  have hK : (pre ++ A :: suf).length = K + 1 := by simp [K]; omega
  have hK' : (pre ++ A :: A :: suf).length = K + 1 + 1 := by simp [K]; omega
  rw [cl_eq σ K _ hK h, cl_eq σ (K + 1) _ hK' h']
  refine deltaEquiv_stutter_all (brd σ K _ hK h) (brd_distinct _ _ _ _ h) pre.length
    (by omega) 1 (brd σ (K + 1) _ hK' h') (brd_distinct _ _ _ _ h') (fun p i => ?_) rfl
  rw [brd_pos, brd_pos, stutIdx_val, getD_stut]

/-! ## Inserting a convex combination -/

lemma getD_ins (pre suf : List (Cfg n)) (A B X : Cfg n)
    (i : Fin (pre.length + suf.length + 1 + 1 + 1)) (p : Fin n) :
    ins (⟨pre.length, by omega⟩ : Fin (pre.length + suf.length + 1))
      (fun i : Fin (pre.length + suf.length + 1 + 1) => (pre ++ A :: B :: suf).getD i.val 0 p)
      (X p) i
      = (pre ++ A :: X :: B :: suf).getD i.val 0 p := by
  unfold ins
  dsimp only
  split_ifs with h1 h2
  · rcases lt_or_eq_of_le h1 with h | h
    · rw [getD_app_left _ _ h, getD_app_left _ _ h]
    · rw [getD_app_right _ _ h.ge, getD_app_right _ _ h.ge, h, Nat.sub_self]; rfl
  · rw [getD_app_right _ _ (by omega), h2, show pre.length + 1 - pre.length = 1 by omega]; rfl
  · rw [getD_app_right _ _ (by omega), getD_app_right _ _ (by omega),
      show i.val - pre.length = (i.val - pre.length - 2) + 1 + 1 by omega,
      show i.val - 1 - pre.length = (i.val - pre.length - 2) + 1 by omega]
    rfl

/-- **A convex combination of consecutive configurations can be inserted between them.** -/
theorem leq_ins {σ : Equiv.Perm (Fin n)} {pre suf : List (Cfg n)} {A B : Cfg n}
    (h : Adm σ (pre ++ A :: B :: suf)) (c : ℝ) (hc : c ∈ Icc (0 : ℝ) 1) :
    LEq σ (pre ++ A :: B :: suf) (pre ++ A :: ((1 - c) • A + c • B) :: B :: suf) := by
  set K := pre.length + suf.length + 1
  have hK : (pre ++ A :: B :: suf).length = K + 1 := by simp [K]; omega
  have hK' : (pre ++ A :: ((1 - c) • A + c • B) :: B :: suf).length = K + 1 + 1 := by
    simp [K]; omega
  set B0 := brd σ K _ hK h
  have hB0 : B0.Distinct := brd_distinct σ K _ hK h
  have ha : (1 / 2 : ℝ) ∈ Ioo (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  set j : Fin K := ⟨pre.length, by omega⟩
  set I := B0.insertAt j (1 / 2) ha c hc
  have hI := insertAt_distinct B0 j (1 / 2) ha c hc hB0
  have eA : ∀ p, B0.pos p j.castSucc = A p := fun p => by
    rw [brd_pos]; simp only [Fin.coe_castSucc, j]
    rw [getD_app_right _ _ le_rfl, Nat.sub_self]; rfl
  have eB : ∀ p, B0.pos p j.succ = B p := fun p => by
    rw [brd_pos]; simp only [Fin.val_succ, j]
    rw [getD_app_right _ _ (by omega), show pre.length + 1 - pre.length = 1 by omega]; rfl
  have hpos : ∀ p (i : Fin (K + 1 + 1)), I.pos p i =
      (pre ++ A :: ((1 - c) • A + c • B) :: B :: suf).getD i.val 0 p := fun p i => by
    simp only [I, insertAt, eA, eB]
    exact getD_ins pre suf A B ((1 - c) • A + c • B) i p
  have hchain : (pre ++ A :: ((1 - c) • A + c • B) :: B :: suf).IsChain PieceOK := by
    rw [← distinctPos_iff_isChain _ hK']
    have := (distinct_iff I).1 hI
    have e : I.pos = fun p (i : Fin (K + 1 + 1)) =>
        (pre ++ A :: ((1 - c) • A + c • B) :: B :: suf).getD i.val 0 p :=
      funext fun p => funext fun i => hpos p i
    rwa [e] at this
  have h' : Adm σ (pre ++ A :: ((1 - c) • A + c • B) :: B :: suf) := by
    refine ⟨by have := h.head; simpa using this, ?_, ?_, hchain⟩
    · have := h.last
      rw [List.getLast?_append, getLast?_cons_ne _ (by simp), getLast?_cons_ne _ (by simp)]
      rwa [List.getLast?_append, getLast?_cons_ne _ (by simp)] at this
    · intro X hX
      rcases List.mem_append.1 hX with hX | hX
      · exact h.low X (List.mem_append_left _ hX)
      · simp only [List.mem_cons] at hX
        rcases hX with rfl | rfl | rfl | hX
        · exact h.low _ (by simp)
        · intro p
          have h1 := h.low A (by simp) p
          have h2 := h.low B (by simp) p
          obtain ⟨hc0, hc1⟩ := hc
          simp only [Pi.add_apply, Pi.smul_apply, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
          nlinarith
        · exact h.low _ (by simp)
        · exact h.low X (by simp [hX])
  refine ⟨h, h', ?_⟩
  rw [cl_eq σ K _ hK h, cl_eq σ (K + 1) _ hK' h']
  refine Relation.EqvGen.trans _ _ _ (deltaEquiv_insertAt B0 j (1 / 2) ha c hc hB0 hI) ?_
  exact deltaEquiv_of_pos_eq I (brd σ (K + 1) _ hK' h') (funext fun p => funext fun i => hpos p i)
    rfl hI (brd_distinct _ _ _ _ h')

/-! ## Straight-line isotopies -/

/-- The list `(1 - s) l + s l'`. -/
noncomputable def lerpL (s : ℝ) (l l' : List (Cfg n)) : List (Cfg n) :=
  List.zipWith (fun X Y => (1 - s) • X + s • Y) l l'

lemma getD_lerpL (s : ℝ) {l l' : List (Cfg n)} (hl : l.length = l'.length) {i : ℕ}
    (hi : i < l.length) : (lerpL s l l').getD i 0 = (1 - s) • l.getD i 0 + s • l'.getD i 0 := by
  rw [List.getD_eq_getElem?_getD, lerpL, List.getElem?_zipWith, List.getD_eq_getElem?_getD,
    List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi,
    List.getElem?_eq_getElem (by omega)]
  rfl

/-- **A straight-line isotopy between lists whose intermediate lists have no bad piece.** -/
theorem leq_iso {σ : Equiv.Perm (Fin n)} {l l' : List (Cfg n)} (h : Adm σ l) (h' : Adm σ l')
    (hl : l.length = l'.length) (hD : ∀ s ∈ Icc (0 : ℝ) 1, (lerpL s l l').IsChain PieceOK) :
    LEq σ l l' := by
  refine ⟨h, h', ?_⟩
  set K := l.length - 1
  have hK : l.length = K + 1 := by have := h.length_pos; omega
  have hK' : l'.length = K + 1 := by omega
  rw [cl_eq σ K _ hK h, cl_eq σ K _ hK' h']
  refine deltaEquiv_of_linear (brd σ K l hK h) (brd σ K l' hK' h') rfl (fun s hs => ?_) _ _
  have hL : (lerpL s l l').length = K + 1 := by simp [lerpL, List.length_zipWith]; omega
  have := (distinctPos_iff_isChain _ hL).2 (hD s hs)
  have e : (fun p (i : Fin (K + 1)) => (lerpL s l l').getD i.val 0 p) =
      fun p i => (1 - s) • (brd σ K l hK h).pos p i + s • (brd σ K l' hK' h').pos p i := by
    funext p i
    rw [brd_pos, brd_pos, getD_lerpL s hl (by have := i.isLt; omega)]; rfl
  rwa [e] at this

/-- **A generic braid is the braid of its list of positions.** -/
theorem leq_genClosure {K : ℕ} (B : GenBraid n K) (hB : B.Distinct) (l : List (Cfg n))
    (hK : l.length = K + 1) (hg : ∀ (i : Fin (K + 1)) p, l.getD i.val 0 p = B.pos p i) :
    ∃ h : Adm B.perm l, DeltaEquiv (B.genClosure hB) (cl B.perm l h) := by
  have hchain : l.IsChain PieceOK := by
    rw [← distinctPos_iff_isChain _ hK]
    have := (distinct_iff B).1 hB
    have e : B.pos = fun p (i : Fin (K + 1)) => l.getD i.val 0 p :=
      funext fun p => funext fun i => (hg i p).symm
    rwa [e] at this
  have h : Adm B.perm l := by
    refine ⟨?_, ?_, ?_, hchain⟩
    · refine head?_eq_of_getD (by omega) (funext fun p => ?_)
      have := hg 0 p
      rw [Fin.val_zero] at this; rw [this, B.pos_zero]; rfl
    · refine getLast?_eq_of_getD (by omega) (funext fun p => ?_)
      have := hg (Fin.last K) p
      simp only [Fin.val_last] at this
      rw [show l.length - 1 = K by omega, this, B.pos_last]; rfl
    · intro X hX p
      obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hX
      have := hg ⟨i, by omega⟩ p
      rw [getD_eq' hi] at this
      rw [this]; exact B.pos_fst_le p _
  refine ⟨h, ?_⟩
  rw [cl_eq _ K l hK h]
  exact deltaEquiv_of_pos_eq B (brd B.perm K l hK h)
    (funext fun p => funext fun i => (hg i p).symm) rfl hB _

end GenBraid

end QOU.MathlibExt.PL
