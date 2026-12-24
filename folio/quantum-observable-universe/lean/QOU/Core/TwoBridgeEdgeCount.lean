import QOU.Core.TwoBridgeEdgeClasses
import Mathlib.Order.Interval.Finset.Fin

/-!
# QOU.Core.TwoBridgeEdgeCount — as many edges as tetrahedra

The collapsed triangulation of a mixed 2-bridge word with the crossings `0, …, n` has `3n - 7`
edges (`Word.card_edges`), the number of its tetrahedra (`Word.card_kept`). The count goes through
the labels: a label names an edge exactly when it is `C i` for `1 < i < n - 1`, `R i` for
`1 ≤ i < n - 1` other than the last turn, or `U i` for `i < n - 1` (`Word.exists_name_iff`).

Finite combinatorics; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

open EdgeName

/-- The labels that name an edge. -/
def Used (w : Word n) (one p : Fin (n + 1)) : EdgeName n → Prop
  | C i => one < i ∧ i < p
  | R i => (one ≤ i ∧ i < p) ∧ i ≠ w.turn p
  | U i => i < p

/-- An edge of a tetrahedron of the collapse. -/
def IsEdge (w : Word n) (e : TetEdge n) : Prop := ¬ w.Removed e.1 ∧ ¬ e.2.IsDiag

theorem sixEdges_mem {L : Type*} {P : L → Prop} (b : Bool) {l01 l0a l0b l1a l1b lab : L}
    (h1 : P l01) (h2 : P l0a) (h3 : P l0b) (h4 : P l1a) (h5 : P l1b) (h6 : P lab) (u v : Fin 4) :
    P (sixEdges b l01 l0a l0b l1a l1b lab u v) := by
  unfold sixEdges; dsimp only; split_ifs <;> assumption

section

variable (h : w.Mixed one p)
include h

theorem Mixed.zero_lt : 0 < p := h.zero_lt_one.trans h.one_lt

omit h in
theorem before_lt (b : Bool) {i : Fin (n + 1)} (hi : 0 < i) : w.before b i < i := by
  rcases w.before_cases b i with ⟨h1, -⟩ | ⟨-, h2, -⟩
  · rw [h1]; exact hi
  · exact h2

omit h in
theorem used_over {i : Fin (n + 1)} (h0 : 0 < i) (hi : i ≤ p) : w.Used one p (w.overArc i) :=
  (before_lt _ h0).trans_le hi

theorem used_under {i : Fin (n + 1)} (hi : i ≤ p) : w.Used one p (w.underArc p i) := by
  change (if i = p then w.turn p else i) < p
  split_ifs with hc
  · exact h.turn_spec.1
  · exact lt_of_le_of_ne hi hc

theorem used_axis {i : Fin (n + 1)} (h1 : one ≤ i) (hi : i ≤ p) :
    w.Used one p (w.axis p one i) := by
  unfold axis
  split_ifs with hc hc'
  · exact used_over (h.zero_lt_one.trans_le h1) hi
  · exact used_under h hi
  · exact ⟨lt_of_le_of_ne h1 (Ne.symm hc), lt_of_le_of_ne hi hc'⟩

theorem used_region {i : Fin (n + 1)} (hi : i < p) : w.Used one p (w.region p one i) := by
  unfold region
  split_ifs with hc hc'
  · exact used_under h h.one_lt.le
  · exact used_over h.zero_lt le_rfl
  · refine ⟨⟨Fin.le_def.2 ?_, hi⟩, hc'⟩
    have := Fin.lt_def.1 (Fin.pos_iff_ne_zero.2 hc)
    rw [Fin.val_zero] at this; rw [h.one_val]; exact this

