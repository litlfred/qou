/-
F16u: R-TL injectivity for ALL n, on F18's `TLDiagram` (pre-registration
`f16u_tl_alln_glue_preregistration.md`). Lead: *"Goal: all-n injectivity as a Lean theorem."*

**Main theorem `TL_injective`.** For every n and every q ≠ 0, over any field 𝕜, the operators ρ(d),
with d ranging over the TL_n diagrams, are linearly independent. No genericity hypothesis is used.

ρ is defined from F18's `arcs` with the formula agreed with F20 (F20's own ρ is not yet on main):
  ρ d x y = Π_cups X[x_j, x_j′] · Π_caps E[y_i, y_i′] · Π_through [x_j = y_i],
with X = !![0,−q;1,0] (cup) and E = !![0,1;−q⁻¹,0] (cap) on Bool labels (false = 0, true = 1).
Checked by `#eval` at n = 2: the U diagram gives the block [[−q,1],[1,−q⁻¹]] = X·E, and the identity
diagram gives 1.

F18's encoding (`balGo`, `balanced`, `TLDiagram`, `pairsGo`, `pairs`, `ArcType`, `arcs`, the
`Fintype` instance) is copied verbatim from `rtl_tl_diagrams.lean` (#10718), because probe files are
standalone.

Proof structure (sorry-free, standard axioms):
* `pairsGo` facts, all lengths: `acc_split`, `pos_inv`, `bit_inv` (first ends carry true bits,
  second ends false), `fst_nodup`, `snd_nodup`, `complete` (under balance, every true position is a
  first end and every false position a second end).
* Diagram level: `dsound`, `dpair_disj`; the zero sets `topZ` (first ends of cups) and `botZ`
  (second ends of caps); `recover`: a diagram is determined by (topZ, botZ).
* Pick: x_d = 0 at cup right ends, y_d = 0 at cap right ends. `rho_diag`: the diagonal is ≠ 0.
  `rho_tri`: off the diagonal the key (#cups + #caps)·K + Σ cup first ends − Σ cap second ends
  strictly drops, using B1 (#cups ≤ #zeros) and B2 (first/second-end sums with equality cases).
* `linearIndependent_of_triangular` (F16t, #10729, generalised to any linearly ordered key).
-/
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.List.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic

namespace F16uTL

/-! ## F18's encoding (copied verbatim from `rtl_tl_diagrams.lean`, #10718) -/

def balGo : ℕ → List Bool → Bool
  | c, [] => c == 0
  | c, true :: w => balGo (c + 1) w
  | 0, false :: _ => false
  | c + 1, false :: w => balGo c w

def balanced (w : List Bool) : Bool := balGo 0 w

structure TLDiagram (n m : ℕ) where
  w : List Bool
  len : w.length = n + m
  bal : balanced w = true

theorem TLDiagram.ext' {n m : ℕ} {a b : TLDiagram n m} (h : a.w = b.w) : a = b := by
  cases a; cases b; simp_all

instance (n m : ℕ) : DecidableEq (TLDiagram n m) := fun a b =>
  if h : a.w = b.w then isTrue (TLDiagram.ext' h) else isFalse (fun e => h (e ▸ rfl))

def allLists : ℕ → List (List Bool)
  | 0 => [[]]
  | n + 1 => (allLists n).flatMap fun w => [true :: w, false :: w]

theorem mem_allLists : ∀ w : List Bool, w ∈ allLists w.length
  | [] => by simp [allLists]
  | b :: w => by
    simp only [List.length_cons, allLists, List.mem_flatMap, List.mem_cons]
    refine ⟨w, mem_allLists w, ?_⟩
    cases b <;> simp

def elemsList (n m : ℕ) : List (TLDiagram n m) :=
  (allLists (n + m)).filterMap fun w =>
    if h : w.length = n + m ∧ balanced w = true then some ⟨w, h.1, h.2⟩ else none

theorem mem_elemsList (n m : ℕ) (d : TLDiagram n m) : d ∈ elemsList n m := by
  simp only [elemsList, List.mem_filterMap]
  refine ⟨d.w, d.len ▸ mem_allLists d.w, ?_⟩
  simp [d.len, d.bal]

instance (n m : ℕ) : Fintype (TLDiagram n m) := Fintype.ofList (elemsList n m) (mem_elemsList n m)

def pairsGo : List Bool → ℕ → List ℕ → List (ℕ × ℕ) → List (ℕ × ℕ)
  | [], _, _, acc => acc
  | true :: w, i, st, acc => pairsGo w (i + 1) (i :: st) acc
  | false :: w, i, [], acc => pairsGo w (i + 1) [] acc
  | false :: w, i, s :: st, acc => pairsGo w (i + 1) st ((s, i) :: acc)

def pairs (w : List Bool) : List (ℕ × ℕ) := pairsGo w 0 [] []

inductive ArcType | cap | cup | through
  deriving DecidableEq, Repr

/-- F18's arcs: `(cap, i, i')` bottom–bottom, `(cup, j, j')` top–top, `(through, i, j)`. -/
def TLDiagram.arcs {n m : ℕ} (d : TLDiagram n m) : List (ArcType × ℕ × ℕ) :=
  (pairs d.w).map fun (a, b) =>
    if b < n then (ArcType.cap, a, b)
    else if n ≤ a then (ArcType.cup, n + m - 1 - b, n + m - 1 - a)
    else (ArcType.through, a, n + m - 1 - b)

/-! ## Facts about `pairsGo` -/

theorem acc_split : ∀ (w : List Bool) (i : ℕ) (st : List ℕ) (acc : List (ℕ × ℕ)),
    pairsGo w i st acc = pairsGo w i st [] ++ acc
  | [], _, _, _ => by simp [pairsGo]
  | true :: w, i, st, acc => by simp only [pairsGo]; exact acc_split w _ _ _
  | false :: w, i, [], acc => by simp only [pairsGo]; exact acc_split w _ _ _
  | false :: w, i, s :: st, acc => by
      simp only [pairsGo]
      rw [acc_split w _ _ ((s, i) :: acc), acc_split w _ _ [(s, i)]]
      simp

theorem drop_cons {W w : List Bool} {i : ℕ} {b : Bool} (h : W.drop i = b :: w) :
    W.getD i false = b ∧ W.drop (i + 1) = w ∧ i < W.length := by
  have hlt : i < W.length := by
    by_contra hc; push_neg at hc; rw [List.drop_eq_nil_of_le hc] at h; simp at h
  refine ⟨?_, ?_, hlt⟩
  · have := congrArg List.head? h
    rw [List.head?_drop] at this
    simp [List.getD_eq_getElem?_getD, this]
  · rw [← List.drop_drop, h]; rfl

/-- Positional invariant of new pairs. -/
theorem pos_inv : ∀ (w : List Bool) (i : ℕ) (st : List ℕ),
    ∀ e ∈ pairsGo w i st [], i ≤ e.2 ∧ e.2 < i + w.length ∧ (e.1 ∈ st ∨ (i ≤ e.1 ∧ e.1 < e.2))
  | [], _, _ => by simp [pairsGo]
  | true :: w, i, st => by
      intro e he
      simp only [pairsGo] at he
      obtain ⟨h1, h2, h3⟩ := pos_inv w (i + 1) (i :: st) e he
      refine ⟨by omega, by simp; omega, ?_⟩
      rcases h3 with h | h
      · rcases List.mem_cons.mp h with h | h
        · right; omega
        · left; exact h
      · right; omega
  | false :: w, i, [] => by
      intro e he
      simp only [pairsGo] at he
      obtain ⟨h1, h2, h3⟩ := pos_inv w (i + 1) [] e he
      refine ⟨by omega, by simp; omega, ?_⟩
      rcases h3 with h | h
      · simp at h
      · right; omega
  | false :: w, i, s :: st => by
      intro e he
      simp only [pairsGo] at he
      rw [acc_split] at he
      rcases List.mem_append.mp he with he | he
      · obtain ⟨h1, h2, h3⟩ := pos_inv w (i + 1) st e he
        refine ⟨by omega, by simp; omega, ?_⟩
        rcases h3 with h | h
        · left; exact List.mem_cons_of_mem _ h
        · right; omega
      · simp at he; subst he; simp

/-- Bit soundness against the global word: first ends carry `true`, second ends `false`. -/
theorem bit_inv (W : List Bool) : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), W.drop i = w →
    (∀ s ∈ st, W.getD s false = true) →
    ∀ e ∈ pairsGo w i st [], W.getD e.1 false = true ∧ W.getD e.2 false = false ∧ e.2 < W.length
  | [], _, _, _, _ => by simp [pairsGo]
  | true :: w, i, st, hw, hst => by
      obtain ⟨hb, hw', _⟩ := drop_cons hw
      intro e he
      simp only [pairsGo] at he
      refine bit_inv W w (i + 1) (i :: st) hw' ?_ e he
      intro s hs; rcases List.mem_cons.mp hs with h | h
      · subst h; exact hb
      · exact hst s h
  | false :: w, i, [], hw, _ => by
      obtain ⟨_, hw', _⟩ := drop_cons hw
      intro e he
      simp only [pairsGo] at he
      exact bit_inv W w (i + 1) [] hw' (by simp) e he
  | false :: w, i, s :: st, hw, hst => by
      obtain ⟨hb, hw', hlt⟩ := drop_cons hw
      intro e he
      simp only [pairsGo] at he
      rw [acc_split] at he
      rcases List.mem_append.mp he with he | he
      · exact bit_inv W w (i + 1) st hw' (fun x hx => hst x (List.mem_cons_of_mem _ hx)) e he
      · simp at he; subst he
        exact ⟨hst s (by simp), hb, hlt⟩

/-- Second ends are pairwise distinct. -/
theorem snd_nodup : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), ((pairsGo w i st []).map Prod.snd).Nodup
  | [], _, _ => by simp [pairsGo]
  | true :: w, i, st => by simp only [pairsGo]; exact snd_nodup w _ _
  | false :: w, i, [] => by simp only [pairsGo]; exact snd_nodup w _ _
  | false :: w, i, s :: st => by
      simp only [pairsGo]
      rw [acc_split, List.map_append, List.nodup_append]
      refine ⟨snd_nodup w _ _, by simp, ?_⟩
      intro a ha c hc
      simp at hc; rw [hc]
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp ha
      have := (pos_inv w (i + 1) st e he).1
      omega

/-- First ends are pairwise distinct, and lie on the stack or at later positions. -/
theorem fst_nodup : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), st.Nodup → (∀ s ∈ st, s < i) →
    ((pairsGo w i st []).map Prod.fst).Nodup
  | [], _, _, _, _ => by simp [pairsGo]
  | true :: w, i, st, hnd, hlt => by
      simp only [pairsGo]
      refine fst_nodup w (i + 1) (i :: st) ?_ ?_
      · exact List.nodup_cons.mpr ⟨fun h => by have := hlt i h; omega, hnd⟩
      · intro s hs; rcases List.mem_cons.mp hs with h | h
        · omega
        · have := hlt s h; omega
  | false :: w, i, [], _, _ => by
      simp only [pairsGo]; exact fst_nodup w (i + 1) [] (by simp) (by simp)
  | false :: w, i, s :: st, hnd, hlt => by
      simp only [pairsGo]
      rw [acc_split, List.map_append, List.nodup_append]
      have hnd' := (List.nodup_cons.mp hnd).2
      have hs : s ∉ st := (List.nodup_cons.mp hnd).1
      refine ⟨fst_nodup w (i + 1) st hnd' (fun x hx => by
        have := hlt x (List.mem_cons_of_mem _ hx); omega), by simp, ?_⟩
      intro a ha c hc
      simp at hc; rw [hc]
      obtain ⟨e, he, rfl⟩ := List.mem_map.mp ha
      rcases (pos_inv w (i + 1) st e he).2.2 with h | h
      · intro heq; rw [heq] at h; exact hs h
      · have := hlt s (by simp); omega

/-- Completeness under balance: stack entries get popped, every `true` position is a first end
and every `false` position is a second end. -/
theorem complete : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), balGo st.length w = true →
    (∀ s ∈ st, s ∈ (pairsGo w i st []).map Prod.fst) ∧
    (∀ k < w.length, w.getD k false = true → i + k ∈ (pairsGo w i st []).map Prod.fst) ∧
    (∀ k < w.length, w.getD k false = false → i + k ∈ (pairsGo w i st []).map Prod.snd)
  | [], _, st, hb => by
      simp only [balGo, beq_iff_eq, List.length_eq_zero_iff] at hb
      subst hb; simp
  | true :: w, i, st, hb => by
      simp only [balGo] at hb
      simp only [pairsGo]
      obtain ⟨h1, h2, h3⟩ := complete w (i + 1) (i :: st) (by simpa using hb)
      refine ⟨fun s hs => h1 s (List.mem_cons_of_mem _ hs), ?_, ?_⟩
      · intro k hk hbit
        cases k with
        | zero => simpa using h1 i (by simp)
        | succ k =>
          have := h2 k (by simpa using hk) (by simpa using hbit)
          rwa [show i + 1 + k = i + (k + 1) by omega] at this
      · intro k hk hbit
        cases k with
        | zero => simp at hbit
        | succ k =>
          have := h3 k (by simpa using hk) (by simpa using hbit)
          rwa [show i + 1 + k = i + (k + 1) by omega] at this
  | false :: w, i, [], hb => by simp [balGo] at hb
  | false :: w, i, s :: st, hb => by
      simp only [List.length_cons, balGo] at hb
      simp only [pairsGo]
      obtain ⟨h1, h2, h3⟩ := complete w (i + 1) st hb
      rw [acc_split]
      refine ⟨?_, ?_, ?_⟩
      · intro x hx
        rcases List.mem_cons.mp hx with h | h
        · subst h; simp
        · simp only [List.map_append, List.mem_append]; left; exact h1 x h
      · intro k hk hbit
        cases k with
        | zero => simp at hbit
        | succ k =>
          have := h2 k (by simpa using hk) (by simpa using hbit)
          simp only [List.map_append, List.mem_append]; left
          rwa [show i + 1 + k = i + (k + 1) by omega] at this
      · intro k hk hbit
        cases k with
        | zero => simp
        | succ k =>
          have := h3 k (by simpa using hk) (by simpa using hbit)
          simp only [List.map_append, List.mem_append]; left
          rwa [show i + 1 + k = i + (k + 1) by omega] at this

