/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLCollinear

/-!
# Refining a polygon along its edges (issue #8902, step 3c)

Step 3c of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`. On a strip of times, each edge of
the link is cut at the bend points of the isotopy that fall inside it. Here the cutting is done by a
**refinement word**: a list of steps, each either `none` (re-index so the next edge becomes the
closing edge) or `some c` (insert `c` into the closing edge). Walking round the polygon and inserting
the cut points of each edge in order produces the refined polygon.

## What is a THEOREM here

* `Polygon.isSimple_subdivideLast_of_mem_openSegment` — inserting a point strictly inside the closing
  edge keeps a polygon simple;
* `Polygon.carrier_subdivideLast_subset` — and does not enlarge its point set;
* `Polygon.isSimple_refine`, `Polygon.carrier_refine_subset` — the same for any valid refinement word;
* `Polygon.refine_n` — the refined polygon has `P.n + (number of insertions)` as its `n`;
* `Polygon.refine_eq_refineFn`, `Polygon.continuous_refineFn` — when the inserted points depend on a
  parameter, the refined polygon is given by one vertex function of fixed size, continuous in the
  parameter whenever the original vertices and the inserted points are.

Over any ordered field.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

namespace Polygon

/-- **Inserting a point strictly inside the closing edge keeps a polygon simple.** -/
theorem isSimple_subdivideLast_of_mem_openSegment {P : Polygon 𝕜 E} (h : P.IsSimple) {c : E}
    (hc : c ∈ openSegment 𝕜 (P.v (Fin.last P.n)) (P.v 0)) : (P.subdivideLast c).IsSimple := by
  refine P.isSimple_subdivideLast c h (ne_left_of_mem_openSegment h.v_last_ne_v_zero hc)
    (ne_right_of_mem_openSegment h.v_last_ne_v_zero hc)
    (segment_inter_segment_subset_of_mem_openSegment h.v_last_ne_v_zero hc) ?_
  rw [convexHull_triple_of_mem_segment (openSegment_subset_segment 𝕜 _ _ hc)]
  exact inter_subset_left

/-- **Inserting a point of the closing edge does not enlarge the point set.** -/
theorem carrier_subdivideLast_subset (P : Polygon 𝕜 E) {c : E}
    (hc : c ∈ segment 𝕜 (P.v (Fin.last P.n)) (P.v 0)) :
    (P.subdivideLast c).carrier ⊆ P.carrier := by
  rw [carrier_subdivideLast]
  have hlast : segment 𝕜 (P.v (Fin.last P.n)) (P.v 0) ⊆ P.carrier := by
    rw [← edge_last]; exact P.edge_subset_carrier _
  have hconv := convex_segment (𝕜 := 𝕜) (P.v (Fin.last P.n)) (P.v 0)
  refine union_subset (union_subset ?_ ?_) ?_
  · exact iUnion_subset fun k => P.edge_subset_carrier _
  · exact (hconv.segment_subset (left_mem_segment 𝕜 _ _) hc).trans hlast
  · exact (hconv.segment_subset hc (right_mem_segment 𝕜 _ _)).trans hlast

/-- **Apply a refinement word**: `none` re-indexes so the next edge closes, `some c` inserts `c`
into the closing edge. -/
def refine : List (Option E) → Polygon 𝕜 E → Polygon 𝕜 E
  | [], P => P
  | none :: w, P => refine w P.rotate
  | some c :: w, P => refine w (P.subdivideLast c)

/-- **A valid refinement word**: every inserted point lies strictly inside the current closing
edge. -/
def RefineValid : List (Option E) → Polygon 𝕜 E → Prop
  | [], _ => True
  | none :: w, P => RefineValid w P.rotate
  | some c :: w, P =>
      c ∈ openSegment 𝕜 (P.v (Fin.last P.n)) (P.v 0) ∧ RefineValid w (P.subdivideLast c)

/-- The number of insertions in a word. -/
def insertCount : List (Option E) → ℕ
  | [] => 0
  | none :: w => insertCount w
  | some _ :: w => insertCount w + 1

theorem refine_n : ∀ (w : List (Option E)) (P : Polygon 𝕜 E),
    (refine w P).n = P.n + insertCount w
  | [], _ => rfl
  | none :: w, P => by rw [refine, refine_n w, insertCount]; rfl
  | some _ :: w, P => by rw [refine, refine_n w, insertCount]; simp [subdivideLast]; omega

/-- **A valid refinement keeps a polygon simple.** -/
theorem isSimple_refine : ∀ (w : List (Option E)) (P : Polygon 𝕜 E),
    P.IsSimple → RefineValid w P → (refine w P).IsSimple
  | [], _, h, _ => h
  | none :: w, P, h, hv => isSimple_refine w P.rotate (P.isSimple_rotate h) hv
  | some _ :: w, _, h, hv =>
      isSimple_refine w _ (isSimple_subdivideLast_of_mem_openSegment h hv.1) hv.2

/-- **A valid refinement does not enlarge the point set.** -/
theorem carrier_refine_subset : ∀ (w : List (Option E)) (P : Polygon 𝕜 E),
    RefineValid w P → (refine w P).carrier ⊆ P.carrier
  | [], _, _ => subset_rfl
  | none :: w, P, hv => (carrier_refine_subset w P.rotate hv).trans (P.carrier_rotate).le
  | some _ :: w, P, hv =>
      (carrier_refine_subset w _ hv.2).trans
        (P.carrier_subdivideLast_subset (openSegment_subset_segment 𝕜 _ _ hv.1))

/-! ## Refined vertex lists that move with a parameter -/

/-- Re-indexing the vertex function of a polygon by a proof that two sizes agree. -/
theorem mk_cast {n n' : ℕ} (hn : n' = n) (h : 2 ≤ n) (h' : 2 ≤ n') (v : Fin (n + 1) → E) :
    (⟨n, h, v⟩ : Polygon 𝕜 E) = ⟨n', h', v ∘ Fin.cast (by rw [hn])⟩ := by
  subst hn; rfl

variable {X : Type*}

/-- **The refined vertex function**, for a word whose inserted points depend on a parameter `x`. -/
def refineFn : (w : List (Option (X → E))) → (n : ℕ) → (X → Fin (n + 1) → E) →
    X → Fin (n + insertCount w + 1) → E
  | [], _, v => v
  | none :: w, n, v => refineFn w n (fun x => v x ∘ finRotate (n + 1))
  | some c :: w, n, v => fun x =>
      refineFn w (n + 1) (fun x => Fin.snoc (α := fun _ => E) (v x) (c x)) x ∘
        Fin.cast (by simp only [insertCount]; omega)

omit [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [AddCommGroup E] [Module 𝕜 E] in
theorem insertCount_map (w : List (Option (X → E))) (x : X) :
    insertCount (w.map (Option.map fun f => f x)) = insertCount w := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a <;> simp [insertCount, ih]

/-- **The refined polygon at `x` is the polygon of the refined vertex function at `x`.** -/
theorem refine_eq_refineFn : ∀ (w : List (Option (X → E))) (n : ℕ) (h : 2 ≤ n)
    (v : X → Fin (n + 1) → E) (x : X),
    refine (w.map (Option.map fun f => f x)) (⟨n, h, v x⟩ : Polygon 𝕜 E) =
      ⟨n + insertCount w, le_add_right h, refineFn w n v x⟩
  | [], _, _, _, _ => rfl
  | none :: w, n, h, v, x => by
    simp only [List.map_cons, Option.map_none, refine]
    exact refine_eq_refineFn w n h (fun x => v x ∘ finRotate (n + 1)) x
  | some c :: w, n, h, v, x => by
    simp only [List.map_cons, Option.map_some, refine]
    exact (refine_eq_refineFn w (n + 1) (le_add_right h)
      (fun x => Fin.snoc (α := fun _ => E) (v x) (c x)) x).trans
      (mk_cast (by simp only [insertCount]; omega) _ _ _)

omit [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [AddCommGroup E] [Module 𝕜 E] in
/-- **The refined vertices move continuously** when the polygon's vertices and the inserted points
do. -/
theorem continuous_refineFn [TopologicalSpace X] [TopologicalSpace E] :
    ∀ (w : List (Option (X → E))) (n : ℕ) (v : X → Fin (n + 1) → E),
      (∀ f, some f ∈ w → Continuous f) → Continuous v → Continuous (refineFn w n v)
  | [], _, _, _, hv => hv
  | none :: w, n, v, hw, hv => continuous_refineFn w n _
      (fun f hf => hw f (List.mem_cons_of_mem _ hf))
      (continuous_pi fun j => (continuous_apply _).comp hv)
  | some c :: w, n, v, hw, hv => by
    have hrest := continuous_refineFn w (n + 1) (fun x => Fin.snoc (α := fun _ => E) (v x) (c x))
      (fun f hf => hw f (List.mem_cons_of_mem _ hf))
      (continuous_pi fun j => by
        refine Fin.lastCases ?_ (fun i => ?_) j
        · simpa using hw c List.mem_cons_self
        · simpa using (continuous_apply i).comp hv)
    rw [refineFn]
    exact continuous_pi fun j => (continuous_apply (Fin.cast (by simp only [insertCount]; omega) j)).comp hrest

end Polygon

end QOU.MathlibExt.PL
