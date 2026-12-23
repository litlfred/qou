import QOU.Core.TwoBridgeEdges

/-!
# QOU.Core.TwoBridgeEdgeGlue — glued edges of the collapsed 2-bridge triangulation agree

The label of an edge of a tetrahedron of the collapsed 2-bridge triangulation (`Word.edgeLab`) is
unchanged by **every** face pairing (`Word.edgeLab_glued`): the rows of the table in
`TwoBridgeTable`, read in both directions, cover every face of every tetrahedron
(`Word.exists_row`), and the kept face at the end of a path is unique.

The word is *mixed*: the crossings `1, …, n - 1` do not all have the same letter. The other words
give the torus links `T(2, n + 1)`. Finite combinatorics; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} (w : Word n)

/-- The crossings `one`, `p` are the second and the last but one, and the letters between the first
and the last crossing are not all equal. -/
structure Mixed (one p : Fin (n + 1)) : Prop where
  one_val : one.val = 1
  p_val : p.val + 1 = n
  exists_ne : ∃ i, one < i ∧ i ≤ p ∧ w.letter i ≠ w.letter one

/-- The crossing before `i`. -/
def pr (i : Fin (n + 1)) : Fin (n + 1) := ⟨i.val - 1, by omega⟩

/-- The crossing after `i`. -/
def su (i : Fin (n + 1)) : Fin (n + 1) := ⟨min (i.val + 1) n, by omega⟩

/-- **The label of the edge `{u, v}` of the tetrahedron at a corner.** -/
def edgeLab (one p : Fin (n + 1)) (x : Fin (n + 1) × Fin 4) : Fin 4 → Fin 4 → EdgeName n :=
  if x.2 = north (w.letter x.1) then w.labN p one (pr x.1) x.1
  else if x.2 = south (w.letter x.1) then w.labS p one x.1 (su x.1)
  else w.labI p one (pr x.1) x.1 (su x.1)

theorem edgeLab_N (one p i : Fin (n + 1)) : w.edgeLab one p (w.N i) = w.labN p one (pr i) i :=
  if_pos rfl

theorem edgeLab_S (one p i : Fin (n + 1)) : w.edgeLab one p (w.S i) = w.labS p one i (su i) := by
  have h : ∀ b, south b ≠ north b := by decide
  rw [edgeLab, if_neg (show ¬ (w.S i).2 = north (w.letter (w.S i).1) from h _)]
  exact if_pos rfl

theorem edgeLab_I (one p i : Fin (n + 1)) :
    w.edgeLab one p (w.I i) = w.labI p one (pr i) i (su i) := by
  have h : ∀ b, inner b ≠ north b ∧ inner b ≠ south b := by decide
  rw [edgeLab, if_neg (show ¬ (w.I i).2 = north (w.letter (w.I i).1) from (h _).1),
    if_neg (show ¬ (w.I i).2 = south (w.letter (w.I i).1) from (h _).2)]
  rfl

variable {w} {one p : Fin (n + 1)}

namespace Mixed

theorem turn_pos (h : w.Mixed one p) : 0 < w.turn p := by
  obtain ⟨h1, h2, i, h3, h4, h5⟩ := h
  rcases w.before_cases (!w.letter p) p with ⟨-, h6⟩ | ⟨h6, -⟩
  · exfalso
    have hall : ∀ m : Fin (n + 1), 0 < m → m ≤ p → w.letter m = w.letter p := fun m h7 h8 => by
      rcases h8.eq_or_lt with rfl | h8
      · rfl
      · simpa using h6 m h7 h8
    have h01 : 0 < one := Fin.lt_def.2 (by rw [h1]; exact Nat.one_pos)
    exact h5 ((hall i (h01.trans h3) h4).trans (hall one h01 (h3.le.trans h4)).symm)
  · exact h6

theorem one_lt (h : w.Mixed one p) : one < p := by
  obtain ⟨-, -, i, h3, h4, -⟩ := h; exact h3.trans_le h4

theorem ne (h : w.Mixed one p) : p ≠ one := h.one_lt.ne'

end Mixed

/-- The tetrahedra of the collapse: `N_i` for `1 < i ≤ p`, `S_i` for `1 ≤ i < p`, `I_i` for
`1 < i < p`. -/
def IsTet (w : Word n) (one p : Fin (n + 1)) (x : Fin (n + 1) × Fin 4) : Prop :=
  (∃ i, one < i ∧ i ≤ p ∧ x = w.N i) ∨ (∃ i, one ≤ i ∧ i < p ∧ x = w.S i) ∨
    ∃ i, one < i ∧ i < p ∧ x = w.I i