/-! ## (A) triangular ⇒ independent (F16t, for any linearly ordered key) -/

theorem linearIndependent_of_triangular {ι P 𝕜 β : Type*} [Fintype ι] [Field 𝕜] [LinearOrder β]
    (v : ι → P → 𝕜) (p : ι → P) (κ : ι → β) (hdiag : ∀ d, v d (p d) ≠ 0)
    (htri : ∀ d d', v d' (p d) ≠ 0 → d' = d ∨ κ d' < κ d) : LinearIndependent 𝕜 v := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hg
  by_contra hne
  push_neg at hne
  have hS : (Finset.univ.filter fun d => g d ≠ 0).Nonempty := by
    obtain ⟨d, hd⟩ := hne; exact ⟨d, by simpa using hd⟩
  obtain ⟨d, hdS, hmin⟩ := (Finset.univ.filter fun d => g d ≠ 0).exists_min_image κ hS
  have hgd : g d ≠ 0 := by simpa using hdS
  have hval := congrFun hg (p d)
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hval
  rw [Finset.sum_eq_single d] at hval
  · exact mul_ne_zero hgd (hdiag d) hval
  · intro d' _ hd'
    by_cases hg' : g d' = 0
    · simp [hg']
    · by_cases hv : v d' (p d) = 0
      · simp [hv]
      · rcases htri d d' hv with h | h
        · exact absurd h hd'
        · exact absurd h (not_lt.mpr (hmin d' (by simpa using hg')))
  · intro h; exact absurd (Finset.mem_univ d) h

