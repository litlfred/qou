/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.Topology.PL.CornerPolygon
import BraidKnotOctonion.Topology.PL.BraidClosure

set_option autoImplicit false

/-!
# Stretched closing rectangles

The closure of a braid with no pieces is a family of nested squares in the plane `z = 0`, one at
each level `A`. Stretching each square to the right by `m` gives the closure of a braid with one
piece of length `m`. This file sets up the stretched squares: the six-vertex polygon `sVerts m e A`
(the square of level `A`, its right side pushed to `x = m + A`, with a collinear vertex at
`x = m - e` on its bottom side), and the link `sLink` of such polygons at distinct levels.

## What is a DEFINITION here

* `GeomBraid.sRect m e A j` — vertex `j` of the stretched square, in the plane.
* `GeomBraid.sPt m e A j u` — the point at parameter `u` on edge `j`.
* `GeomBraid.sVerts m e A` — the six vertices in `ℝ³`.
* `GeomBraid.sLink` — the link of stretched squares at the levels `A i`.

## What is a THEOREM here

* `GeomBraid.closureLevel_sPt` — every point of the square of level `A` has level `A`.
* `GeomBraid.sPt_injective` — the half-open edges of the squares are jointly injective.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GeomBraid

/-- Vertex `j` of the stretched square of level `A`. -/
noncomputable def sRect (m e A : ℝ) : ℕ → ℝ × ℝ
  | 0 => (m, -A)
  | 1 => (m + A, -A)
  | 2 => (m + A, A)
  | 3 => (-A, A)
  | 4 => (-A, -A)
  | _ => (m - e, -A)

/-- The point at parameter `u` on edge `j` of the stretched square. -/
noncomputable def sPt (m e A : ℝ) : ℕ → ℝ → ℝ × ℝ
  | 0, u => (m + A * u, -A)
  | 1, u => (m + A, -A + 2 * A * u)
  | 2, u => (m + A - (m + 2 * A) * u, A)
  | 3, u => (-A, A - 2 * A * u)
  | 4, u => (-A + (A + m - e) * u, -A)
  | _, u => (m - e + e * u, -A)

lemma closureLevel_sPt {m e A : ℝ} (hm : 0 ≤ m) (he : 0 < e) (heA : e < A) {j : ℕ} (hj : j < 6)
    {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) : closureLevel m (sPt m e A j u) = A := by
  obtain ⟨hu0, hu1⟩ := hu
  have hA : 0 < A := by linarith
  have h1 : 0 ≤ A * u := mul_nonneg hA.le hu0
  have h2 : A * u < A := by nlinarith
  have h3 : 0 ≤ (m + 2 * A) * u := mul_nonneg (by linarith) hu0
  have h4 : (m + 2 * A) * u < m + 2 * A := by nlinarith
  have h5 : 0 ≤ (A + m - e) * u := mul_nonneg (by linarith) hu0
  have h6 : (A + m - e) * u < A + m - e := by nlinarith
  have h7 : 0 ≤ e * u := mul_nonneg he.le hu0
  have h8 : e * u < e := by nlinarith
  interval_cases j <;>
    simp only [sPt, closureLevel] <;>
    apply le_antisymm <;>
    simp only [max_le_iff, le_max_iff, abs_le, le_abs] <;>
    first
    | (refine ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩)
    | (right; first | (left; linarith) | (right; linarith))
    | (left; first | (left; linarith) | (right; linarith))