/-- These are the corners that stay. -/
theorem isTet_iff (h : w.Mixed one p) (x : Fin (n + 1) × Fin 4) :
    w.IsTet one p x ↔ ¬ w.Removed x := by
  obtain ⟨i, k⟩ := x
  have h1 := h.one_val
  have h2 := h.p_val
  have h3 := Fin.lt_def.1 h.one_lt
  have e0 : i ≠ 0 ↔ i.val ≠ 0 := by rw [ne_eq, Fin.ext_iff, Fin.val_zero]
  have el : i ≠ Fin.last n ↔ i.val ≠ n := by rw [ne_eq, Fin.ext_iff, Fin.val_last]
  have hi := i.isLt
  rw [w.not_removed_iff (by omega), e0, el]
  have key : ∀ (b q r : Bool) (k : Fin 4), keptCorner b q r k = true ↔
      (q = false ∧ k = north b) ∨ (r = false ∧ k = south b) ∨
        (q = false ∧ r = false ∧ k = inner b) := by decide
  rw [key]
  simp only [IsTet, N, S, I, Prod.mk.injEq, decide_eq_false_iff_not, Fin.lt_def, Fin.le_def]
  constructor
  · rintro (⟨j, a, b, rfl, rfl⟩ | ⟨j, a, b, rfl, rfl⟩ | ⟨j, a, b, rfl, rfl⟩)
    · exact ⟨by omega, by omega, Or.inl ⟨by omega, rfl⟩⟩
    · exact ⟨by omega, by omega, Or.inr (Or.inl ⟨by omega, rfl⟩)⟩
    · exact ⟨by omega, by omega, Or.inr (Or.inr ⟨by omega, by omega, rfl⟩)⟩
  · rintro ⟨a, b, ⟨c, rfl⟩ | ⟨c, rfl⟩ | ⟨c, d, rfl⟩⟩
    · exact Or.inl ⟨i, by omega, by omega, rfl, rfl⟩
    · exact Or.inr (Or.inl ⟨i, by omega, by omega, rfl, rfl⟩)
    · exact Or.inr (Or.inr ⟨i, by omega, by omega, rfl, rfl⟩)

/-- A face pairing between tetrahedra of the collapse that keeps the labels. -/
def Row (w : Word n) (one p : Fin (n + 1)) (x : Fin (n + 1) × Fin 4) (f : Fin 4)
    (y : Fin (n + 1) × Fin 4) (g : Fin 4) (σ : Fin 4 → Fin 4) : Prop :=
  w.IsTet one p x ∧ w.IsTet one p y ∧ w.diagram.Through cut (x, f) (y, g) σ ∧
    Agree (w.edgeLab one p x) (w.edgeLab one p y) f σ

/-! ## The rows of the table -/

section Rows

variable (h : w.Mixed one p)

theorem isTet_N {i : Fin (n + 1)} (h1 : one < i) (h2 : i ≤ p) : w.IsTet one p (w.N i) :=
  Or.inl ⟨i, h1, h2, rfl⟩
theorem isTet_S {i : Fin (n + 1)} (h1 : one ≤ i) (h2 : i < p) : w.IsTet one p (w.S i) :=
  Or.inr (Or.inl ⟨i, h1, h2, rfl⟩)
theorem isTet_I {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) : w.IsTet one p (w.I i) :=
  Or.inr (Or.inr ⟨i, h1, h2, rfl⟩)

theorem pr_of {i j : Fin (n + 1)} (h : i.val + 1 = j.val) : pr j = i :=
  Fin.ext (by change j.val - 1 = i.val; omega)
theorem su_of {i j : Fin (n + 1)} (h : i.val + 1 = j.val) : su i = j :=
  Fin.ext (by have := j.isLt; change min (i.val + 1) n = j.val; omega)

theorem row_north_inner {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) :
    w.Row one p (w.N i) (fa (w.letter i)) (w.I i) (fb (w.letter i)) ![0, 1, 3, 2] :=
  ⟨isTet_N h1 h2.le, isTet_I h1 h2, (w.cross_north_inner i).through, by
    rw [edgeLab_N, edgeLab_I]; exact (w.agree_round _ _ _).1⟩

theorem row_south_inner {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) :
    w.Row one p (w.S i) (fb (w.letter i)) (w.I i) (fa (w.letter i)) ![0, 1, 3, 2] :=
  ⟨isTet_S h1.le h2, isTet_I h1 h2, (w.cross_south_inner i).through, by
    rw [edgeLab_S, edgeLab_I]; exact (w.agree_round _ _ _).2.1⟩

