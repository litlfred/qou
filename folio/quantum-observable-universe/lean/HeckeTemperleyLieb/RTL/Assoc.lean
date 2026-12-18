/-
R-TL, G-assoc (route (a)): layers L1, L1b and L2 (walk part).

Plan (see `computations/probes/mtower/rtl_gassoc_preregistration.md`):
* L1 (done): for a balanced word `w`, `partner w` is a fixed-point-free involution on
  `[0, w.length)` that swaps the two ends of every arc of `pairs w`.
* L1b (done): arcs never cross (`noncross`); conversely a fixed-point-free non-crossing involution is
  the matching of its word (`ofInvol`, `wordOf_partner`).
* L2 (walk part done): the gluing walk of `TLDiagram.comp` leaves the middle within `m + 1` steps and
  its endpoint map is a fixed-point-free involution of the outer points (`endOf_spec`,
  `compPartner_invol`). So `comp` is `some` as soon as that involution is non-crossing
  (`comp_isSome_of_nonCross`). Still to do in L2: loop cycles vs `countLoops`.
* L3: the composite matching is non-crossing (planarity).
* L4: associativity — both bracketings equal the endpoint map / cycle count of the 4-layer gluing.

Builds on F16's general `pairsGo` lemmas (`RTL.Inj.pos_inv`, `bit_inv`, `fst_nodup`, `snd_nodup`,
`complete`). Sorry-free; standard axioms.
-/
import HeckeTemperleyLieb.RTL.Injective

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

namespace RTL

namespace Assoc

open Inj Pairs

/-- `find?` returns the unique element satisfying the predicate. -/
theorem find?_eq_of_unique {α : Type*} (P : α → Bool) :
    ∀ (l : List α) (x : α), x ∈ l → P x = true → (∀ y ∈ l, P y = true → y = x) → l.find? P = some x
  | [], _, hx, _, _ => by simp at hx
  | a :: l, x, hx, hPx, hu => by
    by_cases ha : P a = true
    · have hax := hu a (by simp) ha
      subst hax
      simp only [List.find?_cons, ha]
    · simp only [List.find?_cons, Bool.not_eq_true] at ha ⊢
      rw [ha]
      rcases List.mem_cons.mp hx with h | h
      · subst h; rw [ha] at hPx; exact absurd hPx (by simp)
      · exact find?_eq_of_unique P l x h hPx fun y hy hPy => hu y (by simp [hy]) hPy

/-- Soundness of the arcs of any word: first end < second end < length, with the bits `true`/`false`. -/
theorem wsound (w : List Bool) : ∀ e ∈ pairs w,
    e.1 < e.2 ∧ e.2 < w.length ∧ w.getD e.1 false = true ∧ w.getD e.2 false = false := by
  intro e he
  have h1 := pos_inv w 0 [] e he
  have h2 := bit_inv w w 0 [] (by simp) (by simp) e he
  refine ⟨?_, h2.2.2, h2.1, h2.2.1⟩
  rcases h1.2.2 with h | h
  · simp at h
  · exact h.2

theorem wfst (w : List Bool) : ((pairs w).map Prod.fst).Nodup := fst_nodup w 0 [] (by simp) (by simp)

theorem wsnd (w : List Bool) : ((pairs w).map Prod.snd).Nodup := snd_nodup w 0 []

/-- The unique arc of `w` touching position `p`. -/
theorem arc_unique (w : List Bool) {e e' : ℕ × ℕ} (he : e ∈ pairs w) (he' : e' ∈ pairs w)
    {p : ℕ} (hp : e.1 = p ∨ e.2 = p) (hp' : e'.1 = p ∨ e'.2 = p) : e' = e := by
  have s := wsound w e he
  have s' := wsound w e' he'
  rcases hp with h | h <;> rcases hp' with h' | h'
  · exact List.inj_on_of_nodup_map (wfst w) he' he (h'.trans h.symm)
  · exfalso; have := s.2.2.1; rw [h, ← h', s'.2.2.2] at this; simp at this
  · exfalso; have := s.2.2.2; rw [h, ← h', s'.2.2.1] at this; simp at this
  · exact List.inj_on_of_nodup_map (wsnd w) he' he (h'.trans h.symm)

theorem find_arc (w : List Bool) {e : ℕ × ℕ} (he : e ∈ pairs w) {p : ℕ} (hp : e.1 = p ∨ e.2 = p) :
    (pairs w).find? (fun e => e.1 == p || e.2 == p) = some e := by
  refine find?_eq_of_unique _ _ e he (by rcases hp with h | h <;> simp [h]) fun y hy hPy => ?_
  exact arc_unique w he hy hp (by simpa using hPy)

/-- `partner` sends the first end of an arc to its second end. -/
theorem partner_fst (w : List Bool) {e : ℕ × ℕ} (he : e ∈ pairs w) : partner w e.1 = e.2 := by
  unfold partner
  rw [find_arc w he (Or.inl rfl)]
  simp

/-- `partner` sends the second end of an arc to its first end. -/
theorem partner_snd (w : List Bool) {e : ℕ × ℕ} (he : e ∈ pairs w) : partner w e.2 = e.1 := by
  unfold partner
  rw [find_arc w he (Or.inr rfl)]
  have := (wsound w e he).1
  simp [Nat.ne_of_lt this]

/-- Every position of a balanced word is an end of some arc. -/
theorem covered (w : List Bool) (hb : balanced w = true) {p : ℕ} (hp : p < w.length) :
    ∃ e ∈ pairs w, e.1 = p ∨ e.2 = p := by
  have hb' : balGo ([] : List ℕ).length w = true := by simpa [balanced] using hb
  obtain ⟨_, h2, h3⟩ := complete w 0 [] hb'
  cases hbit : w.getD p false
  · obtain ⟨a, ha⟩ : ∃ a, (a, p) ∈ pairsGo w 0 [] [] := by simpa using h3 p hp hbit
    exact ⟨(a, p), ha, Or.inr rfl⟩
  · obtain ⟨b, hb⟩ : ∃ b, (p, b) ∈ pairsGo w 0 [] [] := by simpa using h2 p hp hbit
    exact ⟨(p, b), hb, Or.inl rfl⟩