/-- The label of an edge is used. -/
theorem used_name {e : TetEdge n} (he : w.IsEdge e) : w.Used one p (w.name one p e) := by
  obtain ⟨x, e⟩ := e
  obtain ⟨hx, -⟩ := he
  have h1 := h.one_val
  have hpv := h.p_val
  have hpr : ∀ i : Fin (n + 1), one < i → i ≤ p → 0 < pr i ∧ pr i ≤ p := fun i a b => by
    have := Fin.lt_def.1 a; have := Fin.le_def.1 b
    refine ⟨Fin.lt_def.2 ?_, Fin.le_def.2 ?_⟩ <;> simp only [pr, Fin.val_zero] <;> omega
  have hsu : ∀ i : Fin (n + 1), i < p → su i ≤ p := fun i a => by
    have := Fin.lt_def.1 a
    exact Fin.le_def.2 (by simp only [su]; omega)
  have h0 := h.zero_lt_one
  induction e using Sym2.ind with
  | _ u v =>
    change w.Used one p (w.edgeLab one p x u v)
    rcases (isTet_iff h x).2 hx with ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩
    · rw [edgeLab_N]
      exact sixEdges_mem _ (used_axis h a.le b) (used_under h b)
        (used_over (hpr i a b).1 (hpr i a b).2) (used_over (h0.trans a) b)
        (used_over (h0.trans a) b) (used_region h ((before_lt _ (h0.trans a)).trans_le b)) u v
    · rw [edgeLab_S]
      exact sixEdges_mem _ (used_axis h a b.le) (used_under h b.le) (used_under h b.le)
        (used_under h (hsu i b)) (used_over (h0.trans_le a) b.le) (used_region h b) u v
    · rw [edgeLab_I]
      exact sixEdges_mem _ (used_axis h a.le b.le) (used_over (hpr i a b.le).1 (hpr i a b.le).2)
        (used_under h b.le) (used_over (h0.trans a) b.le) (used_under h (hsu i b))
        (used_region h ((before_lt _ (h0.trans a)).trans b)) u v

omit h in
theorem name_S (w : Word n) (one p i : Fin (n + 1)) :
    w.name one p (w.S i, ax) = w.axis p one i ∧
      w.name one p (w.S i, e0a (w.letter i)) = w.underArc p i ∧
      w.name one p (w.S i, e1b (w.letter i)) = w.overArc i ∧
      w.name one p (w.S i, eab) = w.region p one i := by
  have hname : ∀ u v, w.name one p (w.S i, s(u, v)) = w.labS p one i (su i) u v := fun u v => by
    change w.edgeLab one p (w.S i) u v = _
    rw [edgeLab_S]
  simp only [ax, e0a, e1b, eab, hname, labS]
  generalize w.letter i = b
  cases b <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-- The standing edge of a used label is an edge with that label. -/