include h in
theorem row_north_south {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) :
    w.Row one p (w.N i) (fb (w.letter i)) (w.S i) (fa (w.letter i)) ![0, 1, 3, 2] := by
  have hv := h.p_val
  refine ⟨isTet_N h1 h2.le, isTet_S h1.le h2, w.through_north_south ?_ ?_, by
    rw [edgeLab_N, edgeLab_S]; exact (w.agree_round _ _ _).2.2⟩
  · exact ((Fin.zero_le one).trans_lt h1).ne'
  · rintro rfl
    have := Fin.lt_def.1 h2; rw [Fin.val_last] at this; omega

include h in
theorem row_middle_SN {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j ≤ p)
    (hl : w.letter j = w.letter i) : w.Row one p (w.S i) 0 (w.N j) 1 ![1, 0, 2, 3] := by
  have h3 : i < j := Fin.lt_def.2 (by omega)
  have h0 : 0 < i := Fin.lt_def.2 (by
    have := h.one_val; have := Fin.le_def.1 h1; rw [Fin.val_zero]; omega)
  refine ⟨isTet_S h1 (h3.trans_le h2), isTet_N (h1.trans_lt h3) h2,
    (w.cross_middle_same hij hl).1.through, ?_⟩
  rw [edgeLab_S, edgeLab_N, su_of hij, pr_of hij]
  exact ((w.agree_middle hij h0 i i).1 hl).1

include h in
theorem row_middle_SI {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j < p)
    (hl : w.letter j ≠ w.letter i) : w.Row one p (w.S i) 0 (w.I j) 1 ![1, 0, 2, 3] := by
  have h3 : i < j := Fin.lt_def.2 (by omega)
  have h0 : 0 < i := Fin.lt_def.2 (by
    have := h.one_val; have := Fin.le_def.1 h1; rw [Fin.val_zero]; omega)
  refine ⟨isTet_S h1 (h3.trans h2), isTet_I (h1.trans_lt h3) h2,
    (w.cross_middle_ne hij hl).1.through, ?_⟩
  rw [edgeLab_S, edgeLab_I, su_of hij, pr_of hij]
  exact ((w.agree_middle hij h0 i _).2 hl).1

theorem row_middle_II {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one < i) (h2 : j < p)
    (hl : w.letter j = w.letter i) : w.Row one p (w.I i) 0 (w.I j) 1 ![1, 0, 2, 3] := by
  have h3 : i < j := Fin.lt_def.2 (by omega)
  have h0 : 0 < i := (Fin.zero_le one).trans_lt h1
  refine ⟨isTet_I h1 (h3.trans h2), isTet_I (h1.trans h3) h2,
    (w.cross_middle_same hij hl).2.through, ?_⟩
  rw [edgeLab_I, edgeLab_I, su_of hij, pr_of hij]
  exact ((w.agree_middle hij h0 _ _).1 hl).2

theorem row_middle_IN {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one < i) (h2 : j ≤ p)
    (hl : w.letter j ≠ w.letter i) : w.Row one p (w.I i) 0 (w.N j) 1 ![1, 0, 2, 3] := by
  have h3 : i < j := Fin.lt_def.2 (by omega)
  have h0 : 0 < i := (Fin.zero_le one).trans_lt h1
  refine ⟨isTet_I h1 (h3.trans_le h2), isTet_N (h1.trans h3) h2,
    (w.cross_middle_ne hij hl).2.through, ?_⟩
  rw [edgeLab_I, edgeLab_N, su_of hij, pr_of hij]
  exact ((w.agree_middle hij h0 _ i).2 hl).2

include h in
theorem row_outer {i j : Fin (n + 1)} (hij : w.Next i j) (h1 : one ≤ i) (h2 : j ≤ p) :
    w.Row one p (w.S i) 1 (w.N j) 0 ![1, 0, 2, 3] := by
  have h0 : 0 < i := Fin.lt_def.2 (by
    have := h.one_val; have := Fin.le_def.1 h1; rw [Fin.val_zero]; omega)
  refine ⟨isTet_S h1 (hij.1.trans_le h2), isTet_N (h1.trans_lt hij.1) h2,
    (w.cross_outer hij).through, ?_⟩
  rw [edgeLab_S, edgeLab_N]
  exact w.agree_down hij h0 h2 _ _