/-! ## (B) cups/caps against a zero set (ℕ positions) -/

section B

open Finset

def zeroEnd (Z : Finset ℕ) (c : ℕ × ℕ) : ℕ := if c.1 ∈ Z then c.1 else c.2

def Disj (C : Finset (ℕ × ℕ)) : Prop :=
  ∀ c ∈ C, ∀ c' ∈ C, c ≠ c' → c.1 ≠ c'.1 ∧ c.1 ≠ c'.2 ∧ c.2 ≠ c'.1 ∧ c.2 ≠ c'.2

def OneZero (Z : Finset ℕ) (C : Finset (ℕ × ℕ)) : Prop := ∀ c ∈ C, (c.1 ∈ Z ↔ c.2 ∉ Z)

theorem zeroEnd_mem {Z C} (h : OneZero Z C) {c} (hc : c ∈ C) : zeroEnd Z c ∈ Z := by
  unfold zeroEnd; split_ifs with h1
  · exact h1
  · by_contra h2; exact h1 ((h c hc).mpr h2)

theorem zeroEnd_injOn {Z C} (hd : Disj C) : Set.InjOn (zeroEnd Z) C := by
  intro c hc c' hc' heq
  by_contra hne
  obtain ⟨a, b, e, f⟩ := hd c hc c' hc' hne
  unfold zeroEnd at heq
  split_ifs at heq <;> simp_all

