import QOU.Transcendental.BraidKnotOctonion.UnknotReal
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 13 of 13: `rect_deltaEquiv_unknot`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 rect_deltaEquiv_unknot
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set

theorem rect_deltaEquiv_unknot {x0 x1 y0 y1 : ℝ} (hx : x0 < x1) (hy : y0 < y1)
    (hs : (Polygon.ofList ℝ [![x1, y0, 0], ![x1, y1, 0], ![x0, y1, 0], ![x0, y0, 0]]
      (by simp)).IsSimple) :
    DeltaEquiv (PolygonalLink.single _ hs) unknot := by
  set A : R3 := ![x1, y0, 0]
  set B : R3 := ![x1, y1, 0]
  set C : R3 := ![x0, y1, 0]
  set D : R3 := ![x0, y0, 0]
  have et : tri A B C = Polygon.ofList ℝ [A, B, C] (by simp) :=
    Polygon.ext' rfl fun i => by fin_cases i <;> rfl
  have e : (tri A B C).subdivideLast D = Polygon.ofList ℝ [A, B, C, D] (by simp) := by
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
  · simp [det01, det01R, A, B, C]; nlinarith
  · simp [A, B, C]; linarith

end QOU.MathlibExt.PL