include h in
theorem row_first_inner {j : Fin (n + 1)} (hj : one.val + 1 = j.val) :
    (w.letter j = w.letter one → w.Row one p (w.S one) (fb (w.letter one)) (w.I j) 1
      (permFirstInner (w.letter one))) ∧
    (w.letter j ≠ w.letter one → w.Row one p (w.S one) (fb (w.letter one)) (w.N j) 1
      (permFirstInner (w.letter one))) := by
  have h3 : one < j := Fin.lt_def.2 (by omega)
  have h4 := Fin.lt_def.1 h.one_lt
  have hjp : j ≤ p := Fin.le_def.2 (by omega)
  have ht := w.through_first_inner h.one_val hj
  constructor
  · intro hl
    rw [if_pos hl] at ht
    refine ⟨isTet_S le_rfl h.one_lt, isTet_I h3 (hjp.lt_of_ne ?_), ht, ?_⟩
    · rintro rfl
      obtain ⟨i, a, b, c⟩ := h.exists_ne
      have hij : i = j := Fin.ext (by
        have := Fin.lt_def.1 a; have := Fin.le_def.1 b; omega)
      exact c (hij ▸ hl)
    · rw [edgeLab_S, edgeLab_I, su_of hj, pr_of hj]
      exact (w.agree_first_inner h.one_val hj _).1 hl
  · intro hl
    rw [if_neg hl] at ht
    refine ⟨isTet_S le_rfl h.one_lt, isTet_N h3 hjp, ht, ?_⟩
    rw [edgeLab_S, edgeLab_N, su_of hj, pr_of hj]
    exact (w.agree_first_inner h.one_val hj one).2 hl

include h in
theorem row_last_inner {i : Fin (n + 1)} (hi : i.val + 1 = p.val) :
    (w.letter p = w.letter i → w.Row one p (w.N p) (fa (w.letter p)) (w.I i) 0
      (permLastInner (w.letter p))) ∧
    (w.letter p ≠ w.letter i → w.Row one p (w.N p) (fa (w.letter p)) (w.S i) 0
      (permLastInner (w.letter p))) := by
  have h3 : i < p := Fin.lt_def.2 (by omega)
  have h4 := Fin.lt_def.1 h.one_lt
  have hoi : one ≤ i := Fin.le_def.2 (by omega)
  have ht := w.through_last_inner h.p_val hi
  constructor
  · intro hl
    rw [if_pos hl] at ht
    refine ⟨isTet_N h.one_lt le_rfl, isTet_I (hoi.lt_of_ne ?_) h3, ht, ?_⟩
    · rintro rfl
      obtain ⟨i, a, b, c⟩ := h.exists_ne
      have hij : i = p := Fin.ext (by
        have := Fin.lt_def.1 a; have := Fin.le_def.1 b; omega)
      exact c (hij ▸ hl)
    · rw [edgeLab_N, edgeLab_I, su_of hi, pr_of hi]
      exact (w.agree_last_inner h.ne h.turn_pos hi _).1 hl
  · intro hl
    rw [if_neg hl] at ht
    refine ⟨isTet_N h.one_lt le_rfl, isTet_S hoi h3, ht, ?_⟩
    rw [edgeLab_N, edgeLab_S, su_of hi, pr_of hi]
    exact (w.agree_last_inner h.ne h.turn_pos hi i).2 hl

include h in
theorem row_first_outer {t : Fin (n + 1)} (h1 : one < t) (ht : w.letter t ≠ w.letter one)
    (hmin : ∀ m, one < m → w.letter m ≠ w.letter one → t ≤ m) :
    w.Row one p (w.S one) (fa (w.letter one)) (w.N t) 0 (permFirstOuter (w.letter one)) := by
  obtain ⟨i, a, b, c⟩ := h.exists_ne
  have h4 := Fin.lt_def.1 h.one_lt
  refine ⟨isTet_S le_rfl h.one_lt, isTet_N h1 ((hmin i a c).trans b),
    w.through_first_outer h.one_val ?_ h1 ht hmin, ?_⟩
  · intro hc
    have := congrArg Fin.val hc
    have := h.p_val; rw [Fin.val_last] at *; omega
  · rw [edgeLab_S, edgeLab_N]
    exact w.agree_first_outer' h.one_val ht hmin _ _

