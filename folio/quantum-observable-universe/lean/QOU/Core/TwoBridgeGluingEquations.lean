import QOU.Core.TwoBridgeEdgeCount
import Mathlib.Data.Finset.Sym
import Mathlib.Algebra.BigOperators.Intervals

/-!
# QOU.Core.TwoBridgeGluingEquations — the gluing equations of the collapsed 2-bridge triangulation

Give each tetrahedron `x` three parameters `s x 0`, `s x 1`, `s x 2` in a commutative monoid, one for
each pair of opposite edges (`edgeLabel`); for shape parameters in a commutative ring these are
`z, (1 - z)⁻¹, 1 - z⁻¹`, in this order or with the last two exchanged according to the
orientation. The gluing equation of an edge says that the product of the
parameters at the edges of tetrahedra glued to it is `1`. We compute this product
(`Word.edgeProd`) for a mixed word:

* in general, as a product over crossings (`Word.edgeProd_eq`);
* at the C-edge of the crossing `i`: the three parameters `s x 0` at the corners `N`, `S`, `I` of
  `i` (`Word.edgeProd_C`);
* at the R-edge of the region below `i`: the parameters `s x 0` at `S_i`, at the inner corners
  that face the region, and at `N_j`, where `j` is the crossing that closes the region
  (`Word.edgeProd_R`).

The last two are the equations used in the variable reduction of Garoufalidis–Yoon (arXiv
2411.03801, §4.3). The parameters are arbitrary: no field and no inverse is used.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

open EdgeName

theorem edgeLabel_symm : ∀ k l : Fin 4, edgeLabel k l = edgeLabel l k := by decide

/-- Which of the three parameters sits at an edge. -/
def quad (e : Sym2 (Fin 4)) : Fin 3 := Sym2.lift ⟨edgeLabel, edgeLabel_symm⟩ e

/-- The parameter at the edges `{0, fa b}` and `{1, fb b}`. -/
def qa (b : Bool) : Fin 3 := if b then 1 else 2
/-- The parameter at the edges `{0, fb b}` and `{1, fa b}`. -/
def qb (b : Bool) : Fin 3 := if b then 2 else 1

theorem quad_eq : ∀ b, quad ax = 0 ∧ quad (e0a b) = qa b ∧ quad (e0b b) = qb b ∧
    quad (e1a b) = qb b ∧ quad (e1b b) = qa b ∧ quad eab = 0 := by decide

variable {M : Type*} [CommMonoid M]

/-- The six edges of a tetrahedron. -/
@[to_additive]
theorem prod_six (b : Bool) (F : Sym2 (Fin 4) → M) :
    ∏ e ∈ univ.filter (fun e => ¬ e.IsDiag), F e =
      F ax * (F (e0a b) * (F (e0b b) * (F (e1a b) * (F (e1b b) * F eab)))) := by
  have h : univ.filter (fun e : Sym2 (Fin 4) => ¬ e.IsDiag) =
      {ax, e0a b, e0b b, e1a b, e1b b, eab} := by
    ext e
    simp only [mem_filter, mem_univ, true_and, mem_insert, mem_singleton]
    refine ⟨six_cases b e, ?_⟩
    revert b; rintro (_ | _) (rfl | rfl | rfl | rfl | rfl | rfl) <;> decide
  rw [h]
  cases b <;>
    rw [prod_insert (by decide), prod_insert (by decide), prod_insert (by decide),
      prod_insert (by decide), prod_insert (by decide), prod_singleton]