set_option maxHeartbeats 1600000 in
/-- **The half-open edges of stretched squares are jointly injective.** -/
theorem sPt_injective {m e A A' : ℝ} (hm : 0 ≤ m) (he : 0 < e) (heA : e < A) (heA' : e < A')
    {j j' : ℕ} (hj : j < 6) (hj' : j' < 6) {u u' : ℝ} (hu : u ∈ Ico (0 : ℝ) 1)
    (hu' : u' ∈ Ico (0 : ℝ) 1) (h : sPt m e A j u = sPt m e A' j' u') :
    A = A' ∧ j = j' ∧ u = u' := by
  have haa : A = A' := by
    have := congrArg (closureLevel m) h
    rwa [closureLevel_sPt hm he heA hj hu, closureLevel_sPt hm he heA' hj' hu'] at this
  subst haa
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨hu0', hu1'⟩ := hu'
  have hA : 0 < A := by linarith
  have h1 : 0 ≤ A * u := mul_nonneg hA.le hu0
  have h2 : A * u < A := by nlinarith
  have h1' : 0 ≤ A * u' := mul_nonneg hA.le hu0'
  have h2' : A * u' < A := by nlinarith
  have h3 : 0 ≤ (m + 2 * A) * u := mul_nonneg (by linarith) hu0
  have h4 : (m + 2 * A) * u < m + 2 * A := by nlinarith
  have h3' : 0 ≤ (m + 2 * A) * u' := mul_nonneg (by linarith) hu0'
  have h4' : (m + 2 * A) * u' < m + 2 * A := by nlinarith
  have h5 : 0 ≤ (A + m - e) * u := mul_nonneg (by linarith) hu0
  have h6 : (A + m - e) * u < A + m - e := by nlinarith
  have h5' : 0 ≤ (A + m - e) * u' := mul_nonneg (by linarith) hu0'
  have h6' : (A + m - e) * u' < A + m - e := by nlinarith
  have h7 : 0 ≤ e * u := mul_nonneg he.le hu0
  have h8 : e * u < e := by nlinarith
  have h7' : 0 ≤ e * u' := mul_nonneg he.le hu0'
  have h8' : e * u' < e := by nlinarith
  have hne1 : (m + 2 * A) ≠ 0 := by linarith
  have hne2 : (A + m - e) ≠ 0 := by linarith
  refine ⟨rfl, ?_⟩
  interval_cases j <;> interval_cases j' <;>
    simp only [sPt, Prod.mk.injEq] at h <;> obtain ⟨hx, hy⟩ := h <;>
    first
    | (exact ⟨rfl, mul_left_cancel₀ hA.ne' (by linarith)⟩)
    | (exact ⟨rfl, mul_left_cancel₀ (by linarith : (2 * A) ≠ 0) (by linarith)⟩)
    | (exact ⟨rfl, mul_left_cancel₀ hne1 (by linarith)⟩)
    | (exact ⟨rfl, mul_left_cancel₀ hne2 (by linarith)⟩)
    | (exact ⟨rfl, mul_left_cancel₀ he.ne' (by linarith)⟩)
    | (exfalso; linarith)

/-- The six vertices of the stretched square of level `A`, in the plane `z = 0` of `ℝ³`. -/
noncomputable def sVerts (m e A : ℝ) : Fin 6 → Fin 3 → ℝ :=
  fun j => ![(sRect m e A j).1, (sRect m e A j).2, 0]

lemma seg_sVerts (m e A : ℝ) (j : Fin 6) (u : ℝ) :
    (polyOf ℝ (sVerts m e A)).seg j u = ![(sPt m e A j u).1, (sPt m e A j u).2, 0] := by
  funext i
  fin_cases j <;> fin_cases i <;>
    simp [Polygon.seg, polyOf, Polygon.next, sVerts, sRect, sPt, finRotate_succ_apply] <;> ring

lemma sPt_eq_of_seg {m e A A' : ℝ} {j j' : Fin 6} {u u' : ℝ}
    (h : (polyOf ℝ (sVerts m e A)).seg j u = (polyOf ℝ (sVerts m e A')).seg j' u') :
    sPt m e A j u = sPt m e A' j' u' := by
  rw [seg_sVerts, seg_sVerts] at h
  exact Prod.ext (congrFun h 0) (congrFun h 1)

lemma pieceInjective_sVerts {m e A : ℝ} (hm : 0 ≤ m) (he : 0 < e) (heA : e < A) :
    (polyOf ℝ (sVerts m e A)).PieceInjective := by
  intro i j u u' hu hu' h
  obtain ⟨-, hij, huu⟩ := sPt_injective hm he heA heA i.isLt j.isLt hu hu' (sPt_eq_of_seg h)
  exact ⟨Fin.ext hij, huu⟩

/-- **The link of stretched squares** at the distinct levels `A i`. -/
noncomputable def sLink {k : ℕ} (A : Fin k → ℝ) (hA : Function.Injective A) {m e : ℝ}
    (hm : 0 ≤ m) (he : 0 < e) (heA : ∀ i, e < A i) : PolygonalLink ℝ (Fin 3 → ℝ) :=
  PolygonalLink.ofPieceInjective k (fun i => polyOf ℝ (sVerts m e (A i)))
    (fun a b i j u u' hu hu' h =>
      hA (sPt_injective hm he (heA a) (heA b) i.isLt j.isLt hu hu' (sPt_eq_of_seg h)).1)
    (fun i => pieceInjective_sVerts hm he (heA i))

@[simp] lemma sLink_k {k : ℕ} (A : Fin k → ℝ) (hA : Function.Injective A) {m e : ℝ}
    (hm : 0 ≤ m) (he : 0 < e) (heA : ∀ i, e < A i) : (sLink A hA hm he heA).k = k := rfl

lemma sLink_comp {k : ℕ} (A : Fin k → ℝ) (hA : Function.Injective A) {m e : ℝ}
    (hm : 0 ≤ m) (he : 0 < e) (heA : ∀ i, e < A i) (i : Fin k) :
    (sLink A hA hm he heA).comp i = polyOf ℝ (sVerts m e (A i)) := rfl

end GeomBraid

end QOU.MathlibExt.PL