include h in
theorem row_last_outer :
    w.Row one p (w.N p) (fb (w.letter p)) (w.S (w.turn p)) 1 (permLastOuter (w.letter p)) := by
  have ht := h.turn_pos
  obtain ⟨h1, -⟩ | ⟨-, h2, h3, h4⟩ := w.before_cases (!w.letter p) p
  · exact absurd h1 ht.ne'
  have hl : w.letter (w.turn p) ≠ w.letter p := by
    rw [show w.letter (w.turn p) = !w.letter p from h3]; cases w.letter p <;> decide
  refine ⟨isTet_N h.one_lt le_rfl, isTet_S (Fin.le_def.2 ?_) h2,
    w.through_last_outer h.p_val ((Fin.zero_le one).trans_lt h.one_lt).ne' h2 hl
      fun m hm hlm => ?_, ?_⟩
  · have := Fin.lt_def.1 ht; rw [Fin.val_zero] at this; have := h.one_val; omega
  · by_contra hc
    exact h4 m (not_le.1 hc) hm (Bool.eq_not.2 hlm)
  · rw [edgeLab_N, edgeLab_S]
    exact w.agree_last_outer' h.ne ht _ _

end Rows

/-- A row can be read backwards. -/
theorem Row.symm {x y : Fin (n + 1) × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4}
    (hr : w.Row one p x f y g σ) (hσ : σ f = g) : ∃ τ, w.Row one p y g x f τ := by
  obtain ⟨hx, hy, ht, ha⟩ := hr
  obtain ⟨τ, h1, h2⟩ := ht.symm
  have hinj : Function.Injective σ := Function.LeftInverse.injective h2
  have hsurj : Function.Surjective σ := Finite.injective_iff_surjective.1 hinj
  refine ⟨τ, hy, hx, h1, fun u v huv hu hv => ?_⟩
  obtain ⟨u', rfl⟩ := hsurj u
  obtain ⟨v', rfl⟩ := hsurj v
  rw [h2, h2]
  exact (ha u' v' (fun e => huv (by rw [e])) (fun e => hu (by rw [e, hσ]))
    (fun e => hv (by rw [e, hσ]))).symm

/-- **The table**: the face pairings of the collapse, each in one direction. -/
inductive Table (w : Word n) (one p : Fin (n + 1)) :
    Fin (n + 1) × Fin 4 → Fin 4 → Fin (n + 1) × Fin 4 → Fin 4 → (Fin 4 → Fin 4) → Prop
  | north_inner {i} : one < i → i < p →
      Table w one p (w.N i) (fa (w.letter i)) (w.I i) (fb (w.letter i)) ![0, 1, 3, 2]
  | south_inner {i} : one < i → i < p →
      Table w one p (w.S i) (fb (w.letter i)) (w.I i) (fa (w.letter i)) ![0, 1, 3, 2]
  | north_south {i} : one < i → i < p →
      Table w one p (w.N i) (fb (w.letter i)) (w.S i) (fa (w.letter i)) ![0, 1, 3, 2]
  | middle_SN {i j} : i.val + 1 = j.val → one ≤ i → j ≤ p → w.letter j = w.letter i →
      Table w one p (w.S i) 0 (w.N j) 1 ![1, 0, 2, 3]
  | middle_SI {i j} : i.val + 1 = j.val → one ≤ i → j < p → w.letter j ≠ w.letter i →
      Table w one p (w.S i) 0 (w.I j) 1 ![1, 0, 2, 3]
  | middle_II {i j} : i.val + 1 = j.val → one < i → j < p → w.letter j = w.letter i →
      Table w one p (w.I i) 0 (w.I j) 1 ![1, 0, 2, 3]
  | middle_IN {i j} : i.val + 1 = j.val → one < i → j ≤ p → w.letter j ≠ w.letter i →
      Table w one p (w.I i) 0 (w.N j) 1 ![1, 0, 2, 3]
  | outer {i j} : w.Next i j → one ≤ i → j ≤ p →
      Table w one p (w.S i) 1 (w.N j) 0 ![1, 0, 2, 3]
  | first_inner_I {j} : one.val + 1 = j.val → w.letter j = w.letter one →
      Table w one p (w.S one) (fb (w.letter one)) (w.I j) 1 (permFirstInner (w.letter one))
  | first_inner_N {j} : one.val + 1 = j.val → w.letter j ≠ w.letter one →
      Table w one p (w.S one) (fb (w.letter one)) (w.N j) 1 (permFirstInner (w.letter one))
  | last_inner_I {i} : i.val + 1 = p.val → w.letter p = w.letter i →
      Table w one p (w.N p) (fa (w.letter p)) (w.I i) 0 (permLastInner (w.letter p))
  | last_inner_S {i} : i.val + 1 = p.val → w.letter p ≠ w.letter i →
      Table w one p (w.N p) (fa (w.letter p)) (w.S i) 0 (permLastInner (w.letter p))
  | first_outer {t} : one < t → w.letter t ≠ w.letter one →
      (∀ m, one < m → w.letter m ≠ w.letter one → t ≤ m) →
      Table w one p (w.S one) (fa (w.letter one)) (w.N t) 0 (permFirstOuter (w.letter one))
  | last_outer :
      Table w one p (w.N p) (fb (w.letter p)) (w.S (w.turn p)) 1 (permLastOuter (w.letter p))