/-- L1: on a balanced word, `partner` is a fixed-point-free involution of `[0, length)`. -/
theorem partner_invol (w : List Bool) (hb : balanced w = true) {p : ℕ} (hp : p < w.length) :
    partner w (partner w p) = p ∧ partner w p ≠ p ∧ partner w p < w.length := by
  obtain ⟨e, he, h⟩ := covered w hb hp
  have s := wsound w e he
  rcases h with rfl | rfl
  · rw [partner_fst w he, partner_snd w he]
    exact ⟨rfl, by omega, s.2.1⟩
  · rw [partner_snd w he, partner_fst w he]
    exact ⟨rfl, by omega, by omega⟩

/-! ### L1b: non-crossing -/

/-- Stack discipline: arcs produced by `pairsGo` never cross, given a strictly decreasing stack of
earlier positions. -/
theorem noncross_go : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), st.Pairwise (· > ·) →
    (∀ s ∈ st, s < i) → ∀ e ∈ pairsGo w i st [], ∀ e' ∈ pairsGo w i st [],
      ¬(e.1 < e'.1 ∧ e'.1 < e.2 ∧ e.2 < e'.2)
  | [], _, _, _, _ => by simp [pairsGo]
  | true :: w, i, st, hs, hlt => by
      simp only [pairsGo]
      refine noncross_go w (i + 1) (i :: st) ?_ ?_
      · exact List.Pairwise.cons (fun a ha => hlt a ha) hs
      · intro a ha; rcases List.mem_cons.mp ha with h | h
        · omega
        · have := hlt a h; omega
  | false :: w, i, [], _, _ => by
      simp only [pairsGo]
      exact noncross_go w (i + 1) [] (by simp) (by simp)
  | false :: w, i, s :: st, hs, hlt => by
      simp only [pairsGo]
      rw [acc_split]
      have hs' := (List.pairwise_cons.mp hs)
      have ih := noncross_go w (i + 1) st hs'.2 (fun a ha => by
        have := hlt a (List.mem_cons_of_mem _ ha); omega)
      have hsi : s < i := hlt s (by simp)
      intro e he e' he'
      rcases List.mem_append.mp he with he | he <;> rcases List.mem_append.mp he' with he' | he'
      · exact ih e he e' he'
      · -- e old, e' = (s, i): e.2 > i, so e.2 < e'.2 = i is impossible
        simp at he'; subst he'
        have := (pos_inv w (i + 1) st e he).1
        omega
      · -- e = (s, i), e' old: s < e'.1 < i forces e'.1 ∈ st, below s
        simp at he; subst he
        rintro ⟨h1, h2, h3⟩
        rcases (pos_inv w (i + 1) st e' he').2.2 with h | h
        · have := hs'.1 _ h; omega
        · omega
      · simp at he he'; subst he; subst he'; omega

