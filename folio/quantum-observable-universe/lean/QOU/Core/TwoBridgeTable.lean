import QOU.Core.TwoBridgeSegments

/-!
# QOU.Core.TwoBridgeTable — the face pairings of the collapsed 2-bridge triangulation

The collapsed triangulation of the 2-bridge diagram of a word with crossings `0, …, n` has the
tetrahedra `N_i`, `S_i`, `I_i` (north, south and inner corner of the crossing `i`) for
`2 ≤ i ≤ n - 2`, with `S_1` and `N_{n-1}`. We find all face pairings, for words whose crossings
`1, …, n - 1` do not all have the same letter (the others give the torus links `T(2, n + 1)`).

Each tetrahedron has the vertices `0` (bottom), `1` (top), `2` and `3`. The faces `2` and `3`
contain the axis of the crossing: we write `N → I` for the face of `N_i` towards `I_i`, and
`N → O` for the one towards the outer corner. The face `1` of `N` and `I` and the face `0` of `S`
and `I` lie on the middle column; the face `0` of `N` and the face `1` of `S` lie on the outer
column.

* Round a crossing: `N → I` to `I → N`, `S → I` to `I → S` (`through_north_inner`,
  `through_south_inner`), and `N → O` to `S → O` (`through_north_south`).
* Down the middle column, from `i` to `i + 1`: `S` to `N` and `I` to `I` if the letters agree,
  `S` to `I` and `I` to `N` if not (`cross_middle_same`, `cross_middle_ne`); the face of `I_1`
  is replaced by `S_1 → I`, that of `I_{n-1}` by `N_{n-1} → I` (`through_first_inner`,
  `through_last_inner`).
* Down an outer column, from `i` to the next crossing with its letter: `S` to `N` (`cross_outer`).
* `S_1 → O` to the face `0` of `N_t`, for the first `t ≥ 1` with another letter than `1`
  (`through_first_outer`), and `N_{n-1} → O` to the face `1` of `S_t`, for the last `t ≤ n - 1`
  with another letter than `n - 1` (`through_last_outer`).

Finite combinatorics; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Diagram

variable {N : ℕ} (D : Diagram N) {s : Fin N × Fin 4}

/-- The face `p` is glued to the face `q` by the correspondence `τ`. -/
def Cross (p q : (Fin N × Fin 4) × Fin 4) (τ : Fin 4 → Fin 4) : Prop :=
  D.cornerPartner p.1 p.2 = q ∧ D.cornerPerm p.1 p.2 = τ

variable {D}

theorem Cross.symm {p q : (Fin N × Fin 4) × Fin 4} {τ : Fin 4 → Fin 4} (h : D.Cross p q τ) :
    D.Cross q p τ := by
  obtain ⟨rfl, rfl⟩ := h
  exact ⟨D.cornerPartner_partner p.1 p.2, D.cornerPerm_partner p.1 p.2⟩

theorem Cross.through {p q : (Fin N × Fin 4) × Fin 4} {τ : Fin 4 → Fin 4} (h : D.Cross p q τ) :
    D.Through s p q τ := by
  obtain ⟨rfl, rfl⟩ := h; exact Through.cross

/-- Pass a removed corner. -/
theorem Through.pass {p r : (Fin N × Fin 4) × Fin 4} {y : Fin N × Fin 4} {g : Fin 4}
    {σ τ : Fin 4 → Fin 4} (h : D.Through s p (y, g) σ) (a b : Fin 4)
    (hq : D.CrushedEdge s y a b) (hr : D.Cross (y, Equiv.swap a b g) r τ) :
    D.Through s p r (τ ∘ Equiv.swap a b ∘ σ) := by
  obtain ⟨rfl, rfl⟩ := hr; exact h.step a b hq

theorem Through.congr {p q : (Fin N × Fin 4) × Fin 4} {σ τ : Fin 4 → Fin 4}
    (h : D.Through s p q σ) (hσ : σ = τ) : D.Through s p q τ := hσ ▸ h