theorem Table.row (h : w.Mixed one p) {x y : Fin (n + 1) × Fin 4} {f g : Fin 4}
    {σ : Fin 4 → Fin 4} (t : w.Table one p x f y g σ) : w.Row one p x f y g σ := by
  cases t with
  | north_inner a b => exact row_north_inner a b
  | south_inner a b => exact row_south_inner a b
  | north_south a b => exact row_north_south h a b
  | middle_SN a b c d => exact row_middle_SN h a b c d
  | middle_SI a b c d => exact row_middle_SI h a b c d
  | middle_II a b c d => exact row_middle_II a b c d
  | middle_IN a b c d => exact row_middle_IN a b c d
  | outer a b c => exact row_outer h a b c
  | first_inner_I a b => exact (row_first_inner h a).1 b
  | first_inner_N a b => exact (row_first_inner h a).2 b
  | last_inner_I a b => exact (row_last_inner h a).1 b
  | last_inner_S a b => exact (row_last_inner h a).2 b
  | first_outer a b c => exact row_first_outer h a b c
  | last_outer => exact row_last_outer h

/-- The correspondence takes the face to the face. -/
theorem Table.map_face {x y : Fin (n + 1) × Fin 4} {f g : Fin 4}
    {σ : Fin 4 → Fin 4} (t : w.Table one p x f y g σ) : σ f = g := by
  have s1 : ∀ b, (![0, 1, 3, 2] : Fin 4 → Fin 4) (fa b) = fb b := by decide
  have s2 : ∀ b, (![0, 1, 3, 2] : Fin 4 → Fin 4) (fb b) = fa b := by decide
  have s3 : ∀ b, permFirstInner b (fb b) = 1 := by decide
  have s4 : ∀ b, permLastInner b (fa b) = 0 := by decide
  have s5 : ∀ b, permFirstOuter b (fa b) = 0 := by decide
  have s6 : ∀ b, permLastOuter b (fb b) = 1 := by decide
  cases t <;> first | rfl | exact s1 _ | exact s2 _ | exact s3 _ | exact s4 _ | exact s5 _ |
    exact s6 _