/-- L1b: the arcs of any word are non-crossing. -/
theorem noncross (w : List Bool) {e e' : ℕ × ℕ} (he : e ∈ pairs w) (he' : e' ∈ pairs w) :
    ¬(e.1 < e'.1 ∧ e'.1 < e.2 ∧ e.2 < e'.2) :=
  noncross_go w 0 [] (by simp) (by simp) e he e' he'

/-! ### L1b, part 2: a non-crossing involution is the matching of a balanced word -/

/-- A fixed-point-free involution of `[0, N)`. -/
def IsInvol (N : ℕ) (π : ℕ → ℕ) : Prop :=
  ∀ p < N, π p < N ∧ π p ≠ p ∧ π (π p) = p

/-- No two arcs `(a, π a)`, `(b, π b)` cross. -/
def NonCross (N : ℕ) (π : ℕ → ℕ) : Prop :=
  ∀ a < N, ∀ b < N, a < π a → b < π b → ¬(a < b ∧ b < π a ∧ π a < π b)

/-- The word of an involution: position `p` opens an arc iff its partner is later. -/
def wordOf (N : ℕ) (π : ℕ → ℕ) : List Bool := (List.range N).map fun p => decide (p < π p)

theorem wordOf_length (N : ℕ) (π : ℕ → ℕ) : (wordOf N π).length = N := by simp [wordOf]

theorem wordOf_getD (N : ℕ) (π : ℕ → ℕ) {p : ℕ} (hp : p < N) :
    (wordOf N π).getD p false = decide (p < π p) := by
  simp [wordOf, List.getD_eq_getElem?_getD, hp]

/-- The stack run of `pairsGo` on the word of a non-crossing involution. The stack holds exactly the
positions opened before `i` whose partner is at or after `i`, in decreasing order. -/
theorem ofInvol_go (W : List Bool) (π : ℕ → ℕ) (hI : IsInvol W.length π)
    (hX : NonCross W.length π) (hW : ∀ p < W.length, W.getD p false = decide (p < π p)) :
    ∀ (w : List Bool) (i : ℕ) (st : List ℕ), W.drop i = w → i ≤ W.length →
      st.Pairwise (· > ·) → (∀ s ∈ st, s < i ∧ i ≤ π s) →
      (∀ p < i, i ≤ π p → p ∈ st) →
      balGo st.length w = true ∧ (∀ s ∈ st, (s, π s) ∈ pairsGo w i st []) ∧
        (∀ p, i ≤ p → p < W.length → p < π p → (p, π p) ∈ pairsGo w i st [])
  | [], i, st, hw, hi, _, hst, _ => by
      have hiN : W.length ≤ i := by
        by_contra hc; push_neg at hc
        have : (W.drop i).length = W.length - i := List.length_drop
        rw [hw] at this; simp at this; omega
      have hnil : st = [] := by
        rcases st with _ | ⟨s, st⟩
        · rfl
        · exfalso
          obtain ⟨h1, h2⟩ := hst s (by simp)
          have := (hI s (by omega)).1
          omega
      subst hnil
      refine ⟨by simp [balGo], by simp, fun p hp hpN _ => by omega⟩
  | b :: w, i, st, hw, _, hpw, hst, hcomp => by
      obtain ⟨hb, hw', hiN⟩ := drop_cons hw
      rw [hW i hiN] at hb
      obtain ⟨hπN, hπne, hππ⟩ := hI i hiN
      cases hdec : decide (i < π i)
      · -- `i` closes the arc from `a = π i`
        rw [hdec] at hb; subst hb
        have hai : π i < i := by
          have : ¬ i < π i := by simpa using hdec
          omega
        set a := π i with ha_def
        have haS : a ∈ st := hcomp a hai (by rw [hππ])
        obtain ⟨s, rest, rfl⟩ : ∃ s rest, st = s :: rest := by
          rcases st with _ | ⟨s, rest⟩
          · simp at haS
          · exact ⟨s, rest, rfl⟩
        have hpw' := List.pairwise_cons.mp hpw
        have hsa : s = a := by
          rcases List.mem_cons.mp haS with h | h
          · exact h.symm
          · exfalso
            have has : a < s := hpw'.1 a h
            obtain ⟨hs1, hs2⟩ := hst s (by simp)
            have hsne : π s ≠ i := by
              intro h'; have := congrArg π h'; rw [(hI s (by omega)).2.2] at this
              omega
            have hsN : s < W.length := by omega
            have haN : a < W.length := by omega
            exact hX a haN s hsN (by rw [hππ]; exact hai) (by omega)
              ⟨has, by rw [hππ]; exact hs1, by rw [hππ]; omega⟩
        subst hsa
        simp only [pairsGo]
        rw [acc_split]
        have ih := ofInvol_go W π hI hX hW w (i + 1) rest hw' (by omega) hpw'.2
          (fun s hs => by
            obtain ⟨h1, h2⟩ := hst s (List.mem_cons_of_mem _ hs)
            have hsa : s < π i := hpw'.1 s hs
            refine ⟨by omega, ?_⟩
            rcases Nat.lt_or_ge i (π s) with h | h
            · omega
            · exfalso
              have : π s = i := by omega
              have := congrArg π this; rw [(hI s (by omega)).2.2] at this; omega)
          (fun p hp hp2 => by
            have hpi : p ≠ i := by intro h; subst h; omega
            have hmem := hcomp p (by omega) (by omega)
            rcases List.mem_cons.mp hmem with h | h
            · exfalso; subst h; rw [hππ] at hp2; omega
            · exact h)
        refine ⟨by simpa [balGo] using ih.1, ?_, ?_⟩
        · intro s hs
          rcases List.mem_cons.mp hs with h | h
          · subst h; rw [hππ]; simp
          · exact List.mem_append_left _ (ih.2.1 s h)
        · intro p hp hpN hpp
          have : p ≠ i := by intro h; subst h; omega
          exact List.mem_append_left _ (ih.2.2 p (by omega) hpN hpp)
      · -- `i` opens an arc
        rw [hdec] at hb; subst hb
        have hlt : i < π i := by simpa using hdec
        simp only [pairsGo]
        have ih := ofInvol_go W π hI hX hW w (i + 1) (i :: st) hw' (by omega)
          (List.Pairwise.cons (fun a ha => (hst a ha).1) hpw)
          (fun s hs => by
            rcases List.mem_cons.mp hs with h | h
            · subst h; omega
            · obtain ⟨h1, h2⟩ := hst s h
              refine ⟨by omega, ?_⟩
              rcases Nat.lt_or_ge i (π s) with h' | h'
              · omega
              · exfalso
                have : π s = i := by omega
                have := congrArg π this; rw [(hI s (by omega)).2.2] at this; omega)
          (fun p hp hp2 => by
            rcases Nat.lt_or_ge p i with h | h
            · exact List.mem_cons_of_mem _ (hcomp p h (by omega))
            · have : p = i := by omega
              subst this; simp)
        refine ⟨by simpa [balGo] using ih.1, fun s hs => ih.2.1 s (List.mem_cons_of_mem _ hs), ?_⟩
        intro p hp hpN hpp
        rcases Nat.lt_or_ge i p with h | h
        · exact ih.2.2 p (by omega) hpN hpp
        · have : p = i := by omega
          subst this; exact ih.2.1 p (by simp)

/-- L1b (converse): the word of a fixed-point-free non-crossing involution of `[0, N)` is balanced,
and its `partner` map recovers the involution. -/
theorem ofInvol (N : ℕ) (π : ℕ → ℕ) (hI : IsInvol N π) (hX : NonCross N π) :
    balanced (wordOf N π) = true ∧ ∀ p < N, partner (wordOf N π) p = π p := by
  have hL := wordOf_length N π
  have hI' : IsInvol (wordOf N π).length π := by rw [hL]; exact hI
  have hX' : NonCross (wordOf N π).length π := by rw [hL]; exact hX
  have hW : ∀ p < (wordOf N π).length, (wordOf N π).getD p false = decide (p < π p) := by
    intro p hp; rw [hL] at hp; exact wordOf_getD N π hp
  obtain ⟨hbal, -, hmem⟩ := ofInvol_go (wordOf N π) π hI' hX' hW (wordOf N π) 0 [] (by simp)
    (by omega) (by simp) (by simp) (by simp)
  refine ⟨by simpa [balanced] using hbal, fun p hp => ?_⟩
  obtain ⟨hπN, hπne, hππ⟩ := hI p hp
  rcases Nat.lt_or_ge p (π p) with h | h
  · exact partner_fst _ (e := (p, π p)) (hmem p (by omega) (by omega) h)
  · have hq : π p < π (π p) := by rw [hππ]; omega
    have := partner_snd _ (e := (π p, π (π p))) (hmem (π p) (by omega) (by omega) hq)
    simpa [hππ] using this

/-- A balanced word is the word of its own `partner` involution. -/
theorem wordOf_partner (w : List Bool) (hb : balanced w = true) :
    wordOf w.length (partner w) = w := by
  apply List.ext_getElem (by simp [wordOf])
  intro p h1 h2
  simp only [wordOf, List.getElem_map, List.getElem_range]
  obtain ⟨e, he, hp⟩ := covered w hb h2
  have s := wsound w e he
  have hget : ∀ q (hq : q < w.length), w[q] = w.getD q false := fun q hq => by
    simp [List.getD_eq_getElem?_getD, hq]
  rcases hp with rfl | rfl
  · rw [partner_fst w he, hget _ h2, s.2.2.1]; simp [s.1]
  · rw [partner_snd w he, hget _ h2, s.2.2.2]; simp; omega

/-! ### L2: the gluing walk

The walk of `compRaw` alternates the two partner maps between middle points. We prove, for any two
maps with the involution properties of `P1` and `P2`, that a walk started at an outer point reaches an
outer point within `m + 1` steps, and that the resulting endpoint map is a fixed-point-free involution
of the outer points. -/

section Walk

variable (f1 f2 : Pt → Pt) (m : ℕ) (D : Bool → Pt → Prop)

/-- `F true = f1`, `F false = f2`. -/
def F (b : Bool) : Pt → Pt := if b then f1 else f2

/-- The flag at time `t` of a walk whose first step uses `F b`. -/
def bAt (b : Bool) (t : ℕ) : Bool := if t % 2 = 0 then b else !b

/-- The points of the walk from `x`, first step `F b`, then alternating. -/
def alt (b : Bool) (x : Pt) : ℕ → Pt
  | 0 => x
  | t + 1 => F f1 f2 (bAt b t) (alt b x t)

/-- A middle point with index below `m`. -/
def IsMid : Pt → Prop
  | .mid j => j < m
  | _ => False

/-- The two maps are fixed-point-free involutions on their domains `D true`, `D false`, and both
domains contain every middle point below `m` and no other middle point. -/
structure WalkHyp : Prop where
  inv : ∀ b x, D b x → D b (F f1 f2 b x) ∧ F f1 f2 b (F f1 f2 b x) = x ∧ F f1 f2 b x ≠ x
  mid : ∀ b x, IsMid m x → D b x
  midValid : ∀ b j, D b (.mid j) → j < m
  /-- An outer point of `D b` is fixed by the other map. -/
  fix : ∀ b x, D b x → (∀ j, x ≠ .mid j) → F f1 f2 (!b) x = x
  /-- Outer points of `D true` are bottom points, of `D false` top points. -/
  side : ∀ b x, D b x → (∀ j, x ≠ .mid j) → (match x with | .top _ => false | _ => true) = b

variable {f1 f2 m D}

theorem alt_succ (b : Bool) (x : Pt) (t : ℕ) :
    alt f1 f2 b x (t + 1) = F f1 f2 (bAt b t) (alt f1 f2 b x t) := rfl

theorem bAt_succ (b : Bool) (t : ℕ) : bAt b (t + 1) = !bAt b t := by
  unfold bAt
  rcases Nat.mod_two_eq_zero_or_one t with h | h <;> simp [h, Nat.add_mod]

theorem bAt_eq_of_mod (b : Bool) {s t : ℕ} (h : s % 2 = t % 2) : bAt b s = bAt b t := by
  unfold bAt; rw [h]

theorem IsMid.eq {x : Pt} (h : IsMid m x) : ∃ j, x = .mid j ∧ j < m := by
  cases x with
  | bot i => exact absurd h id
  | mid j => exact ⟨j, rfl, h⟩
  | top l => exact absurd h id

/-- A walk from `x₀` never revisits a point before it leaves the middle. -/
theorem noRepeat (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0)
    (hnm : ¬ IsMid m x0) (hfix : F f1 f2 (!b0) x0 = x0) :
    ∀ j, (∀ s, 1 ≤ s → s < j → IsMid m (alt f1 f2 b0 x0 s)) →
      ∀ i < j, alt f1 f2 b0 x0 i ≠ alt f1 f2 b0 x0 j := by
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
  intro hmid i hij heq
  have hdom : ∀ s, s < j → D (bAt b0 s) (alt f1 f2 b0 x0 s) := fun s hs => by
    rcases Nat.eq_zero_or_pos s with h | h
    · subst h; simpa [bAt, alt] using hx0
    · exact H.mid _ _ (hmid s h hs)
  have hback : ∀ s, s < j →
      F f1 f2 (bAt b0 s) (alt f1 f2 b0 x0 (s + 1)) = alt f1 f2 b0 x0 s := fun s hs => by
    rw [alt_succ]; exact (H.inv _ _ (hdom s hs)).2.1
  obtain ⟨J, rfl⟩ : ∃ J, j = J + 1 := ⟨j - 1, by omega⟩
  by_cases hg : J = i
  · subst hg
    exact (H.inv _ _ (hdom J (by omega))).2.2 (by rw [← alt_succ]; exact heq.symm)
  have hJ : F f1 f2 (bAt b0 J) (alt f1 f2 b0 x0 (J + 1)) = alt f1 f2 b0 x0 J := hback J (by omega)
  rcases Nat.mod_two_eq_zero_or_one (J - i) with hpar | hpar
  · -- odd gap `J + 1 - i`: pair `(i + 1, J)`
    have hb : bAt b0 J = bAt b0 i := bAt_eq_of_mod b0 (by omega)
    have h1 : alt f1 f2 b0 x0 (i + 1) = alt f1 f2 b0 x0 J := by
      rw [alt_succ, heq, ← hb, hJ]
    exact ih J (by omega) (fun s h1 h2 => hmid s h1 (by omega)) (i + 1) (by omega) h1
  · -- even gap
    rcases i with _ | i
    · have hb : bAt b0 J = !b0 := by unfold bAt; rw [if_neg (by omega)]
      have : alt f1 f2 b0 x0 J = x0 := by
        rw [← hJ, ← heq, hb]; exact hfix
      have hm := hmid J (by omega) (by omega)
      rw [this] at hm; exact hnm hm
    · have hb : bAt b0 J = bAt b0 i := bAt_eq_of_mod b0 (by omega)
      have hi := hback i (by omega)
      have h1 : alt f1 f2 b0 x0 i = alt f1 f2 b0 x0 J := by
        rw [← hi, heq, ← hb, hJ]
      exact ih J (by omega) (fun s h1 h2 => hmid s h1 (by omega)) i (by omega) h1

/-- At most `m` consecutive steps stay in the middle. -/
theorem count_mids (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0)
    (hnm : ¬ IsMid m x0) (hfix : F f1 f2 (!b0) x0 = x0) {N : ℕ}
    (hN : ∀ s, 1 ≤ s → s ≤ N → IsMid m (alt f1 f2 b0 x0 s)) : N ≤ m := by
  let idx : ℕ → ℕ := fun s => match alt f1 f2 b0 x0 s with
    | .mid j => j
    | _ => 0
  have hidx : ∀ s, 1 ≤ s → s ≤ N → alt f1 f2 b0 x0 s = .mid (idx s) ∧ idx s < m := by
    intro s h1 h2
    obtain ⟨j, hj, hjm⟩ := (hN s h1 h2).eq
    refine ⟨?_, ?_⟩ <;> simp [idx, hj, hjm]
  have hmaps : ∀ s ∈ Finset.Icc 1 N, idx s ∈ Finset.range m := by
    intro s hs; simp only [Finset.mem_Icc] at hs
    simpa using (hidx s hs.1 hs.2).2
  have key : ∀ a b, 1 ≤ a → a < b → b ≤ N → idx a ≠ idx b := by
    intro a b ha hab hb h
    apply noRepeat H hx0 hnm hfix b (fun s h1 h2 => hN s h1 (by omega)) a hab
    rw [(hidx a ha (by omega)).1, (hidx b (by omega) hb).1, h]
  have hinj : Set.InjOn idx (Finset.Icc 1 N : Set ℕ) := by
    intro a ha b hb hab
    simp only [Finset.coe_Icc, Set.mem_Icc] at ha hb
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · exact key a b ha.1 h hb.2 hab
    · exact key b a hb.1 h ha.2 hab.symm
  have := Finset.card_le_card_of_injOn idx hmaps hinj
  simpa using this

/-- `T` is the first time the walk leaves the middle. -/
def IsEnd (b0 : Bool) (x0 : Pt) (T : ℕ) : Prop :=
  1 ≤ T ∧ ¬ IsMid m (alt f1 f2 b0 x0 T) ∧ ∀ s, 1 ≤ s → s < T → IsMid m (alt f1 f2 b0 x0 s)

theorem IsEnd.unique {b0 : Bool} {x0 : Pt} {T T' : ℕ} (h : IsEnd (f1 := f1) (f2 := f2) (m := m) b0 x0 T)
    (h' : IsEnd (f1 := f1) (f2 := f2) (m := m) b0 x0 T') : T = T' := by
  rcases Nat.lt_trichotomy T T' with hl | he | hl
  · exact absurd (h'.2.2 T h.1 hl) h.2.1
  · exact he
  · exact absurd (h.2.2 T' h'.1 hl) h'.2.1

/-- The walk leaves the middle within `m + 1` steps. -/
theorem exists_end (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0)
    (hnm : ¬ IsMid m x0) (hfix : F f1 f2 (!b0) x0 = x0) :
    ∃ T, IsEnd (f1 := f1) (f2 := f2) (m := m) b0 x0 T ∧ T ≤ m + 1 := by
  letI : DecidablePred (IsMid m) := fun
    | .mid j => inferInstanceAs (Decidable (j < m))
    | .bot _ => isFalse False.elim
    | .top _ => isFalse False.elim
  have hex : ∃ t, ¬ IsMid m (alt f1 f2 b0 x0 (t + 1)) := by
    by_contra hne; push_neg at hne
    have := count_mids H hx0 hnm hfix (N := m + 1)
      (fun s h1 _ => by have := hne (s - 1); rwa [show s - 1 + 1 = s by omega] at this)
    omega
  refine ⟨Nat.find hex + 1, ⟨by omega, Nat.find_spec hex, fun s h1 h2 => ?_⟩, ?_⟩
  · have := Nat.find_min hex (m := s - 1) (by omega)
    push_neg at this; rwa [show s - 1 + 1 = s by omega] at this
  · have := count_mids H hx0 hnm hfix (N := Nat.find hex) (fun s h1 h2 => by
      have := Nat.find_min hex (m := s - 1) (by omega)
      push_neg at this; rwa [show s - 1 + 1 = s by omega] at this)
    omega

/-- Every point of a walk up to its end lies in the domain of the next step. -/
theorem dom_le (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0) {T : ℕ}
    (hT : IsEnd (f1 := f1) (f2 := f2) (m := m) b0 x0 T) :
    ∀ s, s < T → D (bAt b0 s) (alt f1 f2 b0 x0 s) := fun s hs => by
  rcases Nat.eq_zero_or_pos s with h | h
  · subst h; simpa [bAt, alt] using hx0
  · exact H.mid _ _ (hT.2.2 s h hs)

/-- The end point is not a middle point. -/
theorem end_not_mid (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0) {T : ℕ}
    (hT : IsEnd (f1 := f1) (f2 := f2) (m := m) b0 x0 T) (j : ℕ) :
    alt f1 f2 b0 x0 T ≠ .mid j := by
  intro h
  obtain ⟨T', rfl⟩ : ∃ T', T = T' + 1 := ⟨T - 1, by have := hT.1; omega⟩
  have hd := (H.inv _ _ (dom_le H hx0 hT T' (by omega))).1
  rw [← alt_succ, h] at hd
  exact hT.2.1 (by rw [h]; exact H.midValid _ _ hd)

/-- The walk function of `compRaw` follows `alt` to the end. -/
theorem walk_eq (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0) {T : ℕ}
    (hT : IsEnd (f1 := f1) (f2 := f2) (m := m) b0 x0 T) :
    ∀ fuel t j seen, 1 ≤ t → t < T → T ≤ t + fuel → alt f1 f2 b0 x0 t = .mid j →
      (walk f1 f2 fuel (bAt b0 t) j seen).1 = alt f1 f2 b0 x0 T
  | 0, t, _, _, _, h2, h3, _ => by omega
  | fuel + 1, t, j, seen, h1, h2, h3, hj => by
    have hnext : F f1 f2 (bAt b0 t) (.mid j) = alt f1 f2 b0 x0 (t + 1) := by rw [alt_succ, hj]
    have hrec : ∀ j', alt f1 f2 b0 x0 (t + 1) = .mid j' →
        (walk f1 f2 fuel (bAt b0 (t + 1)) j' (j' :: seen)).1 = alt f1 f2 b0 x0 T := by
      intro j' hj'
      have ht : t + 1 < T := by
        by_contra hc
        have : t + 1 = T := by omega
        exact end_not_mid H hx0 hT j' (this ▸ hj')
      exact walk_eq H hx0 hT fuel (t + 1) j' (j' :: seen) (by omega) ht (by omega) hj'
    have hlast : ∀ y, alt f1 f2 b0 x0 (t + 1) = y → (∀ j', y ≠ .mid j') →
        y = alt f1 f2 b0 x0 T := by
      intro y hy hny
      have : t + 1 = T := by
        by_contra hc
        obtain ⟨j', hj', _⟩ := (hT.2.2 (t + 1) (by omega) (by omega)).eq
        exact hny j' (hy ▸ hj')
      rw [← this, hy]
    rw [bAt_succ] at hrec
    cases hb : bAt b0 t
    · simp only [F, hb, Bool.false_eq_true, if_false] at hnext
      rw [hb] at hrec
      simp only [walk]
      rcases hy : alt f1 f2 b0 x0 (t + 1) with i | j' | l
      · rw [hnext, hy]; exact hlast _ hy (by simp)
      · rw [hnext, hy]; simpa using hrec j' hy
      · rw [hnext, hy]; exact hlast _ hy (by simp)
    · simp only [F, hb, if_true] at hnext
      rw [hb] at hrec
      simp only [walk]
      rcases hy : alt f1 f2 b0 x0 (t + 1) with i | j' | l
      · rw [hnext, hy]; exact hlast _ hy (by simp)
      · rw [hnext, hy]; simpa using hrec j' hy
      · rw [hnext, hy]; exact hlast _ hy (by simp)

/-- Which map a walk from an outer point starts with: `f1` from the bottom, `f2` from the top. -/
def bOf : Pt → Bool
  | .top _ => false
  | _ => true

theorem bAt_bAt (b : Bool) {u t : ℕ} (h : t ≤ u) : bAt (bAt b u) t = bAt b (u - t) := by
  unfold bAt
  have : (u - t) % 2 = (u % 2 + t % 2) % 2 := by omega
  rcases Nat.mod_two_eq_zero_or_one u with hu | hu <;>
    rcases Nat.mod_two_eq_zero_or_one t with ht | ht <;> simp [hu, ht, this]

/-- The walk read backwards from its end is the walk from the end. -/
theorem alt_rev (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0) {T : ℕ}
    (hT : IsEnd (f1 := f1) (f2 := f2) (m := m) b0 x0 T) :
    ∀ t, t ≤ T → alt f1 f2 (bAt b0 (T - 1)) (alt f1 f2 b0 x0 T) t = alt f1 f2 b0 x0 (T - t)
  | 0, _ => by simp [alt]
  | t + 1, ht => by
    rw [alt_succ, alt_rev H hx0 hT t (by omega), bAt_bAt b0 (by omega)]
    have hs := dom_le H hx0 hT (T - 1 - t) (by omega)
    have := (H.inv _ _ hs).2.1
    rw [← alt_succ, show T - 1 - t + 1 = T - t by omega] at this
    rw [this, show T - (t + 1) = T - 1 - t by omega]

/-- The end point lies in the domain of the last step and is an outer point. -/
theorem end_dom (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0) {T : ℕ}
    (hT : IsEnd (f1 := f1) (f2 := f2) (m := m) b0 x0 T) :
    D (bAt b0 (T - 1)) (alt f1 f2 b0 x0 T) := by
  obtain ⟨T', rfl⟩ : ∃ T', T = T' + 1 := ⟨T - 1, by have := hT.1; omega⟩
  have := (H.inv _ _ (dom_le H hx0 hT T' (by omega))).1
  rwa [← alt_succ] at this

/-- `endOf` computes the end of the walk. -/
theorem endOf_eq (H : WalkHyp f1 f2 m D) {x0 : Pt} (hx0 : D (bOf x0) x0)
    (hout : ∀ j, x0 ≠ .mid j) {T : ℕ} (hT : IsEnd (f1 := f1) (f2 := f2) (m := m) (bOf x0) x0 T)
    (hTm : T ≤ m + 1) : (endOf m f1 f2 x0).1 = alt f1 f2 (bOf x0) x0 T := by
  have h1 : ∀ j, alt f1 f2 (bOf x0) x0 1 = .mid j → 1 < T := fun j hj => by
    by_contra hc
    have : T = 1 := by have := hT.1; omega
    exact end_not_mid H hx0 hT j (this ▸ hj)
  have h2 : (∀ j, alt f1 f2 (bOf x0) x0 1 ≠ .mid j) → alt f1 f2 (bOf x0) x0 1 = alt f1 f2 (bOf x0) x0 T :=
    fun hn => by
      have : T = 1 := by
        by_contra hc
        obtain ⟨j, hj, _⟩ := (hT.2.2 1 le_rfl (by have := hT.1; omega)).eq
        exact hn j hj
      rw [this]
  cases x0 with
  | mid j => exact absurd rfl (hout j)
  | bot i =>
    have hstep : f1 (.bot i) = alt f1 f2 (bOf (.bot i)) (.bot i) 1 := rfl
    simp only [endOf]
    rcases hy : alt f1 f2 (bOf (.bot i)) (.bot i) 1 with i' | j | l
    · rw [hstep, hy]; show Pt.bot i' = _; rw [← hy]; exact h2 (by simp [hy])
    · rw [hstep, hy]
      have := walk_eq H hx0 hT (2 * m + 2) 1 j [j] le_rfl (h1 j hy) (by omega) hy
      simpa [bAt, bOf] using this
    · rw [hstep, hy]; show Pt.top l = _; rw [← hy]; exact h2 (by simp [hy])
  | top l =>
    have hstep : f2 (.top l) = alt f1 f2 (bOf (.top l)) (.top l) 1 := rfl
    simp only [endOf]
    rcases hy : alt f1 f2 (bOf (.top l)) (.top l) 1 with i' | j | l'
    · rw [hstep, hy]; show Pt.bot i' = _; rw [← hy]; exact h2 (by simp [hy])
    · rw [hstep, hy]
      have := walk_eq H hx0 hT (2 * m + 2) 1 j [j] le_rfl (h1 j hy) (by omega) hy
      simpa [bAt, bOf] using this
    · rw [hstep, hy]; show Pt.top l' = _; rw [← hy]; exact h2 (by simp [hy])

/-- L2: on outer points, the endpoint map of the gluing is a fixed-point-free involution that
preserves the outer points. -/
theorem endOf_spec (H : WalkHyp f1 f2 m D) {x0 : Pt} (hx0 : D (bOf x0) x0)
    (hout : ∀ j, x0 ≠ .mid j) :
    let y := (endOf m f1 f2 x0).1
    D (bOf y) y ∧ (∀ j, y ≠ .mid j) ∧ (endOf m f1 f2 y).1 = x0 ∧ y ≠ x0 := by
  have hnm : ¬ IsMid m x0 := fun h => by obtain ⟨j, hj, _⟩ := h.eq; exact hout j hj
  have hfix := H.fix _ _ hx0 hout
  obtain ⟨T, hT, hTm⟩ := exists_end H hx0 hnm hfix
  intro y
  have hy : y = alt f1 f2 (bOf x0) x0 T := endOf_eq H hx0 hout hT hTm
  have hyout : ∀ j, y ≠ .mid j := fun j => hy ▸ end_not_mid H hx0 hT j
  have hyD := end_dom H hx0 hT
  rw [← hy] at hyD
  have hside : bOf y = bAt (bOf x0) (T - 1) := by
    exact H.side _ _ hyD hyout
  have hyD' : D (bOf y) y := hside ▸ hyD
  refine ⟨hyD', hyout, ?_, ?_⟩
  · -- the reversed walk from `y` ends at `x₀` at the same time `T`
    have hrev := alt_rev H hx0 hT
    rw [← hy, ← hside] at hrev
    have hT' : IsEnd (f1 := f1) (f2 := f2) (m := m) (bOf y) y T := by
      refine ⟨hT.1, ?_, fun s h1 h2 => ?_⟩
      · rw [hrev T le_rfl, Nat.sub_self]; exact hnm
      · rw [hrev s (by omega)]; exact hT.2.2 _ (by omega) (by omega)
    rw [endOf_eq H hyD' hyout hT' hTm, hrev T le_rfl, Nat.sub_self]; rfl
  · rw [hy]
    exact (noRepeat H hx0 hnm hfix T hT.2.2 0 hT.1).symm

end Walk

/-! ### L2 for `P1`, `P2`: the composite boundary map is a fixed-point-free involution -/

section Glue

variable (n m k : ℕ)

/-- Valid points of d₁ (n → m): bottom `i < n`, middle `j < m`. -/
def V1 : Pt → Prop
  | .bot i => i < n
  | .mid j => j < m
  | .top _ => False

/-- Valid points of d₂ (m → k): middle `j < m`, top `l < k`. -/
def V2 : Pt → Prop
  | .bot _ => False
  | .mid j => j < m
  | .top l => l < k

def pos1 : Pt → ℕ
  | .bot i => i
  | .mid j => n + m - 1 - j
  | .top _ => 0

def pt1 (p : ℕ) : Pt := if p < n then .bot p else .mid (n + m - 1 - p)

def pos2 : Pt → ℕ
  | .bot _ => 0
  | .mid j => j
  | .top l => m + k - 1 - l

def pt2 (p : ℕ) : Pt := if p < m then .mid p else .top (m + k - 1 - p)

theorem P1_eq (w : List Bool) : ∀ x, V1 n m x → P1 n m w x = pt1 n m (partner w (pos1 n m x))
  | .bot _, _ => rfl
  | .mid _, _ => rfl

theorem P2_eq (w : List Bool) : ∀ x, V2 m k x → P2 m k w x = pt2 m k (partner w (pos2 m k x))
  | .mid _, _ => rfl
  | .top _, _ => rfl

theorem pt1_pos1 : ∀ x, V1 n m x → pt1 n m (pos1 n m x) = x
  | .bot i, h => by simp only [V1] at h; simp [pt1, pos1, h]
  | .mid j, h => by
    simp only [V1] at h; simp only [pt1, pos1]; rw [if_neg (by omega)]; congr 1; omega

theorem pt2_pos2 : ∀ x, V2 m k x → pt2 m k (pos2 m k x) = x
  | .mid j, h => by simp only [V2] at h; simp [pt2, pos2, h]
  | .top l, h => by
    simp only [V2] at h; simp only [pt2, pos2]; rw [if_neg (by omega)]; congr 1; omega

theorem pos1_lt : ∀ x, V1 n m x → pos1 n m x < n + m
  | .bot i, h => by simp only [V1] at h; simp only [pos1]; omega
  | .mid j, h => by simp only [V1] at h; simp only [pos1]; omega

theorem pos2_lt : ∀ x, V2 m k x → pos2 m k x < m + k
  | .mid j, h => by simp only [V2] at h; simp only [pos2]; omega
  | .top l, h => by simp only [V2] at h; simp only [pos2]; omega

theorem V1_pt1 {p : ℕ} (hp : p < n + m) : V1 n m (pt1 n m p) := by
  unfold pt1; split_ifs with h
  · exact h
  · simp only [V1]; omega

theorem V2_pt2 {p : ℕ} (hp : p < m + k) : V2 m k (pt2 m k p) := by
  unfold pt2; split_ifs with h
  · exact h
  · simp only [V2]; omega

theorem pos1_pt1 {p : ℕ} (hp : p < n + m) : pos1 n m (pt1 n m p) = p := by
  unfold pt1; split_ifs with h
  · rfl
  · simp only [pos1]; omega

theorem pos2_pt2 {p : ℕ} (hp : p < m + k) : pos2 m k (pt2 m k p) = p := by
  unfold pt2; split_ifs with h
  · rfl
  · simp only [pos2]; omega

theorem P1_spec (w : List Bool) (hl : w.length = n + m) (hb : balanced w = true) (x : Pt)
    (hx : V1 n m x) :
    V1 n m (P1 n m w x) ∧ P1 n m w (P1 n m w x) = x ∧ P1 n m w x ≠ x := by
  have hp := pos1_lt n m x hx
  obtain ⟨h1, h2, h3⟩ := partner_invol w hb (p := pos1 n m x) (by omega)
  have hv := V1_pt1 n m (p := partner w (pos1 n m x)) (by omega)
  refine ⟨by rw [P1_eq n m w x hx]; exact hv, ?_, ?_⟩
  · rw [P1_eq n m w x hx, P1_eq n m w _ hv, pos1_pt1 n m (by omega), h1, pt1_pos1 n m x hx]
  · rw [P1_eq n m w x hx]
    intro h
    have := congrArg (pos1 n m) h
    rw [pos1_pt1 n m (by omega)] at this
    exact h2 this

theorem P2_spec (w : List Bool) (hl : w.length = m + k) (hb : balanced w = true) (x : Pt)
    (hx : V2 m k x) :
    V2 m k (P2 m k w x) ∧ P2 m k w (P2 m k w x) = x ∧ P2 m k w x ≠ x := by
  have hp := pos2_lt m k x hx
  obtain ⟨h1, h2, h3⟩ := partner_invol w hb (p := pos2 m k x) (by omega)
  have hv := V2_pt2 m k (p := partner w (pos2 m k x)) (by omega)
  refine ⟨by rw [P2_eq m k w x hx]; exact hv, ?_, ?_⟩
  · rw [P2_eq m k w x hx, P2_eq m k w _ hv, pos2_pt2 m k (by omega), h1, pt2_pos2 m k x hx]
  · rw [P2_eq m k w x hx]
    intro h
    have := congrArg (pos2 m k) h
    rw [pos2_pt2 m k (by omega)] at this
    exact h2 this

/-- The domains of the two steps of the gluing walk. -/
def DG (b : Bool) : Pt → Prop := if b then V1 n m else V2 m k

/-- `P1`, `P2` of two diagrams satisfy the walk hypotheses. -/
theorem walkHyp {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) :
    WalkHyp (P1 n m d1.w) (P2 m k d2.w) m (DG n m k) where
  inv b x hx := by
    cases b
    · exact P2_spec m k d2.w d2.len d2.bal x hx
    · exact P1_spec n m d1.w d1.len d1.bal x hx
  mid b x hx := by
    obtain ⟨j, rfl, hj⟩ := hx.eq
    cases b <;> exact hj
  midValid b j h := by cases b <;> exact h
  fix b x hx hout := by
    cases b <;> cases x <;> simp_all [DG, V1, V2, F, P1, P2]
  side b x hx hout := by
    cases b <;> cases x <;> simp_all [DG, V1, V2]

/-- Outer points of the composite n → k, as boundary positions. -/
theorem outer_ptOf {p : ℕ} (hp : p < n + k) :
    DG n m k (bOf (ptOf n k p)) (ptOf n k p) ∧ (∀ j, ptOf n k p ≠ .mid j) := by
  unfold ptOf; split_ifs with h
  · exact ⟨h, by simp⟩
  · refine ⟨?_, by simp⟩; show n + k - 1 - p < k; omega

theorem posOf_ptOf {p : ℕ} (hp : p < n + k) : posOf n k (ptOf n k p) = p := by
  unfold ptOf; split_ifs with h
  · rfl
  · simp only [posOf]; omega

theorem ptOf_posOf (x : Pt) (hx : DG n m k (bOf x) x) (hout : ∀ j, x ≠ .mid j) :
    ptOf n k (posOf n k x) = x ∧ posOf n k x < n + k := by
  cases x with
  | bot i =>
    have : i < n := hx
    simp [ptOf, posOf, this]; omega
  | mid j => exact absurd rfl (hout j)
  | top l =>
    have : l < k := hx
    simp only [ptOf, posOf]; rw [if_neg (by omega)]; exact ⟨by congr 1; omega, by omega⟩

/-- The boundary map of the composite: follow the glued strand from position `p`. -/
def compPartner {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (p : ℕ) : ℕ :=
  posOf n k (endOf m (P1 n m d1.w) (P2 m k d2.w) (ptOf n k p)).1

/-- The word of `compRaw` is the word of the composite boundary map. -/
theorem compRaw_fst {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) :
    (compRaw n m k d1.w d2.w).1 = wordOf (n + k) (compPartner d1 d2) := rfl

/-- L2: the composite boundary map is a fixed-point-free involution of `[0, n + k)`. -/
theorem compPartner_invol {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) :
    IsInvol (n + k) (compPartner d1 d2) := by
  intro p hp
  have H := walkHyp d1 d2
  obtain ⟨hD, hout⟩ := outer_ptOf n m k hp
  obtain ⟨hyD, hyout, hyy, hne⟩ := endOf_spec H hD hout
  set y := (endOf m (P1 n m d1.w) (P2 m k d2.w) (ptOf n k p)).1 with hy
  obtain ⟨hpy, hlt⟩ := ptOf_posOf n m k y hyD hyout
  refine ⟨hlt, fun h => ?_, ?_⟩
  · apply hne
    have := congrArg (ptOf n k) h
    simp only [compPartner] at this
    rw [← hy, hpy] at this
    exact this
  · simp only [compPartner]
    rw [← hy, hpy, hyy, posOf_ptOf n k hp]

/-- L2 ⇒ L3 reduction: if the composite boundary map is non-crossing, stacking is planar
(`comp` returns a diagram) and its matching is the composite boundary map. -/
theorem comp_isSome_of_nonCross {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k)
    (hX : NonCross (n + k) (compPartner d1 d2)) :
    ∃ e L, d1.comp d2 = some (e, L) ∧ ∀ p < n + k, partner e.w p = compPartner d1 d2 p := by
  obtain ⟨hbal, hpart⟩ := ofInvol (n + k) _ (compPartner_invol d1 d2) hX
  have hlen : (compRaw n m k d1.w d2.w).1.length = n + k := by
    rw [compRaw_fst, wordOf_length]
  have hbal' : balanced (compRaw n m k d1.w d2.w).1 = true := by rw [compRaw_fst]; exact hbal
  refine ⟨⟨_, hlen, hbal'⟩, (compRaw n m k d1.w d2.w).2, ?_, fun p hp => ?_⟩
  · simp only [TLDiagram.comp, dif_pos (And.intro hlen hbal')]
  · show partner (compRaw n m k d1.w d2.w).1 p = _
    rw [compRaw_fst]; exact hpart p hp

end Glue

end Assoc

end RTL