/-- Round the axis, anticlockwise. -/
theorem cross_axis (c : Fin N) (k : Fin 4) :
    D.Cross ((c, k), 2) ((c, k + 1), 3) ![0, 1, 3, 2] :=
  ⟨by simp [cornerPartner], by simp [cornerPerm]⟩

/-- **Across a segment of an alternating diagram**, on both sides. -/
theorem cross_segment (hD : D.Alternating) {c c' : Fin N} {k j : Fin 4}
    (h : D.opp (c, k) = (c', j)) :
    D.Cross ((c, k), outerFace k) ((c', j - 1), outerFace j) ![1, 0, 2, 3] ∧
      D.Cross ((c, k - 1), outerFace k) ((c', j), outerFace j) ![1, 0, 2, 3] := by
  have halt : j.val % 2 ≠ k.val % 2 := by have := hD (c, k); rwa [h] at this
  have key : ∀ k j : Fin 4, j.val % 2 ≠ k.val % 2 →
      ¬ (outerFace k = 2 ∨ outerFace k = 3 ∨ outerFace j = outerFace k) := by decide
  have h1 : D.cornerPartner (c, k) (outerFace k) = ((c', j - 1), outerFace j) := by
    rw [cornerPartner_left, acrossLeft, h]
  have h2 : D.cornerPartner (c, k - 1) (outerFace k) = ((c', j), outerFace j) := by
    rw [cornerPartner_right D c (k - 1) (outerFace k) (outerFace_ne_two k) (outerFace_ne_three k)
      (outerFace_sub_one k), acrossRight, sub_add_cancel, h]
  refine ⟨⟨h1, ?_⟩, ⟨h2, ?_⟩⟩
  · rw [cornerPerm, h1]; exact if_neg (key k j halt)
  · rw [cornerPerm, h2]; exact if_neg (key k j halt)

end Diagram

namespace Word

variable {n : ℕ} (w : Word n)

/-- The inner corner of a crossing. -/
def inner (b : Bool) : Fin 4 := if b then 2 else 3

/-- The north, south and inner corner of the crossing `i`. -/
def N (i : Fin (n + 1)) : Fin (n + 1) × Fin 4 := (i, north (w.letter i))
@[inherit_doc N] def S (i : Fin (n + 1)) : Fin (n + 1) × Fin 4 := (i, south (w.letter i))
@[inherit_doc N] def I (i : Fin (n + 1)) : Fin (n + 1) × Fin 4 := (i, inner (w.letter i))

/-- The outer corner of the crossing `i`. -/
def O (i : Fin (n + 1)) : Fin (n + 1) × Fin 4 := (i, outerCorner (w.letter i))

/-- The face `N → I`; it is also the face `S → O` and the face `I → S`. -/
def fa (b : Bool) : Fin 4 := if b then 2 else 3

/-- The face `N → O`; it is also the face `S → I` and the face `I → N`. -/
def fb (b : Bool) : Fin 4 := if b then 3 else 2

/-! ## Round a crossing -/

theorem cross_north_inner (i : Fin (n + 1)) :
    w.diagram.Cross (w.N i, fa (w.letter i)) (w.I i, fb (w.letter i)) ![0, 1, 3, 2] := by
  unfold N I
  cases w.letter i with
  | true => exact cross_axis i 1
  | false => exact (cross_axis i 3).symm

theorem cross_south_inner (i : Fin (n + 1)) :
    w.diagram.Cross (w.S i, fb (w.letter i)) (w.I i, fa (w.letter i)) ![0, 1, 3, 2] := by
  unfold S I
  cases w.letter i with
  | true => exact (cross_axis i 2).symm
  | false => exact cross_axis i 2

theorem cross_north_outer (i : Fin (n + 1)) :
    w.diagram.Cross (w.N i, fb (w.letter i)) (w.O i, fa (w.letter i)) ![0, 1, 3, 2] := by
  unfold N O
  cases w.letter i with
  | true => exact (cross_axis i 0).symm
  | false => exact cross_axis i 0

theorem cross_south_outer (i : Fin (n + 1)) :
    w.diagram.Cross (w.S i, fa (w.letter i)) (w.O i, fb (w.letter i)) ![0, 1, 3, 2] := by
  unfold S O
  cases w.letter i with
  | true => exact cross_axis i 3
  | false => exact (cross_axis i 1).symm

/-- **Round a crossing past its outer corner**: `N → O` is glued to `S → O`. -/
theorem through_north_south {i : Fin (n + 1)} (h0 : i ≠ 0) (hn : i ≠ Fin.last n) :
    w.diagram.Through cut (w.N i, fb (w.letter i)) (w.S i, fa (w.letter i)) ![0, 1, 3, 2] := by
  have hs : ∀ b, Equiv.swap (2 : Fin 4) 3 (fa b) = fb b := by decide
  have h := (w.cross_north_outer i).through (s := cut)
  refine (h.pass 2 3 (w.crushed_outer h0 hn) ?_).congr
    (show ![0, 1, 3, 2] ∘ Equiv.swap 2 3 ∘ ![0, 1, 3, 2] = _ by decide)
  rw [hs]
  exact (w.cross_south_outer i).symm

/-! ## Down the columns -/

/-- **Down the middle column, same letters.** -/
theorem cross_middle_same {i j : Fin (n + 1)} (h : i.val + 1 = j.val)
    (hl : w.letter j = w.letter i) :
    w.diagram.Cross (w.S i, 0) (w.N j, 1) ![1, 0, 2, 3] ∧
      w.diagram.Cross (w.I i, 0) (w.I j, 1) ![1, 0, 2, 3] := by
  have hc := cross_segment w.diagram_alternating (w.opp_middle h)
  unfold N S I
  rw [hl] at hc ⊢
  cases hi : w.letter i <;> rw [hi] at hc
  · exact ⟨hc.2, hc.1⟩
  · exact ⟨hc.1, hc.2⟩

/-- **Down the middle column, different letters.** -/
theorem cross_middle_ne {i j : Fin (n + 1)} (h : i.val + 1 = j.val)
    (hl : w.letter j ≠ w.letter i) :
    w.diagram.Cross (w.S i, 0) (w.I j, 1) ![1, 0, 2, 3] ∧
      w.diagram.Cross (w.I i, 0) (w.N j, 1) ![1, 0, 2, 3] := by
  have hc := cross_segment w.diagram_alternating (w.opp_middle h)
  unfold N S I
  cases hi : w.letter i <;> cases hj : w.letter j <;> rw [hi, hj] at hc <;>
    first
    | exact absurd (hj.trans hi.symm) hl
    | exact ⟨hc.1, hc.2⟩
    | exact ⟨hc.2, hc.1⟩

/-- **Down an outer column.** -/
theorem cross_outer {i j : Fin (n + 1)} (h : w.Next i j) :
    w.diagram.Cross (w.S i, 1) (w.N j, 0) ![1, 0, 2, 3] := by
  have hc := cross_segment w.diagram_alternating (w.opp_outer h)
  unfold N S
  rw [h.2.1]
  cases hi : w.letter i <;> rw [hi] at hc
  · exact hc.1
  · exact hc.2

/-- Across the cap. -/
theorem cross_cap {t : Fin (n + 1)} (ht : w.letter t = true)
    (hmin : ∀ m, w.letter m = true → t ≤ m) :
    w.diagram.Cross (w.I 0, 1) (w.N t, 0) ![1, 0, 2, 3] := by
  have hc := cross_segment w.diagram_alternating (w.opp_cap ht hmin)
  unfold N I
  rw [ht, w.first]
  exact hc.2

/-- Across the cup. -/
theorem cross_cup {t : Fin (n + 1)} (ht : w.letter t = !w.letter (Fin.last n))
    (hmax : ∀ m, w.letter m = !w.letter (Fin.last n) → m ≤ t) :
    w.diagram.Cross (w.I (Fin.last n), 0) (w.S t, 1) ![1, 0, 2, 3] := by
  have hc := cross_segment w.diagram_alternating (w.opp_cup ht hmax)
  unfold S I
  cases hL : w.letter (Fin.last n) <;> rw [hL] at ht <;> rw [ht] at hc ⊢
  · exact hc.1
  · exact hc.2

/-! ## Crushed edges at the crossings `0`, `1`, `n - 1`, `n` -/

/-- The equatorial vertices of `N`, `S`, `I` used below. -/
theorem crushed_north_one {i j : Fin (n + 1)} (h0 : j = 0) (h : j.val + 1 = i.val) :
    w.diagram.CrushedEdge cut (w.N i) 0 (fb (w.letter i)) := by
  subst h0
  have ho : (w.diagram.opp (i, half (w.letter i) true 1)).1 = 0 := by
    rw [← w.opp_middle h, w.diagram.opp_opp]
  unfold N
  cases hi : w.letter i <;> rw [hi] at ho
  · exact (w.crushed_over (k := 0) (v := 2) (Or.inl rfl) rfl).2 ho
  · exact (w.crushed_over (k := 1) (v := 3) (Or.inr rfl) rfl).2 ho

theorem crushed_inner_one {i j : Fin (n + 1)} (h0 : j = 0) (h : j.val + 1 = i.val) :
    w.diagram.CrushedEdge cut (w.I i) 0 (fa (w.letter i)) := by
  subst h0
  have ho : (w.diagram.opp (i, half (w.letter i) true 1)).1 = 0 := by
    rw [← w.opp_middle h, w.diagram.opp_opp]
  unfold I
  cases hi : w.letter i <;> rw [hi] at ho
  · exact (w.crushed_over (k := 3) (v := 3) (Or.inr rfl) rfl).2 ho
  · exact (w.crushed_over (k := 2) (v := 2) (Or.inl rfl) rfl).2 ho

theorem crushed_south_pen {i j : Fin (n + 1)} (hn : j = Fin.last n) (h : i.val + 1 = j.val) :
    w.diagram.CrushedEdge cut (w.S i) 1 (fa (w.letter i)) := by
  subst hn
  have ho : (w.diagram.opp (i, half (w.letter i) false 1)).1 = Fin.last n := by
    rw [w.opp_middle h]
  unfold S
  cases hi : w.letter i <;> rw [hi] at ho
  · exact (w.crushed_under (k := 2) (v := 3) (Or.inr rfl) rfl).2 ho
  · exact (w.crushed_under (k := 3) (v := 2) (Or.inl rfl) rfl).2 ho

theorem crushed_inner_pen {i j : Fin (n + 1)} (hn : j = Fin.last n) (h : i.val + 1 = j.val) :
    w.diagram.CrushedEdge cut (w.I i) 1 (fb (w.letter i)) := by
  subst hn
  have ho : (w.diagram.opp (i, half (w.letter i) false 1)).1 = Fin.last n := by
    rw [w.opp_middle h]
  unfold I
  cases hi : w.letter i <;> rw [hi] at ho
  · exact (w.crushed_under (k := 3) (v := 2) (Or.inl rfl) rfl).2 ho
  · exact (w.crushed_under (k := 2) (v := 3) (Or.inr rfl) rfl).2 ho

theorem crushed_south_zero : w.diagram.CrushedEdge cut (w.S 0) 1 2 := by
  unfold S; rw [w.first]
  exact (w.crushed_over (k := 2) (v := 2) (Or.inl rfl) rfl).1 rfl

theorem crushed_inner_zero : w.diagram.CrushedEdge cut (w.I 0) 1 3 := by
  unfold I; rw [w.first]
  exact (w.crushed_over (k := 3) (v := 3) (Or.inr rfl) rfl).1 rfl

theorem crushed_north_last :
    w.diagram.CrushedEdge cut (w.N (Fin.last n)) 0 (fa (w.letter (Fin.last n))) := by
  unfold N
  cases w.letter (Fin.last n)
  · exact (w.crushed_under (k := 0) (v := 3) (Or.inr rfl) rfl).1 rfl
  · exact (w.crushed_under (k := 1) (v := 2) (Or.inl rfl) rfl).1 rfl

theorem crushed_inner_last :
    w.diagram.CrushedEdge cut (w.I (Fin.last n)) 0 (fb (w.letter (Fin.last n))) := by
  unfold I
  cases w.letter (Fin.last n)
  · exact (w.crushed_under (k := 3) (v := 2) (Or.inl rfl) rfl).1 rfl
  · exact (w.crushed_under (k := 2) (v := 3) (Or.inr rfl) rfl).1 rfl

/-! ## The detours -/

/-- The correspondence of `S_1 → I`. -/
def permFirstInner (b : Bool) : Fin 4 → Fin 4 := if b then ![2, 0, 3, 1] else ![3, 0, 1, 2]

/-- The correspondence of `N_{n-1} → I`. -/
def permLastInner (b : Bool) : Fin 4 → Fin 4 := if b then ![1, 3, 0, 2] else ![1, 2, 3, 0]

/-- The correspondence of `S_1 → O`. -/
def permFirstOuter (b : Bool) : Fin 4 → Fin 4 := if b then ![2, 1, 0, 3] else ![3, 1, 2, 0]

/-- The correspondence of `N_{n-1} → O`. -/
def permLastOuter (b : Bool) : Fin 4 → Fin 4 := if b then ![0, 3, 2, 1] else ![0, 2, 1, 3]

/-- **`S_1 → I`** goes through `I_1` down the middle column. -/
theorem through_first_inner {i j : Fin (n + 1)} (hi : i.val = 1) (h : i.val + 1 = j.val) :
    w.diagram.Through cut (w.S i, fb (w.letter i))
      (if w.letter j = w.letter i then w.I j else w.N j, 1) (permFirstInner (w.letter i)) := by
  have h1 := (w.cross_south_inner i).through (s := cut)
  have hs : ∀ b, Equiv.swap (0 : Fin 4) (fa b) (fa b) = 0 := by decide
  have hσ : ∀ b, ![1, 0, 2, 3] ∘ Equiv.swap 0 (fa b) ∘ ![0, 1, 3, 2] = permFirstInner b := by
    decide
  refine (h1.pass 0 _ (w.crushed_inner_one (j := 0) rfl (by rw [hi]; rfl)) ?_).congr (hσ _)
  rw [hs]
  split_ifs with hl
  · exact (w.cross_middle_same h hl).2
  · exact (w.cross_middle_ne h hl).2

/-- **`N_{n-1} → I`** goes through `I_{n-1}` up the middle column. -/
theorem through_last_inner {i j : Fin (n + 1)} (hj : j.val + 1 = n) (h : i.val + 1 = j.val) :
    w.diagram.Through cut (w.N j, fa (w.letter j))
      (if w.letter j = w.letter i then w.I i else w.S i, 0) (permLastInner (w.letter j)) := by
  have h1 := (w.cross_north_inner j).through (s := cut)
  have hs : ∀ b, Equiv.swap (1 : Fin 4) (fb b) (fb b) = 1 := by decide
  have hσ : ∀ b, ![1, 0, 2, 3] ∘ Equiv.swap 1 (fb b) ∘ ![0, 1, 3, 2] = permLastInner b := by
    decide
  refine (h1.pass 1 _ (w.crushed_inner_pen (j := Fin.last n) rfl hj) ?_).congr (hσ _)
  rw [hs]
  split_ifs with hl
  · exact (w.cross_middle_same h hl).2.symm
  · exact (w.cross_middle_ne h hl).1.symm

/-- **`S_1 → O`** goes round the crossings `1` and `0` to the first crossing `t` with another
letter than `1`. -/
theorem through_first_outer {i t : Fin (n + 1)} (hi : i.val = 1) (hn : i ≠ Fin.last n)
    (hit : i < t) (ht : w.letter t ≠ w.letter i)
    (hmin : ∀ m, i < m → w.letter m ≠ w.letter i → t ≤ m) :
    w.diagram.Through cut (w.S i, fa (w.letter i)) (w.N t, 0)
      (permFirstOuter (w.letter i)) := by
  have hi0 : i ≠ 0 := by rintro rfl; exact absurd hi (by simp)
  have h01 : (0 : Fin (n + 1)).val + 1 = i.val := by rw [hi]; rfl
  have hle : ∀ m : Fin (n + 1), m ≠ 0 → m ≠ i → i < m := fun m h1 h2 => by
    have h3 : m.val ≠ 0 := fun h => h1 (Fin.ext h)
    have h4 : m.val ≠ 1 := fun h => h2 (Fin.ext (h.trans hi.symm))
    exact Fin.lt_def.2 (by omega)
  -- Round the crossing `1`, by the outer corner and the north corner.
  have p1 := ((w.cross_south_outer i).through (s := cut)).pass 2 3 (w.crushed_outer hi0 hn)
    (r := (w.N i, fb (w.letter i))) (by
      rw [show ∀ b, Equiv.swap (2 : Fin 4) 3 (fb b) = fa b by decide]
      exact (w.cross_north_outer i).symm)
  have hs : ∀ b, Equiv.swap (0 : Fin 4) (fb b) (fb b) = 0 := by decide
  have hN := w.crushed_north_one (i := i) (j := 0) rfl h01
  cases hb : w.letter i with
  | false =>
    rw [hb] at p1 hN ht hmin
    have hnext : w.Next 0 i := ⟨Fin.lt_def.2 (by rw [hi]; exact Nat.one_pos),
      by rw [hb, w.first], fun m hm _ => Fin.le_def.2 (by rw [hi]; exact Fin.lt_def.1 hm)⟩
    have p2 := p1.pass 0 (fb false) hN (r := (w.S 0, 1)) (by
      rw [hs]; exact (w.cross_outer hnext).symm)
    have p3 := p2.pass 1 2 w.crushed_south_zero (r := (w.I 0, 3)) (by
      have := w.cross_south_inner 0
      rw [w.first] at this; exact this)
    have p4 := p3.pass 1 3 w.crushed_inner_zero (r := (w.N t, 0)) (by
      refine w.cross_cap (by simpa using ht) fun m hm => hmin m (hle m ?_ ?_) (by simp [hm])
      · rintro rfl; rw [w.first] at hm; exact absurd hm (by decide)
      · rintro rfl; rw [hb] at hm; exact absurd hm (by decide))
    exact p4.congr (by decide)
  | true =>
    rw [hb] at p1 hN ht hmin
    have p2 := p1.pass 0 (fb true) hN (r := (w.I 0, 1)) (by
      rw [hs]
      refine (w.cross_cap hb fun m hm => ?_).symm
      rcases eq_or_ne m i with rfl | h2
      · exact le_rfl
      · refine (hle m ?_ h2).le
        rintro rfl; rw [w.first] at hm; exact absurd hm (by decide))
    have p3 := p2.pass 1 3 w.crushed_inner_zero (r := (w.S 0, 2)) (by
      have := (w.cross_south_inner 0).symm
      rw [w.first] at this; exact this)
    have ht' : w.letter t = false := by simpa using ht
    have hnext : w.Next 0 t := by
      refine ⟨lt_trans (Fin.lt_def.2 (by rw [hi]; exact Nat.one_pos)) hit,
        by rw [ht', w.first], fun m hm hl => ?_⟩
      rw [w.first] at hl
      refine hmin m (hle m hm.ne' ?_) (by simp [hl])
      rintro rfl; rw [hb] at hl; exact absurd hl (by decide)
    have p4 := p3.pass 1 2 w.crushed_south_zero (r := (w.N t, 0)) (w.cross_outer hnext)
    exact p4.congr (by decide)

/-- **`N_{n-1} → O`** goes round the crossings `n - 1` and `n` to the last crossing `t` with
another letter than `n - 1`. -/
theorem through_last_outer {j t : Fin (n + 1)} (hj : j.val + 1 = n) (h0 : j ≠ 0)
    (hjt : t < j) (ht : w.letter t ≠ w.letter j)
    (hmax : ∀ m, m < j → w.letter m ≠ w.letter j → m ≤ t) :
    w.diagram.Through cut (w.N j, fb (w.letter j)) (w.S t, 1)
      (permLastOuter (w.letter j)) := by
  have hjn : j ≠ Fin.last n := by rintro rfl; rw [Fin.val_last] at hj; omega
  have hle : ∀ m : Fin (n + 1), m ≠ Fin.last n → m ≠ j → m < j := fun m h1 h2 => by
    have h3 : m.val ≠ n := fun h => h1 (Fin.ext h)
    have h4 : m.val ≠ j.val := fun h => h2 (Fin.ext h)
    have := m.isLt
    exact Fin.lt_def.2 (by omega)
  have p1 := w.through_north_south h0 hjn
  have hs : ∀ b, Equiv.swap (1 : Fin 4) (fa b) (fa b) = 1 := by decide
  have hs0 : ∀ b, Equiv.swap (0 : Fin 4) (fa b) 0 = fa b := by decide
  have hs1 : ∀ b, Equiv.swap (0 : Fin 4) (fb b) (fb b) = 0 := by decide
  have hs2 : ∀ b, Equiv.swap (0 : Fin 4) (fb b) 0 = fb b := by decide
  have hs3 : ∀ b, Equiv.swap (0 : Fin 4) (fa b) (fa b) = 0 := by decide
  have hS := w.crushed_south_pen (i := j) (j := Fin.last n) rfl hj
  by_cases hl : w.letter (Fin.last n) = w.letter j
  · have hnext : w.Next j (Fin.last n) := ⟨Fin.lt_def.2 (by rw [Fin.val_last]; omega), hl,
      fun m hm _ => Fin.le_def.2 (by rw [Fin.val_last]; have := Fin.lt_def.1 hm; omega)⟩
    have p2 := p1.pass 1 _ hS (r := (w.N (Fin.last n), 0)) (by rw [hs]; exact w.cross_outer hnext)
    have p3 := p2.pass 0 _ w.crushed_north_last
      (r := (w.I (Fin.last n), fb (w.letter (Fin.last n)))) (by
        rw [hs0]; exact w.cross_north_inner _)
    have p4 := p3.pass 0 _ w.crushed_inner_last (r := (w.S t, 1)) (by
      rw [hs1]
      refine w.cross_cup (by rw [hl]; exact Bool.eq_not.2 ht) fun m hm => ?_
      rw [hl] at hm
      have hm' : w.letter m ≠ w.letter j := Bool.eq_not.1 hm
      exact hmax m (hle m (by rintro rfl; exact hm' hl) (by rintro rfl; exact hm' rfl)) hm')
    rw [hl] at p4
    refine p4.congr ?_
    cases w.letter j <;> decide
  · have hl' : w.letter j = !w.letter (Fin.last n) := Bool.eq_not.2 (Ne.symm hl)
    have p2 := p1.pass 1 _ hS (r := (w.I (Fin.last n), 0)) (by
      rw [hs]
      refine (w.cross_cup hl' fun m hm => ?_).symm
      rcases eq_or_ne m j with rfl | h2
      · exact le_rfl
      · exact (hle m (by rintro rfl; exact absurd hm (by simp)) h2).le)
    have p3 := p2.pass 0 _ w.crushed_inner_last
      (r := (w.N (Fin.last n), fa (w.letter (Fin.last n)))) (by
        rw [hs2]; exact (w.cross_north_inner _).symm)
    have ht' : w.letter (Fin.last n) = w.letter t := by
      revert ht hl; cases w.letter t <;> cases w.letter j <;> cases w.letter (Fin.last n) <;> simp
    have hnext : w.Next t (Fin.last n) := by
      refine ⟨lt_trans hjt (Fin.lt_def.2 (by rw [Fin.val_last]; omega)), ht', fun m hm hlm => ?_⟩
      by_contra hc
      have hm1 : m ≠ Fin.last n := by rintro rfl; exact hc le_rfl
      have hm2 : w.letter m ≠ w.letter j := by rw [hlm]; exact ht
      exact absurd (hmax m (hle m hm1 (by rintro rfl; exact hm2 rfl)) hm2) (not_le.2 hm)
    have p4 := p3.pass 0 _ w.crushed_north_last (r := (w.S t, 1)) (by
      rw [hs3]; exact (w.cross_outer hnext).symm)
    refine p4.congr ?_
    rw [show w.letter (Fin.last n) = !w.letter j by rw [hl', Bool.not_not]]
    cases w.letter j <;> decide

end Word

end QOU.Core.OctahedralGluing