/-- **The table covers every face** of every tetrahedron of the collapse, in one direction or the
other. -/
theorem exists_table (h : w.Mixed one p) {x : Fin (n + 1) × Fin 4} (hx : w.IsTet one p x)
    (f : Fin 4) : (∃ y g σ, w.Table one p x f y g σ) ∨ ∃ y g σ, w.Table one p y g x f σ := by
  have hf : ∀ (b : Bool) (f : Fin 4), f = 0 ∨ f = 1 ∨ f = fa b ∨ f = fb b := by decide
  have h1 := h.one_val
  have hp := h.p_val
  -- A crossing after `1` has one before it, and a crossing before `p` one after it.
  have hpred : ∀ i : Fin (n + 1), one < i → ∃ j, j.val + 1 = i.val ∧ one ≤ j := fun i hi => by
    have := Fin.lt_def.1 hi
    exact ⟨pr i, by change i.val - 1 + 1 = _; omega, Fin.le_def.2 (by
      change _ ≤ i.val - 1; omega)⟩
  have hsucc : ∀ i : Fin (n + 1), i < p → ∃ j, i.val + 1 = j.val ∧ j ≤ p := fun i hi => by
    have := Fin.lt_def.1 hi
    exact ⟨⟨i.val + 1, by omega⟩, rfl, Fin.le_def.2 this⟩
  rcases hx with ⟨i, hi1, hi2, rfl⟩ | ⟨i, hi1, hi2, rfl⟩ | ⟨i, hi1, hi2, rfl⟩ <;>
    rcases hf (w.letter i) f with rfl | rfl | rfl | rfl
  · -- `N`, outer column
    rcases w.before_cases (w.letter i) i with ⟨-, h2⟩ | ⟨h2, h3, h4, h5⟩
    · have h01 : 0 < one := Fin.lt_def.2 (by rw [h1]; exact Nat.one_pos)
      have hne := h2 one h01 hi1
      have hτ : w.Table one p _ _ _ _ _ := (.first_outer hi1 hne.symm fun m a b => by
        by_contra hc
        refine h2 m (h01.trans a) (not_le.1 hc) ?_
        revert b hne; cases w.letter m <;> cases w.letter i <;> cases w.letter one <;> simp)
      exact Or.inr ⟨_, _, _, hτ⟩
    · have hnext : w.Next (w.before (w.letter i) i) i := ⟨h3, h4.symm, fun m a b => by
        by_contra hc; exact h5 m a (not_le.1 hc) (b.trans h4)⟩
      have hτ : w.Table one p _ _ _ _ _ := (.outer hnext (Fin.le_def.2 (by
        have := Fin.lt_def.1 h2; rw [Fin.val_zero] at this; omega)) hi2)
      exact Or.inr ⟨_, _, _, hτ⟩
  · -- `N`, middle column
    obtain ⟨j, hj, hj1⟩ := hpred i hi1
    by_cases hl : w.letter i = w.letter j
    · have hτ : w.Table one p _ _ _ _ _ := (.middle_SN hj hj1 hi2 hl)
      exact Or.inr ⟨_, _, _, hτ⟩
    · rcases hj1.eq_or_lt with rfl | hj1
      · have hτ : w.Table one p _ _ _ _ _ := (.first_inner_N hj hl)
        exact Or.inr ⟨_, _, _, hτ⟩
      · have hτ : w.Table one p _ _ _ _ _ := (.middle_IN hj hj1 hi2 hl)
        exact Or.inr ⟨_, _, _, hτ⟩
  · rcases hi2.eq_or_lt with rfl | hi2
    · obtain ⟨j, hj, -⟩ := hpred i hi1
      by_cases hl : w.letter i = w.letter j
      · exact Or.inl ⟨_, _, _, .last_inner_I hj hl⟩
      · exact Or.inl ⟨_, _, _, .last_inner_S hj hl⟩
    · exact Or.inl ⟨_, _, _, .north_inner hi1 hi2⟩
  · rcases hi2.eq_or_lt with rfl | hi2
    · exact Or.inl ⟨_, _, _, .last_outer⟩
    · exact Or.inl ⟨_, _, _, .north_south hi1 hi2⟩
  · -- `S`, middle column
    obtain ⟨j, hj, hj1⟩ := hsucc i hi2
    by_cases hl : w.letter j = w.letter i
    · exact Or.inl ⟨_, _, _, .middle_SN hj hi1 hj1 hl⟩
    · rcases hj1.eq_or_lt with rfl | hj1
      · have hτ : w.Table one _ _ _ _ _ _ := (.last_inner_S hj hl)
        exact Or.inr ⟨_, _, _, hτ⟩
      · exact Or.inl ⟨_, _, _, .middle_SI hj hi1 hj1 hl⟩
  · -- `S`, outer column
    by_cases hex : ∃ m, i < m ∧ m ≤ p ∧ w.letter m = w.letter i
    · have hne : (Finset.univ.filter fun m => i < m ∧ w.letter m = w.letter i).Nonempty := by
        obtain ⟨m, a, -, c⟩ := hex
        exact ⟨m, Finset.mem_filter.2 ⟨Finset.mem_univ _, a, c⟩⟩
      obtain ⟨-, a, c⟩ := Finset.mem_filter.1 (Finset.min'_mem _ hne)
      have hmin : ∀ m, i < m → w.letter m = w.letter i →
          (Finset.univ.filter fun m => i < m ∧ w.letter m = w.letter i).min' hne ≤ m :=
        fun m d e => Finset.min'_le _ _ (Finset.mem_filter.2 ⟨Finset.mem_univ _, d, e⟩)
      obtain ⟨m, d, e, k⟩ := hex
      exact Or.inl ⟨_, _, _, .outer ⟨a, c, hmin⟩ hi1 ((hmin m d k).trans e)⟩
    · have hno : ∀ m, i < m → m ≤ p → w.letter m ≠ w.letter i := fun m a b c => hex ⟨m, a, b, c⟩
      have hip := hno p hi2 le_rfl
      have h0 : 0 < i := Fin.lt_def.2 (by
        have := Fin.le_def.1 hi1; rw [Fin.val_zero]; omega)
      have hti : w.turn p = i := w.before_eq h0 hi2 (Bool.eq_not.2 hip.symm) fun m a b c => by
        refine hno m a b.le ?_
        rw [c]; exact (Bool.eq_not.2 hip.symm).symm
      have hτ : w.Table one p _ _ _ _ _ := (.last_outer)
      rw [hti] at hτ
      exact Or.inr ⟨_, _, _, hτ⟩
  · rcases hi1.eq_or_lt with rfl | hi1
    · -- the first crossing after `1` with another letter
      have hne : (Finset.univ.filter fun m => one < m ∧ w.letter m ≠ w.letter one).Nonempty := by
        obtain ⟨m, a, -, c⟩ := h.exists_ne
        exact ⟨m, Finset.mem_filter.2 ⟨Finset.mem_univ _, a, c⟩⟩
      obtain ⟨-, a, c⟩ := Finset.mem_filter.1 (Finset.min'_mem _ hne)
      exact Or.inl ⟨_, _, _, .first_outer a c fun m d e =>
        Finset.min'_le _ _ (Finset.mem_filter.2 ⟨Finset.mem_univ _, d, e⟩)⟩
    · have hτ : w.Table one p _ _ _ _ _ := (.north_south hi1 hi2)
      exact Or.inr ⟨_, _, _, hτ⟩
  · rcases hi1.eq_or_lt with rfl | hi1
    · obtain ⟨j, hj, -⟩ := hsucc one hi2
      by_cases hl : w.letter j = w.letter one
      · exact Or.inl ⟨_, _, _, .first_inner_I hj hl⟩
      · exact Or.inl ⟨_, _, _, .first_inner_N hj hl⟩
    · exact Or.inl ⟨_, _, _, .south_inner hi1 hi2⟩
  · -- `I`, down the middle column
    obtain ⟨j, hj, hj1⟩ := hsucc i hi2
    by_cases hl : w.letter j = w.letter i
    · rcases hj1.eq_or_lt with rfl | hj1
      · have hτ : w.Table one _ _ _ _ _ _ := (.last_inner_I hj hl)
        exact Or.inr ⟨_, _, _, hτ⟩
      · exact Or.inl ⟨_, _, _, .middle_II hj hi1 hj1 hl⟩
    · exact Or.inl ⟨_, _, _, .middle_IN hj hi1 hj1 hl⟩
  · -- `I`, up the middle column
    obtain ⟨j, hj, hj1⟩ := hpred i hi1
    by_cases hl : w.letter i = w.letter j
    · rcases hj1.eq_or_lt with rfl | hj1
      · have hτ : w.Table one p _ _ _ _ _ := (.first_inner_I hj hl)
        exact Or.inr ⟨_, _, _, hτ⟩
      · have hτ : w.Table one p _ _ _ _ _ := (.middle_II hj hj1 hi2 hl)
        exact Or.inr ⟨_, _, _, hτ⟩
    · have hτ : w.Table one p _ _ _ _ _ := (.middle_SI hj hj1 hi2 hl)
      exact Or.inr ⟨_, _, _, hτ⟩
  · have hτ : w.Table one p _ _ _ _ _ := (.south_inner hi1 hi2)
    exact Or.inr ⟨_, _, _, hτ⟩
  · have hτ : w.Table one p _ _ _ _ _ := (.north_inner hi1 hi2)
    exact Or.inr ⟨_, _, _, hτ⟩

/-- Every face of every tetrahedron of the collapse is glued by a row. -/
theorem exists_row (h : w.Mixed one p) {x : Fin (n + 1) × Fin 4} (hx : w.IsTet one p x)
    (f : Fin 4) : ∃ y g σ, w.Row one p x f y g σ := by
  rcases exists_table h hx f with ⟨y, g, σ, t⟩ | ⟨y, g, σ, t⟩
  · exact ⟨y, g, σ, t.row h⟩
  · obtain ⟨τ, hτ⟩ := (t.row h).symm t.map_face
    exact ⟨y, g, τ, hτ⟩

/-- **Every face pairing of the collapsed triangulation keeps the labels of the edges.** -/
theorem edgeLab_glued [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) {x y : Fin (n + 1) × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4}
    (hx : ¬ w.Removed x) (hy : ¬ w.Removed y) (ht : w.diagram.Through cut (x, f) (y, g) σ) :
    Agree (w.edgeLab one p x) (w.edgeLab one p y) f σ := by
  have hn : 2 ≤ n := by
    have := h.p_val; have := h.one_val; have := Fin.lt_def.1 h.one_lt; omega
  obtain ⟨y', g', σ', h1, h2, h3, h4⟩ := exists_row h ((isTet_iff h x).2 hx) f
  obtain ⟨h5, rfl⟩ := Through.unique (p := (x, f)) (q := (y, g)) (q' := (y', g'))
    (w.collapsible hn) hx hy ((isTet_iff h y').1 h2) ht h3
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h5
  exact h4

end Word

end QOU.Core.OctahedralGluing