theorem rep_spec {l : EdgeName n} (hl : w.Used one p l) :
    w.IsEdge (rep w one l) ∧ w.name one p (rep w one l) = l := by
  have hS : ∀ i, one ≤ i → i < p → ¬ w.Removed (w.S i) := fun i a b =>
    (isTet_iff h _).1 (isTet_S a b)
  have d1 : ∀ b, ¬ (e0a b).IsDiag := by decide
  have d2 : ∀ b, ¬ (e1b b).IsDiag := by decide
  cases l with
  | C i =>
    refine ⟨⟨hS i hl.1.le hl.2, by change ¬ ax.IsDiag; decide⟩, (name_S w one p i).1.trans ?_⟩
    rw [axis, if_neg hl.1.ne', if_neg hl.2.ne]
  | R i =>
    refine ⟨⟨hS i hl.1.1 hl.1.2, by change ¬ eab.IsDiag; decide⟩,
      (name_S w one p i).2.2.2.trans ?_⟩
    rw [region, if_neg (h.zero_lt_one.trans_le hl.1.1).ne', if_neg hl.2]
  | U i =>
    by_cases hi : i = 0
    · subst hi
      rw [rep, if_pos rfl]
      refine ⟨⟨hS one le_rfl h.one_lt, d2 _⟩, (name_S w one p one).2.2.1.trans ?_⟩
      rw [overArc, w.before_eq_zero fun m a b => by
        have := Fin.lt_def.1 a; have := Fin.lt_def.1 b
        have := h.one_val; rw [Fin.val_zero] at *; omega]
    · have h1 : one ≤ i := Fin.le_def.2 (by
        have := Fin.lt_def.1 (Fin.pos_iff_ne_zero.2 hi)
        rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
      rw [rep, if_neg hi]
      exact ⟨⟨hS i h1 hl, d1 _⟩, (name_S w one p i).2.1.trans (w.underArc_of_ne hl.ne)⟩

/-- **Which labels name an edge.** -/
theorem exists_name_iff (l : EdgeName n) :
    (∃ e, w.IsEdge e ∧ w.name one p e = l) ↔ w.Used one p l :=
  ⟨fun ⟨_, he, hl⟩ => hl ▸ used_name h he, fun hl => ⟨_, rep_spec h hl⟩⟩

end

/-- Edges of tetrahedra, up to the gluing. -/
def edgeSetoid (w : Word n) : Setoid {e : TetEdge n // w.IsEdge e} where
  r e e' := w.SameEdge e.1 e'.1
  iseqv := ⟨fun _ => SameEdge.refl _, SameEdge.symm, SameEdge.trans⟩

/-- **The edges of the collapsed triangulation.** -/
def Edge (w : Word n) : Type := Quotient w.edgeSetoid

/-- **The edges are the used labels.** -/
noncomputable def edgeEquiv [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) : w.Edge ≃ {l // w.Used one p l} :=
  Equiv.ofBijective
    (Quotient.lift (fun e => ⟨w.name one p e.1, used_name h e.2⟩)
      fun _ _ hr => Subtype.ext (SameEdge.name_eq h hr))
    ⟨by
      rintro ⟨e⟩ ⟨e'⟩ hn
      exact Quotient.sound ((sameEdge_iff h e.2.1 e.2.2 e'.2.1 e'.2.2).2 (congrArg Subtype.val hn)),
    fun ⟨l, hl⟩ => ⟨Quotient.mk _ ⟨_, (rep_spec h hl).1⟩, Subtype.ext (rep_spec h hl).2⟩⟩

/-- The used labels by kind. -/
def usedEquiv (w : Word n) (one p : Fin (n + 1)) : {l // w.Used one p l} ≃
    {i // i ∈ Finset.Ioo one p} ⊕ {i // i ∈ (Finset.Ico one p).erase (w.turn p)} ⊕
      {i // i ∈ Finset.Iio p} where
  toFun
    | ⟨C i, hi⟩ => .inl ⟨i, Finset.mem_Ioo.2 hi⟩
    | ⟨R i, hi⟩ => .inr (.inl ⟨i, Finset.mem_erase.2 ⟨hi.2, Finset.mem_Ico.2 hi.1⟩⟩)
    | ⟨U i, hi⟩ => .inr (.inr ⟨i, Finset.mem_Iio.2 hi⟩)
  invFun
    | .inl i => ⟨C i.1, Finset.mem_Ioo.1 i.2⟩
    | .inr (.inl i) =>
      ⟨R i.1, Finset.mem_Ico.1 (Finset.mem_erase.1 i.2).2, (Finset.mem_erase.1 i.2).1⟩
    | .inr (.inr i) => ⟨U i.1, Finset.mem_Iio.1 i.2⟩
  left_inv := by rintro ⟨_ | _ | _, _⟩ <;> rfl
  right_inv := by rintro (_ | _ | _) <;> rfl

/-- **There are as many edges as tetrahedra**: `3n - 7` edges for the crossings `0, …, n`, `n ≥ 3`;
compare `Word.card_kept`. -/
theorem card_edges {m : ℕ} {w : Word (m + 3)} {one p : Fin (m + 3 + 1)}
    [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) : Nat.card w.Edge = 3 * m + 2 := by
  have h1 := h.one_val
  have h2 := h.p_val
  obtain ⟨a, -, b⟩ := h.turn_spec
  rw [Nat.card_congr ((edgeEquiv h).trans (usedEquiv w one p)), Nat.card_eq_fintype_card,
    Fintype.card_sum, Fintype.card_sum, Fintype.card_coe, Fintype.card_coe, Fintype.card_coe,
    Finset.card_erase_of_mem (Finset.mem_Ico.2 ⟨b, a⟩), Fin.card_Ioo, Fin.card_Ico, Fin.card_Iio]
  omega

end Word

end QOU.Core.OctahedralGluing