/-- **The left side of the gluing equation** of the edge with the label `l`: the product of the
parameters at the edges of tetrahedra with this label. By `Word.sameEdge_iff` these are the
edges of tetrahedra glued to one edge. -/
def edgeProd (w : Word n) [DecidablePred w.Removed] (one p : Fin (n + 1))
    (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (l : EdgeName n) : M :=
  ∏ x ∈ univ.filter (fun x => ¬ w.Removed x),
    ∏ e ∈ univ.filter (fun e : Sym2 (Fin 4) => ¬ e.IsDiag),
      if w.name one p (x, e) = l then s x (quad e) else 1

/-- `edgeProd` as a product over the edges of tetrahedra glued to a given one. -/
theorem edgeProd_name [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    [DecidablePred w.Removed] [DecidableRel w.SameEdge] (h : w.Mixed one p)
    (s : Fin (n + 1) × Fin 4 → Fin 3 → M) {e : TetEdge n} (he : w.IsEdge e) :
    w.edgeProd one p s (w.name one p e) =
      ∏ x ∈ univ.filter (fun x => ¬ w.Removed x),
        ∏ e' ∈ univ.filter (fun e : Sym2 (Fin 4) => ¬ e.IsDiag),
          if w.SameEdge (x, e') e then s x (quad e') else 1 :=
  prod_congr rfl fun _ hx => prod_congr rfl fun _ hd =>
    if_congr (sameEdge_iff h (mem_filter.1 hx).2 (mem_filter.1 hd).2 he.1 he.2).symm rfl rfl

/-- The parameters of one tetrahedron at the label `l`; `v` lists the labels of its six edges. -/
def corner (b : Bool) (t : Fin 3 → M) (l l01 l0a l0b l1a l1b lab : EdgeName n) : M :=
  (if l01 = l then t 0 else 1) * ((if l0a = l then t (qa b) else 1) *
    ((if l0b = l then t (qb b) else 1) * ((if l1a = l then t (qb b) else 1) *
      ((if l1b = l then t (qa b) else 1) * (if lab = l then t 0 else 1)))))

theorem prod_six_eq (w : Word n) (one p : Fin (n + 1)) (s : Fin (n + 1) × Fin 4 → Fin 3 → M)
    (l : EdgeName n) (x : Fin (n + 1) × Fin 4) (b : Bool) {l01 l0a l0b l1a l1b lab : EdgeName n}
    (hx : w.edgeLab one p x = sixEdges b l01 l0a l0b l1a l1b lab) :
    (∏ e ∈ univ.filter (fun e : Sym2 (Fin 4) => ¬ e.IsDiag),
      if w.name one p (x, e) = l then s x (quad e) else 1) =
      corner b (s x) l l01 l0a l0b l1a l1b lab := by
  have hname : ∀ u v, w.name one p (x, s(u, v)) = sixEdges b l01 l0a l0b l1a l1b lab u v :=
    fun u v => congrFun (congrFun hx u) v
  obtain ⟨q1, q2, q3, q4, q5, q6⟩ := quad_eq b
  rw [prod_six b, q1, q2, q3, q4, q5, q6]
  simp only [ax, e0a, e0b, e1a, e1b, eab, hname]
  cases b <;> rfl

/-- A product over the tetrahedra, by the type of the corner. -/
theorem prod_tet [DecidablePred w.Removed] (h : w.Mixed one p) (f : Fin (n + 1) × Fin 4 → M) :
    ∏ x ∈ univ.filter (fun x => ¬ w.Removed x), f x =
      (∏ i ∈ Ioc one p, f (w.N i)) * ((∏ i ∈ Ico one p, f (w.S i)) *
        ∏ i ∈ Ioo one p, f (w.I i)) := by
  have hv : ∀ b : Bool, north b ≠ south b ∧ north b ≠ inner b ∧ south b ≠ inner b := by decide
  have hN : Function.Injective w.N := fun i j e => congrArg Prod.fst e
  have hS : Function.Injective w.S := fun i j e => congrArg Prod.fst e
  have hI : Function.Injective w.I := fun i j e => congrArg Prod.fst e
  have hset : univ.filter (fun x => ¬ w.Removed x) =
      (Ioc one p).image w.N ∪ ((Ico one p).image w.S ∪ (Ioo one p).image w.I) := by
    ext x
    simp only [mem_filter, mem_univ, true_and, mem_union, mem_image, mem_Ioc, mem_Ico, mem_Ioo,
      ← isTet_iff h x, IsTet, and_assoc, eq_comm]
  have hd1 : Disjoint ((Ico one p).image w.S) ((Ioo one p).image w.I) := by
    refine disjoint_left.2 fun x hx hy => ?_
    obtain ⟨i, -, rfl⟩ := mem_image.1 hx
    obtain ⟨j, -, e⟩ := mem_image.1 hy
    obtain rfl : j = i := congrArg Prod.fst e
    exact (hv _).2.2 (congrArg Prod.snd e).symm
  have hd2 : Disjoint ((Ioc one p).image w.N)
      ((Ico one p).image w.S ∪ (Ioo one p).image w.I) := by
    refine disjoint_left.2 fun x hx hy => ?_
    obtain ⟨i, -, rfl⟩ := mem_image.1 hx
    rcases mem_union.1 hy with hy | hy <;> obtain ⟨j, -, e⟩ := mem_image.1 hy <;>
      obtain rfl : j = i := congrArg Prod.fst e
    · exact (hv _).1 (congrArg Prod.snd e).symm
    · exact (hv _).2.1 (congrArg Prod.snd e).symm
  rw [hset, prod_union hd2, prod_union hd1, prod_image hN.injOn, prod_image hS.injOn,
    prod_image hI.injOn]

/-- **The gluing equations, crossing by crossing.** -/
theorem edgeProd_eq [DecidablePred w.Removed] (h : w.Mixed one p)
    (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (l : EdgeName n) :
    w.edgeProd one p s l =
      (∏ i ∈ Ioc one p, corner (w.letter i) (s (w.N i)) l (w.axis p one i) (w.underArc p i)
        (w.overArc (pr i)) (w.overArc i) (w.overArc i)
        (w.region p one (w.before (w.letter i) i))) *
      ((∏ i ∈ Ico one p, corner (w.letter i) (s (w.S i)) l (w.axis p one i) (w.underArc p i)
        (w.underArc p i) (w.underArc p (su i)) (w.overArc i) (w.region p one i)) *
      ∏ i ∈ Ioo one p, corner (w.letter i) (s (w.I i)) l (w.axis p one i) (w.overArc (pr i))
        (w.underArc p i) (w.overArc i) (w.underArc p (su i))
        (w.region p one (w.before (!w.letter i) i))) := by
  rw [edgeProd, prod_tet h]
  refine congrArg₂ _ (prod_congr rfl fun i _ => ?_) (congrArg₂ _ (prod_congr rfl fun i _ => ?_)
    (prod_congr rfl fun i _ => ?_))
  · exact prod_six_eq w one p s l _ _ (w.edgeLab_N one p i)
  · exact prod_six_eq w one p s l _ _ (w.edgeLab_S one p i)
  · exact prod_six_eq w one p s l _ _ (w.edgeLab_I one p i)

/-! ## C-edges and R-edges -/

theorem axis_eq_C {i j : Fin (n + 1)} (hi : one < i ∧ i < p) :
    w.axis p one j = C i ↔ j = i := by
  unfold axis overArc underArc
  split_ifs with h1 h2
  · exact ⟨fun h => by simp at h, fun h => absurd (h1.symm.trans h) hi.1.ne⟩
  · exact ⟨fun h => by simp at h, fun h => absurd (h2.symm.trans h) hi.2.ne'⟩
  · exact ⟨fun h => EdgeName.C.inj h, congrArg C⟩

theorem region_ne_C (i j : Fin (n + 1)) : w.region p one j ≠ C i := by
  unfold region overArc underArc
  split_ifs <;> simp

theorem axis_ne_R (i j : Fin (n + 1)) : w.axis p one j ≠ R i := by
  unfold axis overArc underArc
  split_ifs <;> simp

theorem region_eq_R {i j : Fin (n + 1)} (h0 : i ≠ 0) (hi : i ≠ w.turn p) :
    w.region p one j = R i ↔ j = i := by
  unfold region overArc underArc
  split_ifs with h1 h2
  · exact ⟨fun h => by simp at h, fun h => absurd (h.symm.trans h1) h0⟩
  · exact ⟨fun h => by simp at h, fun h => absurd (h.symm.trans h2) hi⟩
  · exact ⟨fun h => EdgeName.R.inj h, congrArg R⟩

/-- A label that is not an arc only meets the axis and its opposite edge. -/
theorem corner_of_not_arc (b : Bool) (t : Fin 3 → M) {l l01 lab : EdgeName n}
    (hl : ∀ i, U i ≠ l) (i j k m : Fin (n + 1)) :
    corner b t l l01 (U i) (U j) (U k) (U m) lab =
      (if l01 = l then t 0 else 1) * (if lab = l then t 0 else 1) := by
  simp only [corner, if_neg (hl _), one_mul]

/-- **The equation of a C-edge**: the three corners of the crossing. -/
theorem edgeProd_C [DecidablePred w.Removed] (h : w.Mixed one p)
    (s : Fin (n + 1) × Fin 4 → Fin 3 → M) {i : Fin (n + 1)} (hi : one < i ∧ i < p) :
    w.edgeProd one p s (C i) = s (w.N i) 0 * (s (w.S i) 0 * s (w.I i) 0) := by
  have hU : ∀ j, U j ≠ C i := fun j => by simp
  rw [edgeProd_eq h]
  simp only [overArc, underArc, corner_of_not_arc _ _ hU, if_neg (region_ne_C _ _), mul_one,
    axis_eq_C hi, prod_ite_eq', mem_Ioc, mem_Ico, mem_Ioo]
  rw [if_pos ⟨hi.1, hi.2.le⟩, if_pos ⟨hi.1.le, hi.2⟩, if_pos hi]

/-- **The equation of an R-edge**: the region below `i` is closed by the next crossing `j` of the
same letter, and the crossings between see it at their inner corners. -/
theorem edgeProd_R [DecidablePred w.Removed] (h : w.Mixed one p)
    (s : Fin (n + 1) × Fin 4 → Fin 3 → M) {i j : Fin (n + 1)} (hi : one ≤ i)
    (hij : w.Next i j) (hj : j ≤ p) (ht : i ≠ w.turn p) :
    w.edgeProd one p s (R i) = s (w.N j) 0 * (s (w.S i) 0 *
      ∏ k ∈ (Ioo one p).filter (fun k => w.before (!w.letter k) k = i), s (w.I k) 0) := by
  have h0 : 0 < i := h.zero_lt_one.trans_le hi
  have hU : ∀ j, U j ≠ R i := fun j => by simp
  have key : ∀ k, w.before (w.letter k) k = i ↔ k = j := fun k => by
    constructor
    · intro e
      rcases w.before_cases (w.letter k) k with ⟨h1, -⟩ | ⟨-, h2, h3, h4⟩
      · exact absurd (h1.symm.trans e) h0.ne
      · rw [e] at h2 h3 h4
        refine le_antisymm ?_ (hij.2.2 k h2 h3.symm)
        by_contra hc
        exact h4 j hij.1 (not_le.1 hc) (hij.2.1.trans h3)
    · rintro rfl
      exact w.before_eq h0 hij.1 hij.2.1.symm fun m a b c =>
        absurd (hij.2.2 m a (c.trans hij.2.1)) (not_le.2 b)
  rw [edgeProd_eq h]
  simp only [overArc, underArc, corner_of_not_arc _ _ hU, if_neg (axis_ne_R _ _), one_mul,
    region_eq_R h0.ne' ht, key, prod_ite_eq', mem_Ioc, mem_Ico, prod_filter]
  rw [if_pos ⟨hi.trans_lt hij.1, hj⟩, if_pos ⟨hi, hij.1.trans_le hj⟩]

end Word

end QOU.Core.OctahedralGluing
