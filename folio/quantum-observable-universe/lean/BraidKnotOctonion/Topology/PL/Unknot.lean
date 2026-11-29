-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import BraidKnotOctonion.PLPerturb

set_option autoImplicit false

/-!
# Recognising the unknot

Tools for showing that a concrete one-component polygonal link is Δ-equivalent to `unknot`.

## What is a DEFINITION here

* `PolygonalLink.single P hP` — the one-component link with component `P`.

## What is a THEOREM here

* `segment_subset_union_of_mem` — `[a, b] ⊆ [a, c] ∪ [c, b]` for `c ∈ [a, b]`.
* `PolygonalLink.deltaEquiv_dropCollinear` — deleting a vertex that lies on the segment
  between its neighbours is a Δ-equivalence.
* `PolygonalLink.eq_single` — a one-component link is `single` of its component.
* `isSimple_triangle` — three points whose first two coordinates are affinely independent
  form a simple triangle.
* `single_triangle_deltaEquiv_unknot` — a positively oriented right-angled family of
  triangles in `ℝ³` ends at the unknot.
-/

namespace QOU.MathlibExt.PL

open Set

section general

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- **The one-component link** with component `P`. -/
def PolygonalLink.single (P : Polygon E) (hP : P.IsSimple) : PolygonalLink E where
  k := 1
  comp := fun _ => P
  simple := fun _ => hP
  disjoint := fun i j hij => absurd (Subsingleton.elim i j) hij

@[simp] lemma PolygonalLink.single_k (P : Polygon E) (hP : P.IsSimple) :
    (PolygonalLink.single P hP).k = 1 := rfl

@[simp] lemma PolygonalLink.single_comp (P : Polygon E) (hP : P.IsSimple) (i : Fin 1) :
    (PolygonalLink.single P hP).comp i = P := rfl

/-- A one-component link is `single` of its component. -/
lemma PolygonalLink.eq_single (L : PolygonalLink E) (hk : L.k = 1) :
    L = PolygonalLink.single (L.comp (Fin.cast hk.symm 0)) (L.simple _) := by
  cases L with
  | mk k comp s d =>
    simp only at hk
    subst hk
    simp only [PolygonalLink.single, PolygonalLink.mk.injEq, heq_eq_eq, true_and]
    funext i
    rw [Subsingleton.elim i (Fin.cast rfl 0)]

lemma PolygonalLink.single_congr {P Q : Polygon E} (h : P = Q) (hP : P.IsSimple)
    (hQ : Q.IsSimple) : PolygonalLink.single P hP = PolygonalLink.single Q hQ := by
  subst h; rfl

