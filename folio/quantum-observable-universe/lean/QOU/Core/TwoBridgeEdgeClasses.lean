import QOU.Core.TwoBridgeEdgeGlue
import Mathlib.Data.Sym.Sym2

/-!
# QOU.Core.TwoBridgeEdgeClasses — the edges of the collapsed 2-bridge triangulation

An edge of the glued triangulation is a class of edges of tetrahedra under the identifications by
the face pairings (`Word.SameEdge`). For a mixed word we prove that **two edges of tetrahedra are
glued together exactly when they have the same label** (`Word.sameEdge_iff`): labels are kept by
the face pairings (`Word.edgeLab_glued`), and each edge is joined to the one that stands for its
label (`Word.sameEdge_rep`). So the edges are the C-, R-, O- and U-edges of Garoufalidis–Yoon
(arXiv 2411.03801, §3.2), with the identifications stated there.

Finite combinatorics; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

open EdgeName

/-- An edge of a tetrahedron: a corner and a pair of vertices. -/
abbrev TetEdge (n : ℕ) := (Fin (n + 1) × Fin 4) × Sym2 (Fin 4)

/-- **One identification of edges**: across a face pairing of the collapse. -/
def GluedEdge (w : Word n) (e e' : TetEdge n) : Prop :=
  ∃ (f g : Fin 4) (σ : Fin 4 → Fin 4), ¬ w.Removed e.1 ∧ ¬ w.Removed e'.1 ∧
    w.diagram.Through cut (e.1, f) (e'.1, g) σ ∧ f ∉ e.2 ∧ ¬ e.2.IsDiag ∧ e'.2 = e.2.map σ

/-- **Two edges of tetrahedra are the same edge of the triangulation.** -/
def SameEdge (w : Word n) : TetEdge n → TetEdge n → Prop := Relation.EqvGen w.GluedEdge

theorem SameEdge.symm {e e' : TetEdge n} (h : w.SameEdge e e') : w.SameEdge e' e :=
  Relation.EqvGen.symm _ _ h

theorem SameEdge.trans {e e' e'' : TetEdge n} (h : w.SameEdge e e') (h' : w.SameEdge e' e'') :
    w.SameEdge e e'' := Relation.EqvGen.trans _ _ _ h h'

theorem SameEdge.refl (e : TetEdge n) : w.SameEdge e e := Relation.EqvGen.refl e

/-- A row of the table identifies the edges of its face. -/
theorem Row.edge (h : w.Mixed one p) {x y : Fin (n + 1) × Fin 4} {f g : Fin 4}
    {σ : Fin 4 → Fin 4} (r : w.Row one p x f y g σ) (e e' : Sym2 (Fin 4))
    (hk : f ∉ e ∧ ¬ e.IsDiag ∧ e' = e.map σ) : w.SameEdge (x, e) (y, e') :=
  Relation.EqvGen.rel _ _ ⟨f, g, σ, (isTet_iff h x).1 r.1, (isTet_iff h y).1 r.2.1, r.2.2.1, hk⟩

/-! ## The six edges by name -/

/-- The edge of a tetrahedron at a crossing with the letter `b`: `z a` and so on, where `a`, `b`
are the vertices `fa b`, `fb b`. -/
def ax : Sym2 (Fin 4) := s(0, 1)
@[inherit_doc ax] def e0a (b : Bool) : Sym2 (Fin 4) := s(0, fa b)
@[inherit_doc ax] def e0b (b : Bool) : Sym2 (Fin 4) := s(0, fb b)
@[inherit_doc ax] def e1a (b : Bool) : Sym2 (Fin 4) := s(1, fa b)
@[inherit_doc ax] def e1b (b : Bool) : Sym2 (Fin 4) := s(1, fb b)
@[inherit_doc ax] def eab : Sym2 (Fin 4) := s(2, 3)

section Rows

variable (h : w.Mixed one p)
include h

/-- Round a crossing. -/
theorem edges_round {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) :
    (w.SameEdge (w.N i, ax) (w.I i, ax) ∧ w.SameEdge (w.S i, ax) (w.I i, ax)) ∧
    (w.SameEdge (w.N i, e0b (w.letter i)) (w.I i, e0a (w.letter i)) ∧
      w.SameEdge (w.N i, e1b (w.letter i)) (w.I i, e1a (w.letter i))) ∧
    (w.SameEdge (w.S i, e0a (w.letter i)) (w.I i, e0b (w.letter i)) ∧
      w.SameEdge (w.S i, e1a (w.letter i)) (w.I i, e1b (w.letter i))) ∧
    (w.SameEdge (w.N i, e0a (w.letter i)) (w.S i, e0b (w.letter i)) ∧
      w.SameEdge (w.N i, e1a (w.letter i)) (w.S i, e1b (w.letter i))) := by
  have r1 := row_north_inner (w := w) h1 h2
  have r2 := row_south_inner (w := w) h1 h2
  have r3 := row_north_south h h1 h2
  generalize w.letter i = b at *
  refine ⟨⟨r1.edge h _ _ ?_, r2.edge h _ _ ?_⟩, ⟨r1.edge h _ _ ?_, r1.edge h _ _ ?_⟩,
    ⟨r2.edge h _ _ ?_, r2.edge h _ _ ?_⟩, ⟨r3.edge h _ _ ?_, r3.edge h _ _ ?_⟩⟩ <;>
    cases b <;> decide

/-- Down the middle column, from `S_i`, for `j < p` or equal letters. -/
theorem edges_S {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j ≤ p) :
    (w.letter j = w.letter i → w.SameEdge (w.S i, e1a (w.letter i)) (w.N j, e0a (w.letter j)) ∧
      w.SameEdge (w.S i, e1b (w.letter i)) (w.N j, e0b (w.letter j))) ∧
    (w.letter j ≠ w.letter i → j < p →
      w.SameEdge (w.S i, e1a (w.letter i)) (w.I j, e0b (w.letter j)) ∧
      w.SameEdge (w.S i, e1b (w.letter i)) (w.I j, e0a (w.letter j)) ∧
      w.SameEdge (w.S i, eab) (w.I j, eab)) := by
  constructor
  · intro hl
    have r := row_middle_SN h hij h1 h2 hl
    rw [hl]
    generalize w.letter i = b
    refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide
  · intro hl hj
    have r := row_middle_SI h hij h1 hj hl
    rw [Bool.eq_not.2 hl]
    generalize w.letter i = b
    refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide

/-- Down the middle column, from `I_i`. -/
theorem edges_I {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one < i) (h2 : j ≤ p) :
    (w.letter j = w.letter i → j < p →
      w.SameEdge (w.I i, e1a (w.letter i)) (w.I j, e0a (w.letter j)) ∧
      w.SameEdge (w.I i, e1b (w.letter i)) (w.I j, e0b (w.letter j)) ∧
      w.SameEdge (w.I i, eab) (w.I j, eab)) ∧
    (w.letter j ≠ w.letter i →
      w.SameEdge (w.I i, e1a (w.letter i)) (w.N j, e0b (w.letter j)) ∧
      w.SameEdge (w.I i, e1b (w.letter i)) (w.N j, e0a (w.letter j)) ∧
      w.SameEdge (w.I i, eab) (w.N j, eab)) := by
  constructor
  · intro hl hj
    have r := row_middle_II hij h1 hj hl
    rw [hl]
    generalize w.letter i = b
    refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide
  · intro hl
    have r := row_middle_IN hij h1 h2 hl
    rw [Bool.eq_not.2 hl]
    generalize w.letter i = b
    refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide

/-- Down an outer column. -/
theorem edges_outer {i j : Fin (n + 1)} (hij : w.Next i j) (h1 : one ≤ i) (h2 : j ≤ p) :
    w.SameEdge (w.S i, e0a (w.letter i)) (w.N j, e1a (w.letter j)) ∧
      w.SameEdge (w.S i, e0b (w.letter i)) (w.N j, e1b (w.letter j)) ∧
      w.SameEdge (w.S i, eab) (w.N j, eab) := by
  have r := row_outer h hij h1 h2
  rw [hij.2.1]
  generalize w.letter i = b
  refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide

/-- `S_1 → I`. -/
theorem edges_first_inner {j : Fin (n + 1)} (hj : one.val + 1 = j.val) :
    (w.letter j = w.letter one → w.SameEdge (w.S one, ax) (w.I j, e0a (w.letter j)) ∧
      w.SameEdge (w.S one, e0a (w.letter one)) (w.I j, eab) ∧
      w.SameEdge (w.S one, e1a (w.letter one)) (w.I j, e0b (w.letter j))) ∧
    (w.letter j ≠ w.letter one → w.SameEdge (w.S one, ax) (w.N j, e0b (w.letter j)) ∧
      w.SameEdge (w.S one, e0a (w.letter one)) (w.N j, eab) ∧
      w.SameEdge (w.S one, e1a (w.letter one)) (w.N j, e0a (w.letter j))) := by
  constructor
  · intro hl
    have r := (row_first_inner h hj).1 hl
    rw [hl]
    generalize w.letter one = b at *
    refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide
  · intro hl
    have r := (row_first_inner h hj).2 hl
    rw [Bool.eq_not.2 hl]
    generalize w.letter one = b at *
    refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide

/-- `N_{n-1} → I`. -/
theorem edges_last_inner {i : Fin (n + 1)} (hi : i.val + 1 = p.val) :
    (w.letter p = w.letter i → w.SameEdge (w.N p, ax) (w.I i, e1b (w.letter i)) ∧
      w.SameEdge (w.N p, e0b (w.letter p)) (w.I i, e1a (w.letter i)) ∧
      w.SameEdge (w.N p, e1b (w.letter p)) (w.I i, eab)) ∧
    (w.letter p ≠ w.letter i → w.SameEdge (w.N p, ax) (w.S i, e1a (w.letter i)) ∧
      w.SameEdge (w.N p, e0b (w.letter p)) (w.S i, e1b (w.letter i)) ∧
      w.SameEdge (w.N p, e1b (w.letter p)) (w.S i, eab)) := by
  constructor
  · intro hl
    have r := (row_last_inner h hi).1 hl
    rw [← hl]
    generalize w.letter p = b at *
    refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide
  · intro hl
    have r := (row_last_inner h hi).2 hl
    rw [Bool.eq_not.2 (Ne.symm hl)]
    generalize w.letter p = b at *
    refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide

/-- `S_1 → O`. -/
theorem edges_first_outer {t : Fin (n + 1)} (h1 : one < t) (ht : w.letter t ≠ w.letter one)
    (hmin : ∀ m, one < m → w.letter m ≠ w.letter one → t ≤ m) :
    w.SameEdge (w.S one, ax) (w.N t, e1b (w.letter t)) ∧
      w.SameEdge (w.S one, e0b (w.letter one)) (w.N t, eab) ∧
      w.SameEdge (w.S one, e1b (w.letter one)) (w.N t, e1a (w.letter t)) := by
  have r := row_first_outer h h1 ht hmin
  rw [Bool.eq_not.2 ht]
  generalize w.letter one = b at *
  refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide

/-- `N_{n-1} → O`. -/
theorem edges_last_outer (ht : w.letter (w.turn p) = !w.letter p) :
    w.SameEdge (w.N p, ax) (w.S (w.turn p), e0a (w.letter (w.turn p))) ∧
      w.SameEdge (w.N p, e0a (w.letter p)) (w.S (w.turn p), e0b (w.letter (w.turn p))) ∧
      w.SameEdge (w.N p, e1a (w.letter p)) (w.S (w.turn p), eab) := by
  have r := row_last_outer h
  rw [ht]
  generalize w.letter p = b at *
  refine ⟨r.edge h _ _ ?_, r.edge h _ _ ?_, r.edge h _ _ ?_⟩ <;> cases b <;> decide

end Rows

/-! ## Edges with the same label are glued -/

section Connect

variable (h : w.Mixed one p)
include h

theorem Mixed.zero_lt_one : 0 < one := Fin.lt_def.2 (by rw [h.one_val]; exact Nat.one_pos)

/-- The last crossing with the other letter than `p` has that letter, and is before `p`. -/
theorem Mixed.turn_spec : w.turn p < p ∧ w.letter (w.turn p) = !w.letter p ∧ one ≤ w.turn p := by
  have ht := h.turn_pos
  obtain ⟨h1, -⟩ | ⟨-, h2, h3, -⟩ := w.before_cases (!w.letter p) p
  · exact absurd h1 ht.ne'
  · refine ⟨h2, h3, Fin.le_def.2 ?_⟩
    have := Fin.lt_def.1 ht; rw [Fin.val_zero] at this; rw [h.one_val]; exact this

/-- If the letters at `p - 1` and `p` agree, then `p - 1` is not the crossing `1`. -/
theorem Mixed.lt_of_same {i : Fin (n + 1)} (hi : i.val + 1 = p.val)
    (hl : w.letter p = w.letter i) : one < i := by
  have h3 := Fin.lt_def.1 h.one_lt
  refine lt_of_le_of_ne (Fin.le_def.2 (by omega)) ?_
  rintro rfl
  obtain ⟨m, a, b, c⟩ := h.exists_ne
  have hm : m = p := Fin.ext (by have := Fin.lt_def.1 a; have := Fin.le_def.1 b; omega)
  exact c (hm ▸ hl)

omit h in
theorem lt_of_succ {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) : i < j :=
  Fin.lt_def.2 (by omega)

/-- The edges of the under-arc at the crossing `j`, seen from above. -/
theorem under_link {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j ≤ p) :
    w.SameEdge (w.N j, e0a (w.letter j)) (w.S i, e1a (w.letter i)) ∧
      (j < p → w.SameEdge (w.I j, e0b (w.letter j)) (w.S i, e1a (w.letter i))) := by
  have hip : i < p := (lt_of_succ hij).trans_le h2
  constructor
  · by_cases hl : w.letter j = w.letter i
    · exact ((edges_S h hij h1 h2).1 hl).1.symm
    · rcases h1.eq_or_lt with rfl | h1
      · exact ((edges_first_inner h hij).2 hl).2.2.symm
      · exact ((edges_I h hij h1 h2).2 hl).2.1.symm.trans (edges_round h h1 hip).2.2.1.2.symm
  · intro hj
    by_cases hl : w.letter j = w.letter i
    · rcases h1.eq_or_lt with rfl | h1
      · exact ((edges_first_inner h hij).1 hl).2.2.symm
      · exact ((edges_I h hij h1 h2).1 hl hj).2.1.symm.trans (edges_round h h1 hip).2.2.1.2.symm
    · exact ((edges_S h hij h1 h2).2 hl hj).1.symm

/-- The edges of the over-arc at the crossing `i`, seen from below. -/
theorem over_link {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j ≤ p) :
    w.SameEdge (w.N j, e0b (w.letter j)) (w.S i, e1b (w.letter i)) ∧
      (j < p → w.SameEdge (w.I j, e0a (w.letter j)) (w.S i, e1b (w.letter i))) ∧
      (one < i → w.SameEdge (w.I i, e1a (w.letter i)) (w.S i, e1b (w.letter i))) ∧
      (i = one → w.SameEdge (w.S i, ax) (w.S i, e1b (w.letter i))) := by
  have hN : w.SameEdge (w.N j, e0b (w.letter j)) (w.S i, e1b (w.letter i)) := by
    by_cases hl : w.letter j = w.letter i
    · exact ((edges_S h hij h1 h2).1 hl).2.symm
    · rcases h2.eq_or_lt with rfl | hj
      · exact ((edges_last_inner h hij).2 hl).2.1
      · exact (edges_round h (h1.trans_lt (lt_of_succ hij)) hj).2.1.1.trans
          ((edges_S h hij h1 h2).2 hl hj).2.1.symm
  have hI : j < p → w.SameEdge (w.I j, e0a (w.letter j)) (w.S i, e1b (w.letter i)) := fun hj =>
    (edges_round h (h1.trans_lt (lt_of_succ hij)) hj).2.1.1.symm.trans hN
  refine ⟨hN, hI, fun h1 => ?_, ?_⟩
  · by_cases hl : w.letter j = w.letter i
    · rcases h2.eq_or_lt with rfl | hj
      · exact ((edges_last_inner h hij).1 hl).2.1.symm.trans hN
      · exact ((edges_I h hij h1 h2).1 hl hj).1.trans (hI hj)
    · exact ((edges_I h hij h1 h2).2 hl).1.trans hN
  · rintro rfl
    by_cases hl : w.letter j = w.letter i
    · rcases h2.eq_or_lt with rfl | hj
      · exact absurd (h.lt_of_same hij hl) (lt_irrefl _)
      · exact ((edges_first_inner h hij).1 hl).1.trans (hI hj)
    · exact ((edges_first_inner h hij).2 hl).1.trans hN

/-- **The regions, along the inner corners.** -/
theorem region_link : ∀ (m : ℕ) (j : Fin (n + 1)), j.val ≤ m → one < j → j < p →
    (w.before (!w.letter j) j = 0 → w.SameEdge (w.I j, eab) (w.S one, e0a (w.letter one))) ∧
      (0 < w.before (!w.letter j) j →
        w.SameEdge (w.I j, eab) (w.S (w.before (!w.letter j) j), eab)) := by
  intro m
  induction m with
  | zero =>
    intro j hj h1 _
    have := Fin.lt_def.1 h1; omega
  | succ m ih =>
    intro j hj h1 h2
    have hv := Fin.lt_def.1 h1
    obtain ⟨i, hij⟩ : ∃ i : Fin (n + 1), i.val + 1 = j.val :=
      ⟨pr j, by change j.val - 1 + 1 = _; omega⟩
    have hoi : one ≤ i := Fin.le_def.2 (by omega)
    have hi0 : 0 < i := h.zero_lt_one.trans_le hoi
    by_cases hl : w.letter j = w.letter i
    · have hb : w.before (!w.letter j) j = w.before (!w.letter i) i := by
        rw [hl]; exact w.before_succ_ne hij (by cases w.letter i <;> decide)
      rw [hb]
      rcases hoi.eq_or_lt with rfl | hoi
      · have h0 : w.before (!w.letter one) one = 0 := w.before_eq_zero fun m a b => by
          have := Fin.lt_def.1 a; have := Fin.lt_def.1 b
          have := h.one_val; rw [Fin.val_zero] at *; omega
        rw [h0]
        exact ⟨fun _ => ((edges_first_inner h hij).1 hl).2.1.symm, fun h => absurd h (lt_irrefl _)⟩
      · have he := ((edges_I h hij hoi h2.le).1 hl h2).2.2.symm
        have hi := ih i (by omega) hoi ((lt_of_succ hij).trans h2)
        exact ⟨fun a => he.trans (hi.1 a), fun a => he.trans (hi.2 a)⟩
    · have hb : w.before (!w.letter j) j = i :=
        w.before_succ_self hij hi0 (Bool.eq_not.2 (Ne.symm hl))
      rw [hb]
      exact ⟨fun a => absurd a hi0.ne', fun _ => ((edges_S h hij hoi h2.le).2 hl h2).2.2.symm⟩

/-- `N_j` with no crossing of its letter between `0` and `j` is the end of `S_1 → O`. -/
theorem edges_first_outer' {j : Fin (n + 1)} (h1 : one < j) (hb : w.before (w.letter j) j = 0) :
    w.letter j ≠ w.letter one ∧ (∀ m, one < m → w.letter m ≠ w.letter one → j ≤ m) := by
  rcases w.before_cases (w.letter j) j with ⟨-, h2⟩ | ⟨h2, -⟩
  · refine ⟨(h2 one h.zero_lt_one h1).symm, fun m a b => ?_⟩
    by_contra hc
    refine h2 m (h.zero_lt_one.trans a) (not_le.1 hc) ?_
    have := h2 one h.zero_lt_one h1
    revert b this; cases w.letter m <;> cases w.letter j <;> cases w.letter one <;> simp
  · exact absurd hb h2.ne'

/-- **The two edges of the under-arc at a crossing** are the same edge. -/
theorem under_self {i : Fin (n + 1)} (h1 : one ≤ i) (h2 : i < p) :
    w.SameEdge (w.S i, e0b (w.letter i)) (w.S i, e0a (w.letter i)) := by
  rcases h1.eq_or_lt with rfl | h1
  · -- through the first crossing after `1` with another letter
    have hne : (Finset.univ.filter fun m => one < m ∧ w.letter m ≠ w.letter one).Nonempty := by
      obtain ⟨m, a, -, c⟩ := h.exists_ne
      exact ⟨m, Finset.mem_filter.2 ⟨Finset.mem_univ _, a, c⟩⟩
    obtain ⟨-, a, c⟩ := Finset.mem_filter.1 (Finset.min'_mem _ hne)
    have hmin : ∀ m, one < m → w.letter m ≠ w.letter one →
        (Finset.univ.filter fun m => one < m ∧ w.letter m ≠ w.letter one).min' hne ≤ m :=
      fun m d e => Finset.min'_le _ _ (Finset.mem_filter.2 ⟨Finset.mem_univ _, d, e⟩)
    generalize (Finset.univ.filter fun m => one < m ∧ w.letter m ≠ w.letter one).min' hne = t at *
    have htp : t ≤ p := by
      obtain ⟨m, a', b', c'⟩ := h.exists_ne; exact (hmin m a' c').trans b'
    refine (edges_first_outer h a c hmin).2.1.trans ?_
    have hv := Fin.lt_def.1 a
    obtain ⟨i, hij⟩ : ∃ i : Fin (n + 1), i.val + 1 = t.val :=
      ⟨pr t, by change t.val - 1 + 1 = _; omega⟩
    have hoi : one ≤ i := Fin.le_def.2 (by omega)
    have hsame : ∀ m, 0 < m → m < t → w.letter m = w.letter one := fun m d e => by
      rcases eq_or_ne m one with rfl | f
      · rfl
      · by_contra g
        refine absurd (hmin m (Fin.lt_def.2 ?_) g) (not_le.2 e)
        have := Fin.lt_def.1 d
        have h3 : m.val ≠ one.val := fun h => f (Fin.ext h)
        rw [Fin.val_zero] at this; rw [h.one_val] at *; omega
    have hli : w.letter i = w.letter one :=
      hsame i (h.zero_lt_one.trans_le hoi) (lt_of_succ hij)
    have hl : w.letter t ≠ w.letter i := by rw [hli]; exact c
    rcases hoi.eq_or_lt with rfl | hoi
    · exact ((edges_first_inner h hij).2 c).2.1.symm
    · refine ((edges_I h hij hoi htp).2 hl).2.2.symm.trans
        ((region_link h _ i le_rfl hoi ((lt_of_succ hij).trans_le htp)).1 ?_)
      refine w.before_eq_zero fun m d e => ?_
      rw [hsame m d (e.trans (lt_of_succ hij)), hli]
      cases w.letter one <;> decide
  · have hv := Fin.lt_def.1 h1
    obtain ⟨g, hg⟩ : ∃ g : Fin (n + 1), g.val + 1 = i.val :=
      ⟨pr i, by change i.val - 1 + 1 = _; omega⟩
    have hu := under_link h hg (Fin.le_def.2 (by omega)) h2.le
    have hr := edges_round h h1 h2
    exact hr.2.2.2.1.symm.trans (hu.1.trans ((hu.2 h2).symm.trans hr.2.2.1.1.symm))

omit h in
/-- The edge that stands for a label. -/
def rep (w : Word n) (one : Fin (n + 1)) : EdgeName n → TetEdge n
  | C i => (w.S i, ax)
  | R i => (w.S i, eab)
  | U i => if i = 0 then (w.S one, e1b (w.letter one)) else (w.S i, e0a (w.letter i))

theorem rep_under {i : Fin (n + 1)} (h1 : one ≤ i) (h2 : i < p) :
    rep w one (w.underArc p i) = (w.S i, e0a (w.letter i)) := by
  rw [w.underArc_of_ne h2.ne]; exact if_neg (h.zero_lt_one.trans_le h1).ne'

/-- The under-arc at `j`, from `N_j`. -/
theorem under_N {j : Fin (n + 1)} (h1 : one < j) (h2 : j ≤ p) :
    w.SameEdge (w.N j, e0a (w.letter j)) (rep w one (w.underArc p j)) := by
  rcases h2.eq_or_lt with rfl | h2
  · obtain ⟨a, b, c⟩ := h.turn_spec
    rw [underArc, if_pos rfl, rep, if_neg h.turn_pos.ne']
    exact (edges_last_outer h b).2.1.trans (under_self h c a)
  · rw [rep_under h h1.le h2]
    exact (edges_round h h1 h2).2.2.2.1.trans (under_self h h1.le h2)

/-- The over-arc at `j`, from `N_j`. -/
theorem over_N {j : Fin (n + 1)} (h1 : one < j) (h2 : j ≤ p) :
    w.SameEdge (w.N j, e1a (w.letter j)) (rep w one (w.overArc j)) ∧
      w.SameEdge (w.N j, e1b (w.letter j)) (rep w one (w.overArc j)) := by
  rcases w.before_cases (w.letter j) j with ⟨h3, -⟩ | ⟨h3, h4, h5, h6⟩
  · rw [overArc, h3, rep, if_pos rfl]
    obtain ⟨a, b⟩ := edges_first_outer' h h1 h3
    have he := edges_first_outer h h1 a b
    have hv := Fin.lt_def.1 h.one_lt
    obtain ⟨k, hk⟩ : ∃ k : Fin (n + 1), one.val + 1 = k.val :=
      ⟨⟨one.val + 1, by have := p.isLt; omega⟩, rfl⟩
    have ho := over_link h hk le_rfl (Fin.le_def.2 (by omega))
    exact ⟨he.2.2.symm, he.1.symm.trans (ho.2.2.2 rfl)⟩
  · have hnext : w.Next (w.before (w.letter j) j) j := ⟨h4, h5.symm, fun m a b => by
      by_contra hc; exact h6 m a (not_le.1 hc) (b.trans h5)⟩
    have hoi : one ≤ w.before (w.letter j) j := Fin.le_def.2 (by
      have := Fin.lt_def.1 h3; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
    have he := edges_outer h hnext hoi h2
    rw [overArc, rep, if_neg h3.ne']
    exact ⟨he.1.symm, he.2.1.symm.trans (under_self h hoi (h4.trans_le h2))⟩

/-- The over-arc at `i`, from `S_i`. -/
theorem over_S {i : Fin (n + 1)} (h1 : one ≤ i) (h2 : i < p) :
    w.SameEdge (w.S i, e1b (w.letter i)) (rep w one (w.overArc i)) := by
  rcases h1.eq_or_lt with rfl | h1
  · have h0 : w.before (w.letter one) one = 0 := w.before_eq_zero fun m a b => by
      have := Fin.lt_def.1 a; have := Fin.lt_def.1 b
      have := h.one_val; rw [Fin.val_zero] at *; omega
    rw [overArc, h0, rep, if_pos rfl]
    exact SameEdge.refl _
  · exact (edges_round h h1 h2).2.2.2.2.symm.trans (over_N h h1 h2.le).1

/-- The region below `i`, from `S_i`. -/
theorem region_S {i : Fin (n + 1)} (h1 : one ≤ i) :
    w.SameEdge (w.S i, eab) (rep w one (w.region p one i)) := by
  rw [region, if_neg (h.zero_lt_one.trans_le h1).ne']
  split_ifs with hi
  · rw [hi]
    exact (edges_last_outer h h.turn_spec.2.1).2.2.symm.trans (over_N h h.one_lt le_rfl).1
  · exact SameEdge.refl _

theorem region_zero : w.SameEdge (w.S one, e0a (w.letter one))
    (rep w one (w.region p one 0)) := by
  rw [region, if_pos rfl, rep_under h le_rfl h.one_lt]
  exact SameEdge.refl _

end Connect

/-! ## The edges of the triangulation -/

theorem sixEdges_symm {L : Type*} (b : Bool) (l01 l0a l0b l1a l1b lab : L) (u v : Fin 4) :
    sixEdges b l01 l0a l0b l1a l1b lab u v = sixEdges b l01 l0a l0b l1a l1b lab v u := by
  cases b <;> fin_cases u <;> fin_cases v <;> rfl

theorem edgeLab_symm (w : Word n) (one p : Fin (n + 1)) (x : Fin (n + 1) × Fin 4) (u v : Fin 4) :
    w.edgeLab one p x u v = w.edgeLab one p x v u := by
  unfold edgeLab labN labS labI
  split_ifs <;> exact sixEdges_symm _ _ _ _ _ _ _ _ _

/-- The label of an edge of a tetrahedron. -/
def name (w : Word n) (one p : Fin (n + 1)) (e : TetEdge n) : EdgeName n :=
  Sym2.lift ⟨w.edgeLab one p e.1, w.edgeLab_symm one p e.1⟩ e.2

theorem six_cases : ∀ (b : Bool) (e : Sym2 (Fin 4)), ¬ e.IsDiag →
    e = ax ∨ e = e0a b ∨ e = e0b b ∨ e = e1a b ∨ e = e1b b ∨ e = eab := by
  intro b e
  induction e using Sym2.ind with
  | _ u v => revert b u v; decide

/-- **Every edge is joined to the one that stands for its label.** -/
theorem sameEdge_rep (h : w.Mixed one p) {e : TetEdge n} (hx : ¬ w.Removed e.1)
    (he : ¬ e.2.IsDiag) : w.SameEdge e (rep w one (w.name one p e)) := by
  obtain ⟨x, e⟩ := e
  have h1 := h.one_val
  have hp := h.p_val
  have hpred : ∀ i : Fin (n + 1), one < i → ∃ j, j.val + 1 = i.val ∧ one ≤ j := fun i hi => by
    have := Fin.lt_def.1 hi
    exact ⟨pr i, by change i.val - 1 + 1 = _; omega, Fin.le_def.2 (by
      change _ ≤ i.val - 1; omega)⟩
  have hsucc : ∀ i : Fin (n + 1), i < p → ∃ j, i.val + 1 = j.val ∧ j ≤ p := fun i hi => by
    have := Fin.lt_def.1 hi
    exact ⟨⟨i.val + 1, by omega⟩, rfl, Fin.le_def.2 this⟩
  have six : ∀ {L : Type} (b : Bool) (l01 l0a l0b l1a l1b lab : L),
      sixEdges b l01 l0a l0b l1a l1b lab 0 1 = l01 ∧
      sixEdges b l01 l0a l0b l1a l1b lab 0 (fa b) = l0a ∧
      sixEdges b l01 l0a l0b l1a l1b lab 0 (fb b) = l0b ∧
      sixEdges b l01 l0a l0b l1a l1b lab 1 (fa b) = l1a ∧
      sixEdges b l01 l0a l0b l1a l1b lab 1 (fb b) = l1b ∧
      sixEdges b l01 l0a l0b l1a l1b lab 2 3 = lab := by
    intro L b; cases b <;> intros <;> exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
  rcases (isTet_iff h x).2 hx with ⟨i, hi1, hi2, rfl⟩ | ⟨i, hi1, hi2, rfl⟩ | ⟨i, hi1, hi2, rfl⟩
  · -- `N_i`
    obtain ⟨g, hg, hg1⟩ := hpred i hi1
    have hgp : g < p := (lt_of_succ hg).trans_le hi2
    have hname : ∀ u v, w.name one p (w.N i, s(u, v)) = w.labN p one g i u v := fun u v => by
      change w.edgeLab one p (w.N i) u v = _
      rw [edgeLab_N, pr_of hg]
    obtain ⟨s1, s2, s3, s4, s5, s6⟩ := six (w.letter i) (w.axis p one i) (w.underArc p i)
      (w.overArc g) (w.overArc i) (w.overArc i) (w.region p one (w.before (w.letter i) i))
    rcases six_cases (w.letter i) e he with rfl | rfl | rfl | rfl | rfl | rfl
    · rw [show ax = s(0, 1) from rfl, hname, labN, s1, axis, if_neg hi1.ne']
      rcases hi2.eq_or_lt with rfl | hi2
      · obtain ⟨a, b, c⟩ := h.turn_spec
        rw [if_pos rfl, underArc, if_pos rfl, rep, if_neg h.turn_pos.ne']
        exact (edges_last_outer h b).1
      · rw [if_neg hi2.ne]
        exact (edges_round h hi1 hi2).1.1.trans (edges_round h hi1 hi2).1.2.symm
    · rw [show e0a (w.letter i) = s(0, fa (w.letter i)) from rfl, hname, labN, s2]
      exact under_N h hi1 hi2
    · rw [show e0b (w.letter i) = s(0, fb (w.letter i)) from rfl, hname, labN, s3]
      exact (over_link h hg hg1 hi2).1.trans (over_S h hg1 hgp)
    · rw [show e1a (w.letter i) = s(1, fa (w.letter i)) from rfl, hname, labN, s4]
      exact (over_N h hi1 hi2).1
    · rw [show e1b (w.letter i) = s(1, fb (w.letter i)) from rfl, hname, labN, s5]
      exact (over_N h hi1 hi2).2
    · rw [show eab = s(2, 3) from rfl, hname, labN, s6]
      rcases w.before_cases (w.letter i) i with ⟨h3, -⟩ | ⟨h3, h4, h5, h6⟩
      · obtain ⟨a, b⟩ := edges_first_outer' h hi1 h3
        rw [h3]
        exact (edges_first_outer h hi1 a b).2.1.symm.trans
          ((under_self h le_rfl h.one_lt).trans (region_zero h))
      · have hnext : w.Next (w.before (w.letter i) i) i := ⟨h4, h5.symm, fun m a b => by
          by_contra hc; exact h6 m a (not_le.1 hc) (b.trans h5)⟩
        have hoi : one ≤ w.before (w.letter i) i := Fin.le_def.2 (by
          have := Fin.lt_def.1 h3; rw [Fin.val_zero] at this; rw [h1]; exact this)
        exact (edges_outer h hnext hoi hi2).2.2.symm.trans (region_S h hoi)
  · -- `S_i`
    obtain ⟨j, hj, hj1⟩ := hsucc i hi2
    have hname : ∀ u v, w.name one p (w.S i, s(u, v)) = w.labS p one i j u v := fun u v => by
      change w.edgeLab one p (w.S i) u v = _
      rw [edgeLab_S, su_of hj]
    obtain ⟨s1, s2, s3, s4, s5, s6⟩ := six (w.letter i) (w.axis p one i) (w.underArc p i)
      (w.underArc p i) (w.underArc p j) (w.overArc i) (w.region p one i)
    rcases six_cases (w.letter i) e he with rfl | rfl | rfl | rfl | rfl | rfl
    · rw [show ax = s(0, 1) from rfl, hname, labS, s1, axis]
      split_ifs with hc hc'
      · exact ((over_link h hj hi1 hj1).2.2.2 hc).trans (over_S h hi1 hi2)
      · exact absurd hc' hi2.ne
      · exact SameEdge.refl _
    · rw [show e0a (w.letter i) = s(0, fa (w.letter i)) from rfl, hname, labS, s2,
        rep_under h hi1 hi2]
      exact SameEdge.refl _
    · rw [show e0b (w.letter i) = s(0, fb (w.letter i)) from rfl, hname, labS, s3,
        rep_under h hi1 hi2]
      exact under_self h hi1 hi2
    · rw [show e1a (w.letter i) = s(1, fa (w.letter i)) from rfl, hname, labS, s4]
      exact (under_link h hj hi1 hj1).1.symm.trans
        (under_N h (hi1.trans_lt (lt_of_succ hj)) hj1)
    · rw [show e1b (w.letter i) = s(1, fb (w.letter i)) from rfl, hname, labS, s5]
      exact over_S h hi1 hi2
    · rw [show eab = s(2, 3) from rfl, hname, labS, s6]
      exact region_S h hi1
  · -- `I_i`
    obtain ⟨g, hg, hg1⟩ := hpred i hi1
    obtain ⟨j, hj, hj1⟩ := hsucc i hi2
    have hgp : g < p := (lt_of_succ hg).trans hi2
    have hname : ∀ u v, w.name one p (w.I i, s(u, v)) = w.labI p one g i j u v := fun u v => by
      change w.edgeLab one p (w.I i) u v = _
      rw [edgeLab_I, pr_of hg, su_of hj]
    have hr := edges_round h hi1 hi2
    obtain ⟨s1, s2, s3, s4, s5, s6⟩ := six (w.letter i) (w.axis p one i) (w.overArc g)
      (w.underArc p i) (w.overArc i) (w.underArc p j)
      (w.region p one (w.before (!w.letter i) i))
    rcases six_cases (w.letter i) e he with rfl | rfl | rfl | rfl | rfl | rfl
    · rw [show ax = s(0, 1) from rfl, hname, labI, s1, axis, if_neg hi1.ne', if_neg hi2.ne]
      exact hr.1.2.symm
    · rw [show e0a (w.letter i) = s(0, fa (w.letter i)) from rfl, hname, labI, s2]
      exact ((over_link h hg hg1 hi2.le).2.1 hi2).trans (over_S h hg1 hgp)
    · rw [show e0b (w.letter i) = s(0, fb (w.letter i)) from rfl, hname, labI, s3,
        rep_under h hi1.le hi2]
      exact hr.2.2.1.1.symm
    · rw [show e1a (w.letter i) = s(1, fa (w.letter i)) from rfl, hname, labI, s4]
      exact hr.2.1.2.symm.trans (over_N h hi1 hi2.le).2
    · rw [show e1b (w.letter i) = s(1, fb (w.letter i)) from rfl, hname, labI, s5]
      exact hr.2.2.1.2.symm.trans ((under_link h hj hi1.le hj1).1.symm.trans
        (under_N h (hi1.trans (lt_of_succ hj)) hj1))
    · rw [show eab = s(2, 3) from rfl, hname, labI, s6]
      have hl := region_link h _ i le_rfl hi1 hi2
      rcases w.before_cases (!w.letter i) i with ⟨h3, -⟩ | ⟨h3, -⟩
      · rw [h3]; exact (hl.1 h3).trans (region_zero h)
      · exact (hl.2 h3).trans (region_S h (Fin.le_def.2 (by
          have := Fin.lt_def.1 h3; rw [Fin.val_zero] at this; rw [h1]; exact this)))

/-- Glued edges have the same label. -/
theorem SameEdge.name_eq [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) {e e' : TetEdge n} (hs : w.SameEdge e e') :
    w.name one p e = w.name one p e' := by
  induction hs with
  | rel e e' hr =>
    obtain ⟨f, g, σ, hx, hy, ht, hf, hd, he⟩ := hr
    obtain ⟨x, e⟩ := e
    obtain ⟨y, e'⟩ := e'
    simp only at he hx hy ht hf hd
    subst he
    induction e using Sym2.ind with
    | _ u v =>
      rw [Sym2.mem_iff, not_or] at hf
      exact edgeLab_glued h hx hy ht u v (fun a => hd a) (Ne.symm hf.1) (Ne.symm hf.2)
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-- **The edges of the collapsed 2-bridge triangulation.** Two edges of its tetrahedra are glued
together exactly when they have the same label. -/
theorem sameEdge_iff [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) {e e' : TetEdge n} (hx : ¬ w.Removed e.1) (he : ¬ e.2.IsDiag)
    (hx' : ¬ w.Removed e'.1) (he' : ¬ e'.2.IsDiag) :
    w.SameEdge e e' ↔ w.name one p e = w.name one p e' :=
  ⟨SameEdge.name_eq h, fun hn => (sameEdge_rep h hx he).trans
    (hn ▸ (sameEdge_rep h hx' he').symm)⟩

end Word

end QOU.Core.OctahedralGluing
