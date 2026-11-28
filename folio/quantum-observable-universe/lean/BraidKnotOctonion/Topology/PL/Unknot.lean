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

/-- **Deleting a collinear vertex is a Δ-equivalence** (one-component version): if `c` lies on
the closing edge of `M` and `M.subdivideLast c` is simple, then so is `M`, and the two knots are
Δ-equivalent. -/
theorem PolygonalLink.deltaEquiv_single_dropCollinear (M : Polygon E) (c : E)
    (hQ : (M.subdivideLast c).IsSimple) (hc : c ∈ segment ℝ (M.v (Fin.last M.n)) (M.v 0)) :
    ∃ hM : M.IsSimple, DeltaEquiv (PolygonalLink.single _ hQ) (PolygonalLink.single M hM) := by
  set L := PolygonalLink.single (M.subdivideLast c) hQ
  have hT : convexHull ℝ {M.v (Fin.last M.n), M.v 0, c} ∩ L.carrier ⊆
      segment ℝ (M.v (Fin.last M.n)) c ∪ segment ℝ c (M.v 0) := by
    rw [convexHull_triple_of_mem_segment hc]
    exact fun z hz => segment_subset_union_of_mem hc hz.1
  have h0 : L.comp (0 : Fin 1) = M.subdivideLast c := rfl
  set L' := L.dropLast (0 : Fin 1) M c h0 hT
  have hk : L'.k = 1 := rfl
  have hm : L'.comp (Fin.cast hk.symm 0) = M := by
    simp [L', PolygonalLink.dropLast]
  refine ⟨hm ▸ L'.simple _, ?_⟩
  have := L.deltaEquiv_dropLast (0 : Fin 1) M c h0 hT
  change DeltaEquiv L L' at this
  rw [L'.eq_single hk] at this
  convert this using 2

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

end QOU.MathlibExt.PL