/-- `[a, b] ⊆ [a, c] ∪ [c, b]` when `c ∈ [a, b]`. -/
theorem segment_subset_union_of_mem {a b c : E} (hc : c ∈ segment ℝ a b) :
    segment ℝ a b ⊆ segment ℝ a c ∪ segment ℝ c b := by
  rw [segment_eq_image_lineMap] at hc
  obtain ⟨s, ⟨hs0, hs1⟩, rfl⟩ := hc
  intro p hp
  rw [segment_eq_image_lineMap] at hp
  obtain ⟨θ, ⟨hθ0, hθ1⟩, rfl⟩ := hp
  rcases le_total θ s with h | h
  · left
    rcases hs0.lt_or_eq with hs | rfl
    · rw [segment_eq_image_lineMap]
      refine ⟨θ / s, ⟨div_nonneg hθ0 hs0, (div_le_one hs).2 h⟩, ?_⟩
      simp only [AffineMap.lineMap_apply_module]
      rw [show (1 - θ / s) • a + (θ / s) • ((1 - s) • a + s • b) =
        (1 - θ / s * s) • a + (θ / s * s) • b by module]
      rw [div_mul_cancel₀ θ hs.ne']
    · have : θ = 0 := le_antisymm h hθ0
      subst this
      simp only [AffineMap.lineMap_apply_zero]
      exact left_mem_segment ℝ _ _
  · right
    rcases hs1.lt_or_eq with hs | rfl
    · rw [segment_eq_image_lineMap]
      refine ⟨(θ - s) / (1 - s), ⟨div_nonneg (by linarith) (by linarith),
        (div_le_one (by linarith)).2 (by linarith)⟩, ?_⟩
      simp only [AffineMap.lineMap_apply_module]
      have h1 : (1 - s) ≠ 0 := by linarith
      rw [show (1 - (θ - s) / (1 - s)) • ((1 - s) • a + s • b) + ((θ - s) / (1 - s)) • b =
          ((1 - (θ - s) / (1 - s)) * (1 - s)) • a +
            ((1 - (θ - s) / (1 - s)) * s + (θ - s) / (1 - s)) • b by module]
      congr 2
      · field_simp; ring
      · field_simp; ring
    · have : θ = 1 := le_antisymm hθ1 h
      subst this
      simp only [AffineMap.lineMap_apply_one]
      exact right_mem_segment ℝ _ _

end general

section normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **Deleting a vertex is a Δ-equivalence** (one-component version): if the triangle cut off
by the new vertex `c` meets the polygon only in its two edges through `c`, then `M` is simple and
the two knots are Δ-equivalent. -/
theorem PolygonalLink.deltaEquiv_single_dropLast (M : Polygon E) (c : E)
    (hQ : (M.subdivideLast c).IsSimple)
    (hT : convexHull ℝ {M.v (Fin.last M.n), M.v 0, c} ∩ (M.subdivideLast c).carrier ⊆
      segment ℝ (M.v (Fin.last M.n)) c ∪ segment ℝ c (M.v 0)) :
    ∃ hM : M.IsSimple, DeltaEquiv (PolygonalLink.single _ hQ) (PolygonalLink.single M hM) := by
  set L := PolygonalLink.single (M.subdivideLast c) hQ
  have hT' : convexHull ℝ {M.v (Fin.last M.n), M.v 0, c} ∩ L.carrier ⊆
      segment ℝ (M.v (Fin.last M.n)) c ∪ segment ℝ c (M.v 0) := by
    have : L.carrier = (M.subdivideLast c).carrier := by
      simp [L, PolygonalLink.carrier, PolygonalLink.single, Set.iUnion_const]
    rw [this]; exact hT
  have h0 : L.comp (0 : Fin 1) = M.subdivideLast c := rfl
  set L' := L.dropLast (0 : Fin 1) M c h0 hT'
  have hk : L'.k = 1 := rfl
  have hm : L'.comp (Fin.cast hk.symm 0) = M := by
    simp [L', PolygonalLink.dropLast]
  refine ⟨hm ▸ L'.simple _, ?_⟩
  have := L.deltaEquiv_dropLast (0 : Fin 1) M c h0 hT'
  change DeltaEquiv L L' at this
  rw [L'.eq_single hk] at this
  convert this using 2

/-- **Deleting a collinear vertex is a Δ-equivalence** (one-component version). -/
theorem PolygonalLink.deltaEquiv_single_dropCollinear (M : Polygon E) (c : E)
    (hQ : (M.subdivideLast c).IsSimple) (hc : c ∈ segment ℝ (M.v (Fin.last M.n)) (M.v 0)) :
    ∃ hM : M.IsSimple, DeltaEquiv (PolygonalLink.single _ hQ) (PolygonalLink.single M hM) := by
  refine PolygonalLink.deltaEquiv_single_dropLast M c hQ ?_
  rw [convexHull_triple_of_mem_segment hc]
  exact fun z hz => segment_subset_union_of_mem hc hz.1

/-- **Re-indexing a knot is a Δ-equivalence.** -/
theorem PolygonalLink.deltaEquiv_single_rotateBy (P : Polygon E) (hP : P.IsSimple) (r : ℕ) :
    DeltaEquiv (PolygonalLink.single P hP)
      (PolygonalLink.single (P.rotateBy r) (P.isSimple_rotateBy hP r)) :=
  Relation.EqvGen.rel _ _ (Move.relabel _ _ (Equiv.refl _) (fun _ => r) fun _ => rfl)

/-- **Deleting a chain of collinear vertices.** If the vertices `f 0, …, f (k - 1)` appended to
the list `l` each lie on the segment from the previous vertex to the first vertex `l[0]`, they
can be removed one by one. -/
theorem PolygonalLink.deltaEquiv_single_dropChain (l : List E) (hl : 3 ≤ l.length) (f : ℕ → E) :
    ∀ (k : ℕ), (∀ j < k, f j ∈ segment ℝ (if j = 0 then l[l.length - 1]'(by omega) else f (j - 1))
      (l[0]'(by omega))) → ∀ (hs : (Polygon.ofList (l ++ List.ofFn fun j : Fin k => f j)
      (by simp; omega)).IsSimple), ∃ h : (Polygon.ofList l hl).IsSimple,
        DeltaEquiv (PolygonalLink.single _ hs) (PolygonalLink.single _ h) := by
  intro k
  induction k with
  | zero =>
    intro _ hs
    have e : l ++ List.ofFn (fun j : Fin 0 => f j) = l := by simp
    refine ⟨(Polygon.ofList_congr _ e) ▸ hs, ?_⟩
    rw [PolygonalLink.single_congr (Polygon.ofList_congr _ e) hs]
    exact Relation.EqvGen.refl _
  | succ k ih =>
    intro hf hs
    have hlen : 3 ≤ (l ++ List.ofFn fun j : Fin k => f j).length := by simp; omega
    set M := Polygon.ofList (l ++ List.ofFn fun j : Fin k => f j) hlen
    have e : M.subdivideLast (f k) = Polygon.ofList (l ++ List.ofFn fun j : Fin (k + 1) => f j)
        (by simp; omega) := by
      have el : (l ++ List.ofFn fun j : Fin k => f j) ++ [f k] =
          l ++ List.ofFn fun j : Fin (k + 1) => f j := by
        rw [List.ofFn_succ', List.concat_eq_append, List.append_assoc]; simp
      rw [Polygon.ofList_subdivideLast]
      exact Polygon.ofList_congr _ el
    have hQ : (M.subdivideLast (f k)).IsSimple := e ▸ hs
    have hc : f k ∈ segment ℝ (M.v (Fin.last M.n)) (M.v 0) := by
      have h1 : M.v 0 = l[0]'(by omega) := by
        simp only [M, Polygon.ofList_v, Fin.val_zero]
        exact List.getElem_append_left _
      have h2 : M.v (Fin.last M.n) = if k = 0 then l[l.length - 1]'(by omega) else f (k - 1) := by
        simp only [M, Polygon.ofList_v, Fin.val_last, Polygon.ofList_n]
        split_ifs with hk
        · subst hk
          simp only [List.ofFn_zero, List.append_nil]
        · rw [List.getElem_append_right (by simp; omega)]
          simp only [List.getElem_ofFn, List.length_append, List.length_ofFn]
          congr 1; omega
      rw [h1, h2]; exact hf k (by omega)
    obtain ⟨hM, hd⟩ := PolygonalLink.deltaEquiv_single_dropCollinear M (f k) hQ hc
    obtain ⟨h, hd'⟩ := ih (fun j hj => hf j (by omega)) hM
    refine ⟨h, ?_⟩
    rw [← PolygonalLink.single_congr e hQ hs]
    exact Relation.EqvGen.trans _ _ _ hd hd'

end normed

/-! ## Triangles in `ℝ³` -/

/-- The triangle with vertices `A, B, C`. -/
def tri (A B C : R3) : Polygon R3 := ⟨2, le_rfl, ![A, B, C]⟩

/-- The determinant of the first two coordinates of `U, W`. -/
def det01 (U W : R3) : ℝ := U 0 * W 1 - U 1 * W 0

lemma coeffs_unique {U W : R3} (hd : det01 U W ≠ 0) {α β α' β' : ℝ}
    (h0 : α * U 0 + β * W 0 = α' * U 0 + β' * W 0)
    (h1 : α * U 1 + β * W 1 = α' * U 1 + β' * W 1) : α = α' ∧ β = β' := by
  unfold det01 at hd
  constructor
  · have : (α - α') * (U 0 * W 1 - U 1 * W 0) = 0 := by linear_combination W 1 * h0 - W 0 * h1
    rcases mul_eq_zero.1 this with h | h
    · linarith
    · exact absurd h hd
  · have : (β - β') * (U 0 * W 1 - U 1 * W 0) = 0 := by linear_combination U 0 * h1 - U 1 * h0
    rcases mul_eq_zero.1 this with h | h
    · linarith
    · exact absurd h hd

lemma tri_seg (A B C : R3) (i : Fin 3) (u : ℝ) :
    (tri A B C).seg i u = A + (![u, 1 - u, 0] : Fin 3 → ℝ) i • (B - A) +
      (![0, u, 1 - u] : Fin 3 → ℝ) i • (C - A) := by
  fin_cases i <;> simp [Polygon.seg, tri, Polygon.next] <;> module

/-- **A triangle whose first two coordinates are not collinear is simple.** -/
theorem tri_pieceInjective {A B C : R3} (hd : det01 (B - A) (C - A) ≠ 0) :
    (tri A B C).PieceInjective := by
  intro i j u u' hu hu' h
  change Fin 3 at i j
  rw [tri_seg, tri_seg] at h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h0 h1
  obtain ⟨ha, hb⟩ := coeffs_unique hd (α := (![u, 1 - u, 0] : Fin 3 → ℝ) i)
    (β := (![0, u, 1 - u] : Fin 3 → ℝ) i) (α' := (![u', 1 - u', 0] : Fin 3 → ℝ) j)
    (β' := (![0, u', 1 - u'] : Fin 3 → ℝ) j) (by linarith [h0]) (by linarith [h1])
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨hu0', hu1'⟩ := hu'
  clear h h0 h1
  fin_cases i <;> fin_cases j <;> dsimp only at ha hb <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      Fin.isValue] at ha hb <;>
    refine ⟨?_, ?_⟩ <;> first | rfl | linarith

theorem tri_isSimple {A B C : R3} (hd : det01 (B - A) (C - A) ≠ 0) : (tri A B C).IsSimple :=
  (tri A B C).isSimple_of_pieceInjective (tri_pieceInjective hd)

/-- **A path of simple polygons gives Δ-equivalent knots.** -/
theorem single_deltaEquiv_of_path {N : ℕ} (V : unitInterval → Fin (N + 3) → R3)
    (hV : Continuous V) (hs : ∀ t, (polyOf (V t)).IsSimple) (t t' : unitInterval) :
    DeltaEquiv (PolygonalLink.single _ (hs t)) (PolygonalLink.single _ (hs t')) := by
  refine PolygonalLink.deltaEquiv_of_preconnected (k := 1) (N := fun _ => N)
    (fun x _ => V x) (fun _ => hV) (fun x => ⟨PolygonalLink.single _ (hs x), rfl, fun _ => rfl⟩)
    t t' ⟨rfl, fun _ => rfl⟩ ⟨rfl, fun _ => rfl⟩

/-- The standard unknot is `single (stdTriangle 0)`. -/
lemma unknot_eq_single : unknot = PolygonalLink.single (stdTriangle 0) (stdTriangle_isSimple 0) :=
  rfl

/-- **A positively oriented triangle is the unknot**, provided the trace-like quantity
`U 0 + W 1` of its edge vectors is non-negative (so the straight-line path of edge vectors to
the standard basis keeps a positive determinant). -/
theorem tri_deltaEquiv_unknot {A B C : R3} (hd : 0 < det01 (B - A) (C - A))
    (htr : 0 ≤ (B - A) 0 + (C - A) 1) (hs : (tri A B C).IsSimple) :
    DeltaEquiv (PolygonalLink.single _ hs) unknot := by
  set e1 : R3 := ![1, 0, 0]
  set e2 : R3 := ![0, 1, 0]
  let V : unitInterval → Fin 3 → R3 := fun t =>
    ![(1 - (t : ℝ)) • A, (1 - (t : ℝ)) • B + (t : ℝ) • e1, (1 - (t : ℝ)) • C + (t : ℝ) • e2]
  have hV : Continuous V := by
    refine continuous_pi fun i => ?_
    fin_cases i <;> simp only [V, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] <;> fun_prop
  have hdet : ∀ t : unitInterval, det01 ((V t 1) - V t 0) ((V t 2) - V t 0) ≠ 0 := by
    intro t
    obtain ⟨h0, h1⟩ := t.2
    have key : det01 ((V t 1) - V t 0) ((V t 2) - V t 0) =
        (1 - (t : ℝ)) ^ 2 * det01 (B - A) (C - A) +
          (t : ℝ) * (1 - t) * ((B - A) 0 + (C - A) 1) + (t : ℝ) ^ 2 := by
      simp only [V, det01, e1, e2, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Pi.sub_apply, Pi.add_apply,
        Pi.smul_apply, smul_eq_mul, Fin.isValue]
      ring
    rw [key]
    apply ne_of_gt
    rcases (show (0 : ℝ) ≤ t from h0).eq_or_lt with h | h
    · rw [← h]; simpa using hd
    · have : 0 ≤ (t : ℝ) * (1 - t) * ((B - A) 0 + (C - A) 1) :=
        mul_nonneg (mul_nonneg h0 (by linarith)) htr
      positivity
  have hsim : ∀ t, (polyOf (V t)).IsSimple := fun t => by
    have : polyOf (V t) = tri (V t 0) (V t 1) (V t 2) :=
      Polygon.ext' rfl fun i => by fin_cases i <;> rfl
    rw [this]; exact tri_isSimple (hdet t)
  have e0 : polyOf (V 0) = tri A B C :=
    Polygon.ext' rfl fun i => by fin_cases i <;> simp [V, tri, polyOf]
  have e1' : polyOf (V 1) = stdTriangle 0 :=
    Polygon.ext' rfl fun i => by
      fin_cases i <;> (ext j; fin_cases j <;> simp [V, polyOf, stdTriangle, e1, e2])
  have hp := single_deltaEquiv_of_path V hV hsim 0 1
  rw [PolygonalLink.single_congr e0 (hsim 0) hs,
    PolygonalLink.single_congr e1' (hsim 1) (stdTriangle_isSimple 0)] at hp
  exact hp

/-- **An axis-parallel rectangle in the plane `z = 0` is the unknot.** Its corner `D` is cut off
(the triangle `C A D` meets the other two edges only at `A` and `C`), leaving a triangle. -/
theorem rect_deltaEquiv_unknot {x0 x1 y0 y1 : ℝ} (hx : x0 < x1) (hy : y0 < y1)
    (hs : (Polygon.ofList [![x1, y0, 0], ![x1, y1, 0], ![x0, y1, 0], ![x0, y0, 0]]
      (by simp)).IsSimple) :
    DeltaEquiv (PolygonalLink.single _ hs) unknot := by
  set A : R3 := ![x1, y0, 0]
  set B : R3 := ![x1, y1, 0]
  set C : R3 := ![x0, y1, 0]
  set D : R3 := ![x0, y0, 0]
  have et : tri A B C = Polygon.ofList [A, B, C] (by simp) :=
    Polygon.ext' rfl fun i => by fin_cases i <;> rfl
  have e : (tri A B C).subdivideLast D = Polygon.ofList [A, B, C, D] (by simp) := by
    rw [et, Polygon.ofList_subdivideLast]; rfl
  have hQ : ((tri A B C).subdivideLast D).IsSimple := e ▸ hs
  have hlast : (tri A B C).v (Fin.last (tri A B C).n) = C := rfl
  have hfirst : (tri A B C).v 0 = A := rfl
  have hT : convexHull ℝ {(tri A B C).v (Fin.last (tri A B C).n), (tri A B C).v 0, D} ∩
      ((tri A B C).subdivideLast D).carrier ⊆
      segment ℝ ((tri A B C).v (Fin.last (tri A B C).n)) D ∪
        segment ℝ D ((tri A B C).v 0) := by
    rw [hlast, hfirst, e, Polygon.carrier_ofList]
    rintro z ⟨hzH, hzC⟩
    set P := (x1 - x0) * (y1 - y0)
    have hlin : IsLinearMap ℝ fun z : R3 => (y1 - y0) * z 0 + (x1 - x0) * z 1 :=
      ⟨fun a b => by simp only [Pi.add_apply]; ring,
        fun c a => by simp only [Pi.smul_apply, smul_eq_mul]; ring⟩
    have hbound : (y1 - y0) * z 0 + (x1 - x0) * z 1 ≤ P + (y1 - y0) * x0 + (x1 - x0) * y0 := by
      have hsub : convexHull ℝ {C, A, D} ⊆
          {z : R3 | (y1 - y0) * z 0 + (x1 - x0) * z 1 ≤ P + (y1 - y0) * x0 + (x1 - x0) * y0} := by
        refine convexHull_min ?_ (convex_halfSpace_le hlin _)
        intro p hp
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
        rcases hp with rfl | rfl | rfl <;>
          simp [A, C, D, P] <;> nlinarith
      exact hsub hzH
    have hpos : 0 < P := mul_pos (by linarith) (by linarith)
    simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Nat.add_one_sub_one,
      List.getElem_cons_succ, List.getElem_cons_zero, pathCarrier_cons_cons,
      pathCarrier_single, Set.union_empty, Set.mem_union] at hzC
    rcases hzC with ((hz | hz | hz) | hz)
    · right
      rw [segment_eq_image'] at hz
      obtain ⟨θ, ⟨h0, h1⟩, rfl⟩ := hz
      simp [A, B] at hbound
      have : θ = 0 := by nlinarith
      subst this
      simpa using right_mem_segment ℝ D A
    · left
      rw [segment_eq_image'] at hz
      obtain ⟨θ, ⟨h0, h1⟩, rfl⟩ := hz
      simp [B, C] at hbound
      have : θ = 1 := by nlinarith
      subst this
      simpa using left_mem_segment ℝ C D
    · left; exact hz
    · right; exact hz
  obtain ⟨hM, hd⟩ := PolygonalLink.deltaEquiv_single_dropLast (tri A B C) D hQ hT
  rw [← PolygonalLink.single_congr e hQ hs]
  refine Relation.EqvGen.trans _ _ _ hd (tri_deltaEquiv_unknot ?_ ?_ hM)
  · simp [det01, A, B, C]; nlinarith
  · simp [A, B, C]; linarith

end QOU.MathlibExt.PL