theorem B1 {Z C} (hd : Disj C) (h : OneZero Z C) : C.card ≤ Z.card :=
  card_le_card_of_injOn (zeroEnd Z) (fun c hc => zeroEnd_mem h hc) (zeroEnd_injOn hd)

theorem image_zeroEnd {Z C} (hd : Disj C) (h : OneZero Z C) (hcard : C.card = Z.card) :
    C.image (zeroEnd Z) = Z :=
  eq_of_subset_of_card_le (fun z hz => by
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hz; exact zeroEnd_mem h hc)
    (by rw [card_image_of_injOn (zeroEnd_injOn hd), hcard])

theorem sum_zeroEnd {Z C} (hd : Disj C) (h : OneZero Z C) (hcard : C.card = Z.card) :
    ∑ c ∈ C, zeroEnd Z c = ∑ z ∈ Z, z := by
  conv_rhs => rw [← image_zeroEnd hd h hcard]
  rw [sum_image (zeroEnd_injOn hd)]

/-- **B2 (first ends).** Σ first ends ≤ Σ Z; equality forces the first-end set to be Z. -/
theorem B2fst {Z C} (hd : Disj C) (h : OneZero Z C) (hlt : ∀ c ∈ C, c.1 < c.2)
    (hcard : C.card = Z.card) :
    ∑ c ∈ C, c.1 ≤ ∑ z ∈ Z, z ∧ (∑ c ∈ C, c.1 = ∑ z ∈ Z, z → C.image Prod.fst = Z) := by
  have hle : ∀ c ∈ C, c.1 ≤ zeroEnd Z c := by
    intro c hc; unfold zeroEnd; split_ifs
    · exact le_rfl
    · exact (hlt c hc).le
  rw [← sum_zeroEnd hd h hcard]
  refine ⟨sum_le_sum hle, fun heq => ?_⟩
  have := (sum_eq_sum_iff_of_le hle).mp heq
  rw [← image_zeroEnd hd h hcard]
  exact image_congr (fun c hc => this c hc)

/-- **B2 (second ends).** Σ Z ≤ Σ second ends; equality forces the second-end set to be Z. -/
theorem B2snd {Z C} (hd : Disj C) (h : OneZero Z C) (hlt : ∀ c ∈ C, c.1 < c.2)
    (hcard : C.card = Z.card) :
    ∑ z ∈ Z, z ≤ ∑ c ∈ C, c.2 ∧ (∑ c ∈ C, c.2 = ∑ z ∈ Z, z → C.image Prod.snd = Z) := by
  have hle : ∀ c ∈ C, zeroEnd Z c ≤ c.2 := by
    intro c hc; unfold zeroEnd; split_ifs
    · exact (hlt c hc).le
    · exact le_rfl
  rw [← sum_zeroEnd hd h hcard]
  refine ⟨sum_le_sum hle, fun heq => ?_⟩
  have := (sum_eq_sum_iff_of_le hle).mp heq.symm
  rw [← image_zeroEnd hd h hcard]
  exact image_congr (fun c hc => (this c hc).symm)

end B

/-! ## Diagrams in TL_n (n bottom, n top points) -/

section Diagram

open Finset

variable {n : ℕ}

theorem dsound (d : TLDiagram n n) : ∀ e ∈ pairs d.w,
    e.1 < e.2 ∧ e.2 < n + n ∧ d.w.getD e.1 false = true ∧ d.w.getD e.2 false = false := by
  intro e he
  have h1 := pos_inv d.w 0 [] e he
  have h2 := bit_inv d.w d.w 0 [] (by simp) (by simp) e he
  refine ⟨?_, ?_, h2.1, h2.2.1⟩
  · rcases h1.2.2 with h | h
    · simp at h
    · exact h.2
  · have := h2.2.2; rw [d.len] at this; exact this

