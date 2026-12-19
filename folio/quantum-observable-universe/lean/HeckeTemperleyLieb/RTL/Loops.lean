import HeckeTemperleyLieb.RTL.AssocDiag
import MathlibExt.RangeEqIco

/-!
# R-TL associativity, loop counts

Step 1: the list iteration of `countLoops` counts equivalence classes. If `cycleGo` started at an
unseen middle point returns exactly that point's class, and the initial `seen` list is the set of
excluded points, then `countLoops` is the number of classes, counted by their least elements.
-/

namespace RTL
namespace Assoc

open Classical

section Count

variable (m : ℕ) (f1 f2 : Pt → Pt) (P : List ℕ) (r : ℕ → ℕ → Prop)

/-- The least element of its class among the non-excluded points below `m`. -/
def IsRep (j : ℕ) : Prop := j ∉ P ∧ ∀ x < m, x ∉ P → r x j → j ≤ x

/-- The hypotheses: `r` is an equivalence on the non-excluded points below `m`, and `cycleGo` from
such a point returns its class. -/
structure CountHyp : Prop where
  symm : ∀ x < m, ∀ y < m, x ∉ P → y ∉ P → r x y → r y x
  trans : ∀ x < m, ∀ y < m, ∀ z < m, x ∉ P → y ∉ P → z ∉ P → r x y → r y z → r x z
  cyc : ∀ j < m, j ∉ P → ∀ x, x ∈ cycleGo f1 f2 j (2 * m + 2) true j [j] ↔ (x < m ∧ x ∉ P ∧ r x j)

variable {m f1 f2 P r}