theorem dfst (d : TLDiagram n n) : ((pairs d.w).map Prod.fst).Nodup :=
  fst_nodup d.w 0 [] (by simp) (by simp)

theorem dsnd (d : TLDiagram n n) : ((pairs d.w).map Prod.snd).Nodup := snd_nodup d.w 0 []

theorem dcomplete (d : TLDiagram n n) :
    (∀ p < n + n, d.w.getD p false = true → p ∈ (pairs d.w).map Prod.fst) ∧
    (∀ p < n + n, d.w.getD p false = false → p ∈ (pairs d.w).map Prod.snd) := by
  have hb : balGo ([] : List ℕ).length d.w = true := by simpa [balanced] using d.bal
  obtain ⟨_, h2, h3⟩ := complete d.w 0 [] hb
  refine ⟨fun p hp hbit => ?_, fun p hp hbit => ?_⟩
  · simpa using h2 p (by rw [d.len]; exact hp) hbit
  · simpa using h3 p (by rw [d.len]; exact hp) hbit

/-- Distinct pairs of a diagram share no endpoint. -/
theorem dpair_disj (d : TLDiagram n n) {e e' : ℕ × ℕ} (he : e ∈ pairs d.w) (he' : e' ∈ pairs d.w)
    (hne : e ≠ e') : e.1 ≠ e'.1 ∧ e.1 ≠ e'.2 ∧ e.2 ≠ e'.1 ∧ e.2 ≠ e'.2 := by
  have s := dsound d e he
  have s' := dsound d e' he'
  refine ⟨fun h => hne (List.inj_on_of_nodup_map (dfst d) he he' h), fun h => ?_, fun h => ?_,
    fun h => hne (List.inj_on_of_nodup_map (dsnd d) he he' h)⟩
  · have := s.2.2.1; rw [h, s'.2.2.2] at this; simp at this
  · have := s.2.2.2; rw [h, s'.2.2.1] at this; simp at this

def cups (d : TLDiagram n n) : Finset (ℕ × ℕ) := ((pairs d.w).filter fun e => n ≤ e.1).toFinset
def caps (d : TLDiagram n n) : Finset (ℕ × ℕ) := ((pairs d.w).filter fun e => e.2 < n).toFinset

theorem mem_cups (d : TLDiagram n n) (e : ℕ × ℕ) : e ∈ cups d ↔ e ∈ pairs d.w ∧ n ≤ e.1 := by
  simp [cups]

theorem mem_caps (d : TLDiagram n n) (e : ℕ × ℕ) : e ∈ caps d ↔ e ∈ pairs d.w ∧ e.2 < n := by
  simp [caps]

theorem disj_sub (d : TLDiagram n n) (C : Finset (ℕ × ℕ)) (hC : ∀ e ∈ C, e ∈ pairs d.w) :
    Disj C := fun e he e' he' hne => dpair_disj d (hC e he) (hC e' he') hne

/-- Top zero set: first ends of cups = the true bits in the top half. -/
def topZ (d : TLDiagram n n) : Finset ℕ := (cups d).image Prod.fst
/-- Bottom zero set: second ends of caps = the false bits in the bottom half. -/
def botZ (d : TLDiagram n n) : Finset ℕ := (caps d).image Prod.snd

theorem mem_topZ (d : TLDiagram n n) (p : ℕ) :
    p ∈ topZ d ↔ n ≤ p ∧ p < n + n ∧ d.w.getD p false = true := by
  constructor
  · intro hp
    obtain ⟨e, he, rfl⟩ := mem_image.mp hp
    obtain ⟨hep, hn⟩ := (mem_cups d e).mp he
    have s := dsound d e hep
    exact ⟨hn, by omega, s.2.2.1⟩
  · rintro ⟨hn, hp, hb⟩
    obtain ⟨e, he, rfl⟩ := List.mem_map.mp ((dcomplete d).1 p hp hb)
    exact mem_image.mpr ⟨e, (mem_cups d e).mpr ⟨he, hn⟩, rfl⟩

theorem mem_botZ (d : TLDiagram n n) (p : ℕ) :
    p ∈ botZ d ↔ p < n ∧ d.w.getD p false = false := by
  constructor
  · intro hp
    obtain ⟨e, he, rfl⟩ := mem_image.mp hp
    obtain ⟨hep, hn⟩ := (mem_caps d e).mp he
    exact ⟨hn, (dsound d e hep).2.2.2⟩
  · rintro ⟨hn, hb⟩
    obtain ⟨e, he, rfl⟩ := List.mem_map.mp ((dcomplete d).2 p (by omega) hb)
    exact mem_image.mpr ⟨e, (mem_caps d e).mpr ⟨he, hn⟩, rfl⟩

/-- **Recovery.** A diagram is determined by its two zero sets. -/
theorem recover (d d' : TLDiagram n n) (ht : topZ d = topZ d') (hb : botZ d = botZ d') :
    d = d' := by
  apply TLDiagram.ext'
  apply List.ext_getElem (by rw [d.len, d'.len])
  intro p hp hp'
  have hpN : p < n + n := by rw [← d.len]; exact hp
  have g1 : d.w[p] = d.w.getD p false := by simp [List.getD_eq_getElem?_getD, hp]
  have g2 : d'.w[p] = d'.w.getD p false := by simp [List.getD_eq_getElem?_getD, hp']
  rw [g1, g2]
  by_cases hn : p < n
  · have h1 := mem_botZ d p
    have h2 := mem_botZ d' p
    rw [hb] at h1
    cases h : d.w.getD p false <;> cases h' : d'.w.getD p false <;> simp_all
  · have h1 := mem_topZ d p
    have h2 := mem_topZ d' p
    rw [ht] at h1
    push_neg at hn
    cases h : d.w.getD p false <;> cases h' : d'.w.getD p false <;> simp_all

theorem card_topZ (d : TLDiagram n n) : (topZ d).card = (cups d).card :=
  card_image_of_injOn fun e he e' he' h =>
    List.inj_on_of_nodup_map (dfst d) ((mem_cups d e).mp he).1 ((mem_cups d e').mp he').1 h

theorem card_botZ (d : TLDiagram n n) : (botZ d).card = (caps d).card :=
  card_image_of_injOn fun e he e' he' h =>
    List.inj_on_of_nodup_map (dsnd d) ((mem_caps d e).mp he).1 ((mem_caps d e').mp he').1 h

theorem sum_topZ (d : TLDiagram n n) : ∑ z ∈ topZ d, z = ∑ c ∈ cups d, c.1 :=
  sum_image fun e he e' he' h =>
    List.inj_on_of_nodup_map (dfst d) ((mem_cups d e).mp he).1 ((mem_cups d e').mp he').1 h

theorem sum_botZ (d : TLDiagram n n) : ∑ z ∈ botZ d, z = ∑ c ∈ caps d, c.2 :=
  sum_image fun e he e' he' h =>
    List.inj_on_of_nodup_map (dsnd d) ((mem_caps d e).mp he).1 ((mem_caps d e').mp he').1 h

/-- Crude bounds used by the key. -/
theorem card_le (d : TLDiagram n n) (C : Finset (ℕ × ℕ)) (hC : ∀ e ∈ C, e ∈ pairs d.w) :
    C.card ≤ n + n := by
  have : C.card ≤ (range (n + n)).card :=
    card_le_card_of_injOn Prod.fst (fun e he => mem_range.mpr (by
      have := dsound d e (hC e he); omega))
      (fun e he e' he' h => List.inj_on_of_nodup_map (dfst d) (hC e he) (hC e' he') h)
  simpa using this

theorem sum_fst_le (d : TLDiagram n n) (C : Finset (ℕ × ℕ)) (hC : ∀ e ∈ C, e ∈ pairs d.w) :
    ∑ c ∈ C, c.1 ≤ (n + n) * (n + n) := by
  calc ∑ c ∈ C, c.1 ≤ ∑ c ∈ C, (n + n) := sum_le_sum fun e he => by
        have := dsound d e (hC e he); omega
    _ = C.card * (n + n) := by rw [sum_const, smul_eq_mul]
    _ ≤ (n + n) * (n + n) := Nat.mul_le_mul_right _ (card_le d C hC)

theorem sum_snd_le (d : TLDiagram n n) (C : Finset (ℕ × ℕ)) (hC : ∀ e ∈ C, e ∈ pairs d.w) :
    ∑ c ∈ C, c.2 ≤ (n + n) * (n + n) := by
  calc ∑ c ∈ C, c.2 ≤ ∑ c ∈ C, (n + n) := sum_le_sum fun e he => by
        have := dsound d e (hC e he); omega
    _ = C.card * (n + n) := by rw [sum_const, smul_eq_mul]
    _ ≤ (n + n) * (n + n) := Nat.mul_le_mul_right _ (card_le d C hC)

end Diagram

/-! ## ρ (formula agreed with F20) and the triangular pick -/

section Rho

open Finset

variable {𝕜 : Type*} [Field 𝕜] {n : ℕ}

/-- cup X = !![0,−q;1,0] and cap E = !![0,1;−q⁻¹,0] on Bool labels (false = 0, true = 1). -/
def Xf (q : 𝕜) : Bool → Bool → 𝕜
  | false, true => -q
  | true, false => 1
  | _, _ => 0

def Ef (q : 𝕜) : Bool → Bool → 𝕜
  | false, true => 1
  | true, false => -q⁻¹
  | _, _ => 0

theorem Xf_ne_zero (q : 𝕜) (hq : q ≠ 0) (u v : Bool) : Xf q u v ≠ 0 ↔ u ≠ v := by
  cases u <;> cases v <;> simp [Xf, hq]

theorem Ef_ne_zero (q : 𝕜) (hq : q ≠ 0) (u v : Bool) : Ef q u v ≠ 0 ↔ u ≠ v := by
  cases u <;> cases v <;> simp [Ef, hq]

def factor (q : 𝕜) (x y : ℕ → Bool) : ArcType × ℕ × ℕ → 𝕜
  | (ArcType.cap, i, i') => Ef q (y i) (y i')
  | (ArcType.cup, j, j') => Xf q (x j) (x j')
  | (ArcType.through, i, j) => if x j = y i then 1 else 0

/-- ρ(d)[x, y] = Π_cups X[x_j, x_j′] · Π_caps E[y_i, y_i′] · Π_through [x_j = y_i]. -/
def rho (q : 𝕜) (d : TLDiagram n n) (x y : ℕ → Bool) : 𝕜 := (d.arcs.map (factor q x y)).prod

/-- The pick: 0 (false) at cup right ends on top, at cap right ends on the bottom. -/
def xP (d : TLDiagram n n) (j : ℕ) : Bool := decide (n + n - 1 - j ∉ topZ d)
def yP (d : TLDiagram n n) (i : ℕ) : Bool := decide (i ∉ botZ d)

/-- A pair's factor, unfolded. -/
theorem factor_pair (q : 𝕜) (x y : ℕ → Bool) (a b : ℕ) :
    factor q x y (if b < n then (ArcType.cap, a, b)
      else if n ≤ a then (ArcType.cup, n + n - 1 - b, n + n - 1 - a)
      else (ArcType.through, a, n + n - 1 - b)) =
    if b < n then Ef q (y a) (y b) else if n ≤ a then Xf q (x (n + n - 1 - b)) (x (n + n - 1 - a))
      else if x (n + n - 1 - b) = y a then 1 else 0 := by
  split_ifs <;> simp [factor, *]

theorem rho_factor_ne_zero (q : 𝕜) (d : TLDiagram n n) (x y : ℕ → Bool) (h : rho q d x y ≠ 0)
    (e : ℕ × ℕ) (he : e ∈ pairs d.w) :
    (if e.2 < n then Ef q (y e.1) (y e.2) else if n ≤ e.1 then
      Xf q (x (n + n - 1 - e.2)) (x (n + n - 1 - e.1))
      else if x (n + n - 1 - e.2) = y e.1 then 1 else 0) ≠ 0 := by
  intro h0
  apply h
  apply List.prod_eq_zero
  simp only [TLDiagram.arcs, List.map_map, List.mem_map, Function.comp]
  refine ⟨e, he, ?_⟩
  obtain ⟨a, b⟩ := e
  rw [← h0, ← factor_pair]

theorem rho_diag (q : 𝕜) (hq : q ≠ 0) (d : TLDiagram n n) : rho q d (xP d) (yP d) ≠ 0 := by
  apply List.prod_ne_zero
  simp only [TLDiagram.arcs, List.map_map, List.mem_map, Function.comp, not_exists, not_and]
  intro e he h0
  obtain ⟨a, b⟩ := e
  rw [factor_pair] at h0
  obtain ⟨hab, hbN, hba, hbb⟩ := dsound d (a, b) he
  simp only at hab hbN hba hbb
  -- a is a first end (bit true), b a second end (bit false)
  have ha_top : n ≤ a → a ∈ topZ d := fun h => (mem_topZ d a).mpr ⟨h, by omega, hba⟩
  have hb_ntop : b ∉ topZ d := fun h => by have := ((mem_topZ d b).mp h).2.2; simp_all
  have ha_nbot : a ∉ botZ d := fun h => by have := ((mem_botZ d a).mp h).2; simp_all
  have hb_bot : b < n → b ∈ botZ d := fun h => (mem_botZ d b).mpr ⟨h, hbb⟩
  have e1 : n + n - 1 - (n + n - 1 - b) = b := by omega
  have e2 : n + n - 1 - (n + n - 1 - a) = a := by omega
  simp only at h0
  split_ifs at h0 with h1 h2 h3
  · exact (Ef_ne_zero q hq _ _).mpr (by simp [yP, ha_nbot, hb_bot h1]) h0
  · exact (Xf_ne_zero q hq _ _).mpr (by simp [xP, e1, e2, hb_ntop, ha_top h2]) h0
  · simp at h0
  · exact h3 (by simp [xP, yP, e1, hb_ntop, ha_nbot])

/-- The key: (#cups + #caps)·K + Σ cup first ends − Σ cap second ends. -/
def key (d : TLDiagram n n) : ℤ :=
  ((cups d).card + (caps d).card : ℤ) * (2 * ((n + n) * (n + n)) + 1)
    + (∑ c ∈ cups d, c.1 : ℕ) - (∑ c ∈ caps d, c.2 : ℕ)

theorem rho_tri (q : 𝕜) (hq : q ≠ 0) (d d' : TLDiagram n n)
    (h : rho q d' (xP d) (yP d) ≠ 0) : d' = d ∨ key d' < key d := by
  -- every cup of d' meets topZ d once, every cap of d' meets botZ d once
  have hcup : OneZero (topZ d) (cups d') := by
    intro e he
    obtain ⟨hep, hn⟩ := (mem_cups d' e).mp he
    have s := dsound d' e hep
    have hf := rho_factor_ne_zero q d' (xP d) (yP d) h e hep
    rw [if_neg (by omega), if_pos hn, Xf_ne_zero q hq] at hf
    have e1 : n + n - 1 - (n + n - 1 - e.2) = e.2 := by omega
    have e2 : n + n - 1 - (n + n - 1 - e.1) = e.1 := by omega
    simp only [xP, e1, e2, ne_eq, decide_eq_decide] at hf
    tauto
  have hcap : OneZero (botZ d) (caps d') := by
    intro e he
    obtain ⟨hep, hn⟩ := (mem_caps d' e).mp he
    have hf := rho_factor_ne_zero q d' (xP d) (yP d) h e hep
    rw [if_pos hn, Ef_ne_zero q hq] at hf
    simp only [yP, ne_eq, decide_eq_decide] at hf
    tauto
  have dc' := disj_sub d' (cups d') fun e he => ((mem_cups d' e).mp he).1
  have dk' := disj_sub d' (caps d') fun e he => ((mem_caps d' e).mp he).1
  have ltc' : ∀ c ∈ cups d', c.1 < c.2 := fun c hc => (dsound d' c ((mem_cups d' c).mp hc).1).1
  have ltk' : ∀ c ∈ caps d', c.1 < c.2 := fun c hc => (dsound d' c ((mem_caps d' c).mp hc).1).1
  have b1 := B1 dc' hcup
  have b1' := B1 dk' hcap
  rw [card_topZ] at b1
  rw [card_botZ] at b1'
  have bt := sum_fst_le d (cups d) fun e he => ((mem_cups d e).mp he).1
  have bt' := sum_fst_le d' (cups d') fun e he => ((mem_cups d' e).mp he).1
  have bk := sum_snd_le d (caps d) fun e he => ((mem_caps d e).mp he).1
  have bk' := sum_snd_le d' (caps d') fun e he => ((mem_caps d' e).mp he).1
  by_cases hlt : (cups d').card + (caps d').card < (cups d).card + (caps d).card
  · right
    unfold key
    have hK : ((cups d').card + (caps d').card : ℤ) + 1 ≤ (cups d).card + (caps d).card := by
      exact_mod_cast hlt
    have c1 : ((∑ c ∈ cups d', c.1 : ℕ) : ℤ) ≤ (n + n) * (n + n) := by exact_mod_cast bt'
    have c2 : ((∑ c ∈ caps d, c.2 : ℕ) : ℤ) ≤ (n + n) * (n + n) := by exact_mod_cast bk
    have c3 : (0 : ℤ) ≤ (∑ c ∈ cups d, c.1 : ℕ) := by positivity
    have c4 : (0 : ℤ) ≤ (∑ c ∈ caps d', c.2 : ℕ) := by positivity
    have hKpos : (0 : ℤ) ≤ 2 * ((n + n) * (n + n)) + 1 := by positivity
    have hprod := mul_nonneg (sub_nonneg.mpr hK) hKpos
    nlinarith
  · -- equal counts
    have hc : (cups d').card = (topZ d).card := by rw [card_topZ]; omega
    have hk : (caps d').card = (botZ d).card := by rw [card_botZ]; omega
    obtain ⟨st, steq⟩ := B2fst dc' hcup ltc' hc
    obtain ⟨sk, skeq⟩ := B2snd dk' hcap ltk' hk
    rw [sum_topZ] at st steq
    rw [sum_botZ] at sk skeq
    by_cases heq : ∑ c ∈ cups d', c.1 = ∑ c ∈ cups d, c.1 ∧ ∑ c ∈ caps d', c.2 = ∑ c ∈ caps d, c.2
    · left
      apply recover
      · exact steq heq.1
      · exact skeq heq.2
    · right
      unfold key
      have hcc : (cups d').card = (cups d).card := by rw [card_topZ] at hc; exact hc
      have hkk : (caps d').card = (caps d).card := by rw [card_botZ] at hk; exact hk
      rw [hcc, hkk]
      have : (∑ c ∈ cups d', c.1 : ℕ) < ∑ c ∈ cups d, c.1 ∨
          (∑ c ∈ caps d, c.2 : ℕ) < ∑ c ∈ caps d', c.2 := by
        by_contra hh; push_neg at hh; exact heq ⟨by omega, by omega⟩
      rcases this with h1 | h1
      · have : ((∑ c ∈ cups d', c.1 : ℕ) : ℤ) < (∑ c ∈ cups d, c.1 : ℕ) := by exact_mod_cast h1
        have : ((∑ c ∈ caps d, c.2 : ℕ) : ℤ) ≤ (∑ c ∈ caps d', c.2 : ℕ) := by exact_mod_cast sk
        linarith
      · have : ((∑ c ∈ cups d', c.1 : ℕ) : ℤ) ≤ (∑ c ∈ cups d, c.1 : ℕ) := by exact_mod_cast st
        have : ((∑ c ∈ caps d, c.2 : ℕ) : ℤ) < (∑ c ∈ caps d', c.2 : ℕ) := by exact_mod_cast h1
        linarith

/-- **R-TL injectivity, all n.** For every n and every q ≠ 0 (any field), the operators ρ(d),
d ranging over the TL_n diagrams, are linearly independent. -/
theorem TL_injective (q : 𝕜) (hq : q ≠ 0) (n : ℕ) :
    LinearIndependent 𝕜 (fun (d : TLDiagram n n) (xy : (ℕ → Bool) × (ℕ → Bool)) =>
      rho q d xy.1 xy.2) :=
  linearIndependent_of_triangular _ (fun d => (xP d, yP d)) key
    (fun d => rho_diag q hq d) (fun d d' h => rho_tri q hq d d' h)

end Rho

end F16uTL