theorem countLoops_go (H : CountHyp m f1 f2 P r) (d : ℕ) : ∀ a seen, a + d = m →
    (∀ x < m, (x ∈ seen ↔ x ∈ P ∨ (x ∉ P ∧ ∃ y < a, y ∉ P ∧ r x y))) →
    countLoops m f1 f2 (List.range' a d) seen =
      ((Finset.Ico a m).filter (IsRep m P r)).card := by
  induction d with
  | zero =>
    intro a seen ha _
    subst ha; simp [countLoops]
  | succ d ih =>
    intro a seen ha hinv
    have ham : a < m := by omega
    rw [List.range'_succ, show Finset.Ico a m = insert a (Finset.Ico (a + 1) m) by
      ext x; simp; omega, Finset.filter_insert]
    simp only [countLoops]
    by_cases hs : a ∈ seen
    · have hc : seen.contains a = true := by simpa using hs
      rw [if_pos hc]
      have hnr : ¬IsRep m P r a := by
        rintro ⟨haP, hmin⟩
        rcases (hinv a ham).mp hs with h | ⟨-, y, hy, hyP, hry⟩
        · exact haP h
        · have := hmin y (by omega) hyP (H.symm a ham y (by omega) haP hyP hry); omega
      rw [if_neg hnr]
      refine ih (a + 1) seen (by omega) fun x hx => ?_
      rw [hinv x hx]
      constructor
      · rintro (h | ⟨h1, y, hy, h2, h3⟩)
        · exact Or.inl h
        · exact Or.inr ⟨h1, y, by omega, h2, h3⟩
      · rintro (h | ⟨h1, y, hy, h2, h3⟩)
        · exact Or.inl h
        · rcases Nat.lt_succ_iff_lt_or_eq.mp hy with hy | rfl
          · exact Or.inr ⟨h1, y, hy, h2, h3⟩
          · rcases (hinv y ham).mp hs with h | ⟨-, y', hy', hy'P, hry'⟩
            · exact absurd h h2
            · exact Or.inr ⟨h1, y', hy', hy'P,
                H.trans x hx y ham y' (by omega) h1 h2 hy'P h3 hry'⟩
    · have hc : ¬seen.contains a = true := by simpa using hs
      rw [if_neg hc]
      have haP : a ∉ P := fun h => hs ((hinv a ham).mpr (Or.inl h))
      have hlow : ∀ y < a, y ∉ P → ¬r a y := fun y hy hyP hr =>
        hs ((hinv a ham).mpr (Or.inr ⟨haP, y, hy, hyP, hr⟩))
      have hrep : IsRep m P r a := by
        refine ⟨haP, fun x hx hxP hrx => ?_⟩
        by_contra hlt
        exact hlow x (by omega) hxP (H.symm x hx a ham hxP haP hrx)
      rw [if_pos hrep, Finset.card_insert_of_notMem (by simp)]
      congr 1
      refine ih (a + 1) _ (by omega) fun x hx => ?_
      rw [List.mem_append, H.cyc a ham haP x, hinv x hx]
      constructor
      · rintro (⟨-, h1, h2⟩ | h | ⟨h1, y, hy, h2, h3⟩)
        · exact Or.inr ⟨h1, a, by omega, haP, h2⟩
        · exact Or.inl h
        · exact Or.inr ⟨h1, y, by omega, h2, h3⟩
      · rintro (h | ⟨h1, y, hy, h2, h3⟩)
        · exact Or.inr (Or.inl h)
        · rcases Nat.lt_succ_iff_lt_or_eq.mp hy with hy | rfl
          · exact Or.inr (Or.inr ⟨h1, y, hy, h2, h3⟩)
          · exact Or.inl ⟨hx, h1, h3⟩

/-- `countLoops` counts the classes, by their least elements. -/
theorem countLoops_eq (H : CountHyp m f1 f2 P r) :
    countLoops m f1 f2 (List.range m) P = ((Finset.range m).filter (IsRep m P r)).card := by
  rw [List.range_eq_range', Finset.range_eq_Ico_fun]
  exact countLoops_go H m 0 P (by omega) fun x _ => by simp

end Count

section Conn

variable (f1 f2 : Pt → Pt) (m : ℕ) (D : Bool → Pt → Prop)

/-- One step of either map, inside its domain. -/
def Adj (u v : Pt) : Prop := ∃ b, D b u ∧ F f1 f2 b u = v

/-- Connected in the glued picture. -/
def Conn : Pt → Pt → Prop := Relation.EqvGen (Adj f1 f2 D)

/-- A point whose component holds only middle points, i.e. a point of a closed loop. -/
def Closed (x : Pt) : Prop := ∀ v, Conn f1 f2 D x v → IsMid m v

variable {f1 f2 m D}

theorem adj_symm (H : WalkHyp f1 f2 m D) {u v : Pt} (h : Adj f1 f2 D u v) :
    Adj f1 f2 D v u := by
  obtain ⟨b, hb, rfl⟩ := h
  exact ⟨b, (H.inv b u hb).1, (H.inv b u hb).2.1⟩

/-- A set closed under every step is a union of components. -/
theorem conn_closed (H : WalkHyp f1 f2 m D) {S : Pt → Prop}
    (hS : ∀ u, S u → ∀ b, D b u → S (F f1 f2 b u)) {u v : Pt} (h : Conn f1 f2 D u v) :
    S u ↔ S v := by
  induction h with
  | rel x y hxy =>
    constructor
    · intro hx; obtain ⟨b, hb, he⟩ := hxy; rw [← he]; exact hS x hx b hb
    · intro hy; obtain ⟨b, hb, he⟩ := adj_symm H hxy; rw [← he]; exact hS _ hy b hb
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-- Everything connected to a valid point is valid. -/
theorem conn_valid (H : WalkHyp f1 f2 m D) {u v : Pt} (h : Conn f1 f2 D u v) {b : Bool}
    (hu : D b u) : ∃ b', D b' v :=
  (conn_closed H (S := fun w => ∃ b', D b' w)
    (fun _ _ b hb => ⟨b, (H.inv b _ hb).1⟩) h).mp ⟨b, hu⟩

theorem closed_conn {x y : Pt} (hx : Closed f1 f2 m D x) (h : Conn f1 f2 D x y) :
    Closed f1 f2 m D y := fun v hv => hx v (Relation.EqvGen.trans _ _ _ h hv)

/-- A walk is connected to its start while it stays in the middle. -/
theorem conn_alt (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0) :
    ∀ t, (∀ s, 1 ≤ s → s < t → IsMid m (alt f1 f2 b0 x0 s)) →
      Conn f1 f2 D x0 (alt f1 f2 b0 x0 t)
  | 0, _ => Relation.EqvGen.refl _
  | t + 1, h => by
    refine Relation.EqvGen.trans _ _ _ (conn_alt H hx0 t fun s h1 h2 => h s h1 (by omega)) ?_
    refine Relation.EqvGen.rel _ _ ⟨bAt b0 t, ?_, (alt_succ _ _ _).symm⟩
    rcases Nat.eq_zero_or_pos t with h0 | h0
    · subst h0; simpa [bAt, alt] using hx0
    · exact H.mid _ _ (h t h0 (by omega))

/-! ### Closed loops are cycles -/

/-- `T` is the first return time of the walk from middle point `j` (first step `F b0`). -/
structure IsCyc (f1 f2 : Pt → Pt) (m : ℕ) (b0 : Bool) (j T : ℕ) : Prop where
  pos : 1 ≤ T
  le : T ≤ m
  even : T % 2 = 0
  ret : alt f1 f2 b0 (.mid j) T = .mid j
  first : ∀ s, 1 ≤ s → s < T → alt f1 f2 b0 (.mid j) s ≠ .mid j

section Cycle

variable (H : WalkHyp f1 f2 m D) {b0 : Bool} {j : ℕ} (hj : j < m)
  (hc : Closed f1 f2 m D (.mid j))
include H hj hc

theorem cyc_mid : ∀ t, IsMid m (alt f1 f2 b0 (.mid j) t) := by
  intro t
  induction t using Nat.strong_induction_on with
  | _ t ih => exact hc _ (conn_alt H (H.mid b0 (.mid j) (show IsMid m (.mid j) from hj)) t fun s _ hs => ih s hs)

theorem cyc_dom (t : ℕ) : D (bAt b0 t) (alt f1 f2 b0 (.mid j) t) :=
  H.mid _ _ (cyc_mid H hj hc t)

theorem cyc_back (t : ℕ) :
    F f1 f2 (bAt b0 t) (alt f1 f2 b0 (.mid j) (t + 1)) = alt f1 f2 b0 (.mid j) t := by
  rw [alt_succ]; exact (H.inv _ _ (cyc_dom H hj hc t)).2.1

/-- A repeated point forces an earlier return to the start. -/
theorem cyc_return : ∀ b, ∀ a < b, alt f1 f2 b0 (.mid j) a = alt f1 f2 b0 (.mid j) b →
    ∃ c, 1 ≤ c ∧ c ≤ b ∧ alt f1 f2 b0 (.mid j) c = .mid j := by
  intro b
  induction b using Nat.strong_induction_on with
  | _ b ih =>
  intro a hab heq
  rcases Nat.eq_zero_or_pos a with ha | ha
  · subst ha; exact ⟨b, by omega, le_rfl, heq.symm⟩
  obtain ⟨J, rfl⟩ : ∃ J, b = J + 1 := ⟨b - 1, by omega⟩
  have hJ := cyc_back H hj hc (b0 := b0) J
  by_cases hg : J = a
  · subst hg
    exact absurd (by rw [← alt_succ]; exact heq.symm)
      (H.inv _ _ (cyc_dom H hj hc (b0 := b0) J)).2.2
  rcases Nat.mod_two_eq_zero_or_one (J - a) with hpar | hpar
  · have hb : bAt b0 J = bAt b0 a := bAt_eq_of_mod b0 (by omega)
    have h1 : alt f1 f2 b0 (.mid j) (a + 1) = alt f1 f2 b0 (.mid j) J := by
      rw [alt_succ, heq, ← hb, hJ]
    obtain ⟨c, h1c, h2c, h3c⟩ := ih J (by omega) (a + 1) (by omega) h1
    exact ⟨c, h1c, by omega, h3c⟩
  · obtain ⟨i, rfl⟩ : ∃ i, a = i + 1 := ⟨a - 1, by omega⟩
    have hb : bAt b0 J = bAt b0 i := bAt_eq_of_mod b0 (by omega)
    have hi := cyc_back H hj hc (b0 := b0) i
    have h1 : alt f1 f2 b0 (.mid j) i = alt f1 f2 b0 (.mid j) J := by
      rw [← hi, heq, ← hb, hJ]
    obtain ⟨c, h1c, h2c, h3c⟩ := ih J (by omega) i (by omega) h1
    exact ⟨c, h1c, by omega, h3c⟩

theorem cyc_exists : ∃ T, 1 ≤ T ∧ T ≤ m ∧ alt f1 f2 b0 (.mid j) T = .mid j := by
  let idx : ℕ → ℕ := fun s => match alt f1 f2 b0 (.mid j) s with
    | .mid i => i
    | _ => 0
  have hidx : ∀ s, alt f1 f2 b0 (.mid j) s = .mid (idx s) ∧ idx s < m := by
    intro s
    obtain ⟨i, hi, him⟩ := (cyc_mid H hj hc (b0 := b0) s).eq
    refine ⟨?_, ?_⟩ <;> simp [idx, hi, him]
  have hmaps : ∀ s ∈ Finset.range (m + 1), idx s ∈ Finset.range m := fun s _ => by
    simpa using (hidx s).2
  obtain ⟨a, ha, b, hb, hne, hab⟩ :=
    Finset.exists_ne_map_eq_of_card_lt_of_maps_to (by simp) hmaps
  have heq : alt f1 f2 b0 (.mid j) a = alt f1 f2 b0 (.mid j) b := by
    rw [(hidx a).1, (hidx b).1, hab]
  rcases Nat.lt_or_gt_of_ne hne with h | h
  · obtain ⟨c, h1, h2, h3⟩ := cyc_return H hj hc b a h heq
    exact ⟨c, h1, by simp at hb; omega, h3⟩
  · obtain ⟨c, h1, h2, h3⟩ := cyc_return H hj hc a b h heq.symm
    exact ⟨c, h1, by simp at ha; omega, h3⟩

theorem cyc_T : ∃ T, IsCyc f1 f2 m b0 j T := by
  have hex : ∃ T, 1 ≤ T ∧ alt f1 f2 b0 (.mid j) T = .mid j := by
    obtain ⟨T, h1, _, h3⟩ := cyc_exists H hj hc (b0 := b0); exact ⟨T, h1, h3⟩
  obtain ⟨T0, h01, h0m, h03⟩ := cyc_exists H hj hc (b0 := b0)
  have hfirst : ∀ s, 1 ≤ s → s < Nat.find hex → alt f1 f2 b0 (.mid j) s ≠ .mid j :=
    fun s h1 h2 h3 => Nat.find_min hex h2 ⟨h1, h3⟩
  obtain ⟨hpos, hret⟩ := Nat.find_spec hex
  refine ⟨Nat.find hex, hpos, le_trans (Nat.find_min' hex ⟨h01, h03⟩) h0m, ?_, hret, hfirst⟩
  by_contra hodd
  obtain ⟨U, hU⟩ : ∃ U, Nat.find hex = U + 1 := ⟨Nat.find hex - 1, by omega⟩
  rcases Nat.eq_zero_or_pos U with h0 | h0
  · subst h0
    apply (H.inv _ _ (cyc_dom H hj hc (b0 := b0) 0)).2.2
    rw [← alt_succ]; rw [hU] at hret; exact hret
  · have hb : bAt b0 U = bAt b0 0 := bAt_eq_of_mod b0 (by omega)
    have h1 : alt f1 f2 b0 (.mid j) 1 = alt f1 f2 b0 (.mid j) U := by
      rw [show (1 : ℕ) = 0 + 1 from rfl, alt_succ, ← hb,
        show alt f1 f2 b0 (.mid j) 0 = alt f1 f2 b0 (.mid j) (U + 1) by rw [← hU, hret]; rfl,
        cyc_back H hj hc]
    have hU1 : 1 < U := by
      by_contra hc'
      have : U = 1 := by omega
      subst this; omega
    obtain ⟨c, hc1, hc2, hc3⟩ := cyc_return H hj hc U 1 hU1 h1
    exact hfirst c hc1 (by omega) hc3

variable {T : ℕ} (hT : IsCyc f1 f2 m b0 j T)
include hT

theorem cyc_distinct {a b : ℕ} (hab : a < b) (hb : b < T) :
    alt f1 f2 b0 (.mid j) a ≠ alt f1 f2 b0 (.mid j) b := fun h => by
  obtain ⟨c, h1, h2, h3⟩ := cyc_return H hj hc b a hab h
  exact hT.first c h1 (by omega) h3

/-- The component of a closed middle point is the set of points of its cycle. -/
theorem cyc_class (v : Pt) :
    Conn f1 f2 D (.mid j) v ↔ ∃ s < T, alt f1 f2 b0 (.mid j) s = v := by
  constructor
  · intro h
    refine (conn_closed H (S := fun v => ∃ s < T, alt f1 f2 b0 (.mid j) s = v) ?_ h).mp
      ⟨0, hT.pos, rfl⟩
    rintro u ⟨s, hs, rfl⟩ b hbD
    by_cases hb : b = bAt b0 s
    · subst hb
      rw [← alt_succ]
      by_cases hs1 : s + 1 < T
      · exact ⟨s + 1, hs1, rfl⟩
      · exact ⟨0, hT.pos, by rw [show s + 1 = T by omega, hT.ret]; rfl⟩
    · have hb' : b = !bAt b0 s := by cases b <;> cases h : bAt b0 s <;> simp_all
      rcases s with _ | s
      · refine ⟨T - 1, by have := hT.pos; omega, ?_⟩
        have hbT : bAt b0 (T - 1) = !b0 := by
          unfold bAt; rw [if_neg (by have := hT.even; have := hT.pos; omega)]
        have := cyc_back H hj hc (b0 := b0) (T - 1)
        rw [show T - 1 + 1 = T by have := hT.pos; omega, hT.ret, hbT] at this
        rw [hb', show bAt b0 0 = b0 by simp [bAt]]
        exact this.symm
      · refine ⟨s, by omega, ?_⟩
        rw [hb', bAt_succ, Bool.not_not]
        exact (cyc_back H hj hc s).symm
  · rintro ⟨s, hs, rfl⟩
    exact conn_alt H (H.mid b0 (.mid j) (show IsMid m (.mid j) from hj)) s
      fun s' _ _ => cyc_mid H hj hc s'

/-- `cycleGo` from step `t` of the cycle collects the rest of the cycle. -/
theorem cyc_go : ∀ fuel t i acc, t < T → T ≤ t + fuel → alt f1 f2 b0 (.mid j) t = .mid i →
    ∀ x, x ∈ cycleGo f1 f2 j fuel (bAt b0 t) i acc ↔
      x ∈ acc ∨ ∃ s, t < s ∧ s < T ∧ alt f1 f2 b0 (.mid j) s = .mid x
  | 0, t, _, _, h1, h2, _, _ => by omega
  | fuel + 1, t, i, acc, h1, h2, hi, x => by
    have hn : (if bAt b0 t then f1 else f2) (.mid i) = alt f1 f2 b0 (.mid j) (t + 1) := by
      rw [alt_succ, hi]; rfl
    obtain ⟨i', hi', -⟩ := (cyc_mid H hj hc (b0 := b0) (t + 1)).eq
    simp only [cycleGo]
    rw [hn, hi']
    dsimp only
    by_cases hij : i' = j
    · rw [if_pos (by simp [hij])]
      have ht : t + 1 = T := by
        by_contra hne
        exact hT.first (t + 1) (by omega) (by omega) (by rw [hi', hij])
      constructor
      · exact Or.inl
      · rintro (h | ⟨s, h1, h2, _⟩)
        · exact h
        · omega
    · rw [if_neg (by simp [hij])]
      have ht : t + 1 < T := by
        by_contra hne
        apply hij
        have := hT.ret
        rw [show T = t + 1 by omega, hi'] at this
        exact Pt.mid.inj this
      rw [← bAt_succ, cyc_go fuel (t + 1) i' (i' :: acc) ht (by omega) hi' x, List.mem_cons]
      constructor
      · rintro ((rfl | h) | ⟨s, h1, h2, h3⟩)
        · exact Or.inr ⟨t + 1, by omega, ht, hi'⟩
        · exact Or.inl h
        · exact Or.inr ⟨s, by omega, h2, h3⟩
      · rintro (h | ⟨s, h1, h2, h3⟩)
        · exact Or.inl (Or.inr h)
        · rcases Nat.lt_or_ge (t + 1) s with hs | hs
          · exact Or.inr ⟨s, hs, h2, h3⟩
          · have : s = t + 1 := by omega
            subst this
            rw [hi'] at h3
            exact Or.inl (Or.inl (Pt.mid.inj h3).symm)

/-- `cycleGo` returns exactly the middle points of the cycle. -/
theorem cyc_mem (x : ℕ) :
    x ∈ cycleGo f1 f2 j (2 * m + 2) b0 j [j] ↔ ∃ s < T, alt f1 f2 b0 (.mid j) s = .mid x := by
  have h0 : bAt b0 0 = b0 := by simp [bAt]
  have := cyc_go H hj hc hT (2 * m + 2) 0 j [j] hT.pos (by have := hT.le; omega) rfl x
  rw [h0] at this
  rw [this, List.mem_singleton]
  constructor
  · rintro (rfl | ⟨s, -, h2, h3⟩)
    · exact ⟨0, hT.pos, rfl⟩
    · exact ⟨s, h2, h3⟩
  · rintro ⟨s, h1, h2⟩
    rcases Nat.eq_zero_or_pos s with h0 | h0
    · subst h0; exact Or.inl (Pt.mid.inj h2).symm
    · exact Or.inr ⟨s, h0, h1, h2⟩

end Cycle

/-! ### Paths -/

section Path

variable (H : WalkHyp f1 f2 m D) {b0 : Bool} {x0 : Pt} (hx0 : D b0 x0)
  {T : ℕ} (hT : IsEnd (f1 := f1) (f2 := f2) (m := m) b0 x0 T)
include H hx0 hT

/-- The component of an outer point is the set of points of its path. -/
theorem path_class (hfix : F f1 f2 (!b0) x0 = x0) (v : Pt) :
    Conn f1 f2 D x0 v ↔ ∃ s ≤ T, alt f1 f2 b0 x0 s = v := by
  constructor
  · intro h
    refine (conn_closed H (S := fun v => ∃ s ≤ T, alt f1 f2 b0 x0 s = v) ?_ h).mp
      ⟨0, Nat.zero_le _, rfl⟩
    rintro u ⟨s, hs, rfl⟩ b hbD
    rcases Nat.lt_or_ge s T with hsT | hsT
    · by_cases hb : b = bAt b0 s
      · subst hb; rw [← alt_succ]; exact ⟨s + 1, by omega, rfl⟩
      · have hb' : b = !bAt b0 s := by cases b <;> cases h : bAt b0 s <;> simp_all
        rcases s with _ | s
        · refine ⟨0, Nat.zero_le _, ?_⟩
          rw [hb', show bAt b0 0 = b0 by simp [bAt]]; exact hfix.symm
        · refine ⟨s, by omega, ?_⟩
          rw [hb', bAt_succ, Bool.not_not, alt_succ]
          exact ((H.inv _ _ (dom_le H hx0 hT s (by omega))).2.1).symm
    · have hsT' : s = T := by omega
      subst hsT'
      have hd := end_dom H hx0 hT
      obtain ⟨U, hU⟩ : ∃ U, s = U + 1 := ⟨s - 1, by have := hT.1; omega⟩
      by_cases hb : b = bAt b0 (s - 1)
      · refine ⟨U, by omega, ?_⟩
        rw [hb, hU, alt_succ, show U + 1 - 1 = U by omega]
        exact ((H.inv _ _ (dom_le H hx0 hT U (by omega))).2.1).symm
      · have hb' : b = !bAt b0 (s - 1) := by
          cases b <;> cases h : bAt b0 (s - 1) <;> simp_all
        refine ⟨s, le_rfl, ?_⟩
        rw [hb']
        exact (H.fix _ _ hd (end_not_mid H hx0 hT)).symm
  · rintro ⟨s, hs, rfl⟩
    exact conn_alt H hx0 s fun s' h1 h2 => hT.2.2 s' h1 (by omega)

/-- The list built by `walk` holds the middle points of the rest of the path. -/
theorem walk_mem : ∀ fuel t i seen, 1 ≤ t → t < T → T ≤ t + fuel →
    alt f1 f2 b0 x0 t = .mid i → ∀ x,
    x ∈ (walk f1 f2 fuel (bAt b0 t) i seen).2 ↔
      x ∈ seen ∨ ∃ s, t < s ∧ s < T ∧ alt f1 f2 b0 x0 s = .mid x
  | 0, t, _, _, _, h2, h3, _, _ => by omega
  | fuel + 1, t, i, seen, h1, h2, h3, hi, x => by
    have hnext : F f1 f2 (bAt b0 t) (.mid i) = alt f1 f2 b0 x0 (t + 1) := by rw [alt_succ, hi]
    have hrec : ∀ i', alt f1 f2 b0 x0 (t + 1) = .mid i' →
        (x ∈ (walk f1 f2 fuel (!bAt b0 t) i' (i' :: seen)).2 ↔
          x ∈ seen ∨ ∃ s, t < s ∧ s < T ∧ alt f1 f2 b0 x0 s = .mid x) := by
      intro i' hi'
      have ht : t + 1 < T := by
        by_contra hc
        exact end_not_mid H hx0 hT i' (show t + 1 = T by omega ▸ hi')
      rw [← bAt_succ, walk_mem fuel (t + 1) i' (i' :: seen) (by omega) ht (by omega) hi' x,
        List.mem_cons]
      constructor
      · rintro ((rfl | h) | ⟨s, h1, h2, h3⟩)
        · exact Or.inr ⟨t + 1, by omega, ht, hi'⟩
        · exact Or.inl h
        · exact Or.inr ⟨s, by omega, h2, h3⟩
      · rintro (h | ⟨s, h1, h2, h3⟩)
        · exact Or.inl (Or.inr h)
        · rcases Nat.lt_or_ge (t + 1) s with hs | hs
          · exact Or.inr ⟨s, hs, h2, h3⟩
          · have : s = t + 1 := by omega
            subst this
            rw [hi'] at h3
            exact Or.inl (Or.inl (Pt.mid.inj h3).symm)
    have hlast : (∀ i', alt f1 f2 b0 x0 (t + 1) ≠ .mid i') →
        (x ∈ seen ↔ x ∈ seen ∨ ∃ s, t < s ∧ s < T ∧ alt f1 f2 b0 x0 s = .mid x) := by
      intro hn
      have : t + 1 = T := by
        by_contra hc
        obtain ⟨i', hi', _⟩ := (hT.2.2 (t + 1) (by omega) (by omega)).eq
        exact hn i' hi'
      constructor
      · exact Or.inl
      · rintro (h | ⟨s, h1, h2, _⟩)
        · exact h
        · omega
    cases hb : bAt b0 t
    · simp only [F, hb, Bool.false_eq_true, if_false] at hnext
      rw [hb] at hrec
      simp only [walk]
      rcases hy : alt f1 f2 b0 x0 (t + 1) with i' | j' | l
      · rw [hnext, hy]; exact hlast (by simp [hy])
      · rw [hnext, hy]; exact hrec j' hy
      · rw [hnext, hy]; exact hlast (by simp [hy])
    · simp only [F, hb, if_true] at hnext
      rw [hb] at hrec
      simp only [walk]
      rcases hy : alt f1 f2 b0 x0 (t + 1) with i' | j' | l
      · rw [hnext, hy]; exact hlast (by simp [hy])
      · rw [hnext, hy]; exact hrec j' hy
      · rw [hnext, hy]; exact hlast (by simp [hy])

end Path

/-- The middle points listed by `endOf` are the middle points of the path. -/
theorem endOf_mem (H : WalkHyp f1 f2 m D) {x0 : Pt} (hx0 : D (bOf x0) x0)
    (hout : ∀ j, x0 ≠ .mid j) {T : ℕ}
    (hT : IsEnd (f1 := f1) (f2 := f2) (m := m) (bOf x0) x0 T) (hTm : T ≤ m + 1) (x : ℕ) :
    x ∈ (endOf m f1 f2 x0).2 ↔ ∃ s, 1 ≤ s ∧ s < T ∧ alt f1 f2 (bOf x0) x0 s = .mid x := by
  have hmid : ∀ j, alt f1 f2 (bOf x0) x0 1 = .mid j →
      (x ∈ (walk f1 f2 (2 * m + 2) (bAt (bOf x0) 1) j [j]).2 ↔
        ∃ s, 1 ≤ s ∧ s < T ∧ alt f1 f2 (bOf x0) x0 s = .mid x) := by
    intro j hj
    have h1T : 1 < T := by
      by_contra hc
      exact end_not_mid H hx0 hT j (show 1 = T by have := hT.1; omega ▸ hj)
    rw [walk_mem H hx0 hT (2 * m + 2) 1 j [j] le_rfl h1T (by omega) hj x, List.mem_singleton]
    constructor
    · rintro (rfl | ⟨s, h1, h2, h3⟩)
      · exact ⟨1, le_rfl, h1T, hj⟩
      · exact ⟨s, by omega, h2, h3⟩
    · rintro ⟨s, h1, h2, h3⟩
      rcases Nat.lt_or_ge 1 s with hs | hs
      · exact Or.inr ⟨s, hs, h2, h3⟩
      · have : s = 1 := by omega
        subst this; rw [hj] at h3; exact Or.inl (Pt.mid.inj h3).symm
  have hout1 : (∀ j, alt f1 f2 (bOf x0) x0 1 ≠ .mid j) →
      ¬ ∃ s, 1 ≤ s ∧ s < T ∧ alt f1 f2 (bOf x0) x0 s = .mid x := by
    rintro hn ⟨s, h1, h2, _⟩
    have : T = 1 := by
      by_contra hc
      obtain ⟨j, hj, _⟩ := (hT.2.2 1 le_rfl (by have := hT.1; omega)).eq
      exact hn j hj
    omega
  cases x0 with
  | mid j => exact absurd rfl (hout j)
  | bot i =>
    have hstep : f1 (.bot i) = alt f1 f2 (bOf (.bot i)) (.bot i) 1 := rfl
    simp only [endOf]
    rcases hy : alt f1 f2 (bOf (.bot i)) (.bot i) 1 with i' | j | l
    · rw [hstep, hy]; simpa using hout1 (by simp [hy])
    · rw [hstep, hy]
      have := hmid j hy
      simpa [bAt, bOf] using this
    · rw [hstep, hy]; simpa using hout1 (by simp [hy])
  | top l =>
    have hstep : f2 (.top l) = alt f1 f2 (bOf (.top l)) (.top l) 1 := rfl
    simp only [endOf]
    rcases hy : alt f1 f2 (bOf (.top l)) (.top l) 1 with i' | j | l'
    · rw [hstep, hy]; simpa using hout1 (by simp [hy])
    · rw [hstep, hy]
      have := hmid j hy
      simpa [bAt, bOf] using this
    · rw [hstep, hy]; simpa using hout1 (by simp [hy])

end Conn

/-! ### The loop count of a composite -/

section GlueLoops

variable {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k)

/-- The middle points on paths of the glued picture, as `compRaw` lists them. -/
def pathMids : List ℕ :=
  (List.range (n + k)).flatMap fun p => (endOf m (P1 n m d1.w) (P2 m k d2.w) (ptOf n k p)).2

/-- Two middle points lie on one component of the glued picture. -/
def MidConn (x y : ℕ) : Prop :=
  Conn (P1 n m d1.w) (P2 m k d2.w) (DG n m k) (.mid x) (.mid y)

theorem compRaw_snd :
    (compRaw n m k d1.w d2.w).2 =
      countLoops m (P1 n m d1.w) (P2 m k d2.w) (List.range m) (pathMids d1 d2) := rfl

/-- A middle point is listed by `compRaw` as a path point iff it is not on a closed loop. -/
theorem mem_pathMids {x : ℕ} (hx : x < m) :
    x ∈ pathMids d1 d2 ↔ ¬ Closed (P1 n m d1.w) (P2 m k d2.w) m (DG n m k) (.mid x) := by
  have H := walkHyp d1 d2
  constructor
  · intro hP hc
    obtain ⟨p, hp, hxp⟩ := List.mem_flatMap.mp hP
    have hp' : p < n + k := List.mem_range.mp hp
    obtain ⟨hD, hout⟩ := outer_ptOf n m k hp'
    have hnm : ¬ IsMid m (ptOf n k p) := fun h => by
      obtain ⟨j, hj, _⟩ := h.eq; exact hout j hj
    obtain ⟨T, hT, hTm⟩ := exists_end H hD hnm (H.fix _ _ hD hout)
    obtain ⟨s, _, hs2, hs3⟩ := (endOf_mem H hD hout hT hTm x).mp hxp
    have hconn := (path_class H hD hT (H.fix _ _ hD hout) _).mpr ⟨s, by omega, hs3⟩
    exact hnm (hc _ (Relation.EqvGen.symm _ _ hconn))
  · intro hnc
    simp only [Closed, not_forall] at hnc
    obtain ⟨v, hconn, hnv⟩ := hnc
    obtain ⟨b, hbv⟩ := conn_valid H hconn (b := true) (H.mid true (.mid x) hx)
    have hout : ∀ j, v ≠ .mid j := by
      rintro j rfl; exact hnv (H.midValid _ _ hbv)
    have hb : bOf v = b := by
      have := H.side b v hbv hout
      cases v <;> simpa [bOf] using this
    have hv : DG n m k (bOf v) v := hb ▸ hbv
    obtain ⟨hpv, hplt⟩ := ptOf_posOf n m k v hv hout
    obtain ⟨T, hT, hTm⟩ := exists_end H hv hnv (H.fix _ _ hv hout)
    obtain ⟨s, hs, hs2⟩ :=
      (path_class H hv hT (H.fix _ _ hv hout) _).mp (Relation.EqvGen.symm _ _ hconn)
    have hs0 : s ≠ 0 := by rintro rfl; exact hout x hs2
    have hsT : s ≠ T := by rintro rfl; exact end_not_mid H hv hT x hs2
    refine List.mem_flatMap.mpr ⟨posOf n k v, List.mem_range.mpr hplt, ?_⟩
    rw [hpv]
    exact (endOf_mem H hv hout hT hTm x).mpr ⟨s, by omega, by omega, hs2⟩

/-- The hypotheses of `countLoops_eq` hold for a composite. -/
theorem countHyp_glue :
    CountHyp m (P1 n m d1.w) (P2 m k d2.w) (pathMids d1 d2) (MidConn d1 d2) where
  symm _ _ _ _ _ _ h := Relation.EqvGen.symm _ _ h
  trans _ _ _ _ _ _ _ _ _ h1 h2 := Relation.EqvGen.trans _ _ _ h1 h2
  cyc j hj hjP x := by
    have H := walkHyp d1 d2
    have hc : Closed (P1 n m d1.w) (P2 m k d2.w) m (DG n m k) (.mid j) := by
      by_contra h; exact hjP ((mem_pathMids d1 d2 hj).mpr h)
    obtain ⟨T, hT⟩ := cyc_T H hj hc (b0 := true)
    rw [cyc_mem H hj hc hT x, ← cyc_class H hj hc hT]
    constructor
    · intro h
      have hxm : x < m := hc _ h
      exact ⟨hxm, fun hP => (mem_pathMids d1 d2 hxm).mp hP (closed_conn hc h),
        Relation.EqvGen.symm _ _ h⟩
    · rintro ⟨-, -, h⟩; exact Relation.EqvGen.symm _ _ h

/-- Step 2: the loop count of a composite is the number of closed components, each counted by
its least middle point. -/
theorem compRaw_loops :
    (compRaw n m k d1.w d2.w).2 =
      ((Finset.range m).filter (IsRep m (pathMids d1 d2) (MidConn d1 d2))).card :=
  countLoops_eq (countHyp_glue d1 d2)

end GlueLoops

end Assoc
end RTL
