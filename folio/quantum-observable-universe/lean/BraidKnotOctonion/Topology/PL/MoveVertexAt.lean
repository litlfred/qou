/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMoveVertex
import BraidKnotOctonion.Topology.PL.CornerPolygon

set_option autoImplicit false

/-!
# Moving one vertex of a link component, vertex-function form

`PolygonalLink.reaches_moveLast` moves the last vertex of a component given by a vertex list. This
file restates it for `polyOf ℝ V`, `V : Fin (N + 3) → E`, and for any vertex.

* `pathCarrier_ofFn`: the path through `f 0, …, f n` is the union of its `n` edges.
* `polyOf_eq_ofList`, `polyOf_rotFn`, `isSimple_polyOf_rotFn`, `carrier_polyOf_rotFn`: vertex
  functions, vertex lists and re-indexing.
* `PolygonalLink.reaches_polyOf_update`: under the move conditions, the link reaches the component
  with its last vertex replaced by `w`.
* `PolygonalLink.reaches_moveAt`: the same for any vertex `k` (re-index, move, re-index back).

Segments, convex hulls and finite re-indexing in a real vector space; no norm, topology or limit.
Extracted from the `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` chain by the per-theorem
transcendental strangler (bean `qou-tnz4`). Names and namespaces are unchanged.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Fin.CommRing

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] {N : ℕ}

lemma pathCarrier_ofFn {n : ℕ} (f : Fin (n + 1) → E) :
    pathCarrier 𝕜 (List.ofFn f) = ⋃ k : Fin n, segment 𝕜 (f k.castSucc) (f k.succ) := by
  ext z
  simp only [mem_pathCarrier, List.length_ofFn, List.getElem_ofFn, mem_iUnion]
  constructor
  · rintro ⟨i, hi, hz⟩
    exact ⟨⟨i, by omega⟩, hz⟩
  · rintro ⟨k, hz⟩
    exact ⟨k.val, by omega, hz⟩

lemma pathCarrier_path (V : Fin (N + 3) → E) :
    pathCarrier 𝕜 (V 0 :: (midList V ++ [V (iA N)])) = coreSet 𝕜 V := by
  rw [← ofFn_path, pathCarrier_ofFn]
  rfl

lemma polyOf_eq_ofList (V : Fin (N + 3) → E) :
    polyOf 𝕜 V = Polygon.ofList 𝕜 (List.ofFn V) (by simp) :=
  (Polygon.ofList_ofFn (polyOf 𝕜 V)).symm

lemma polyOf_rotFn (V : Fin (N + 3) → E) (c : Fin (N + 3)) :
    polyOf 𝕜 (rotFn V c) = (polyOf 𝕜 V).rotateBy c.val := by
  rw [polyOf_eq_ofList, polyOf_eq_ofList, Polygon.ofList_rotateBy]
  exact Polygon.ofList_congr _ (ofFn_rotFn V c)

lemma isSimple_polyOf_rotFn {V : Fin (N + 3) → E} (h : (polyOf 𝕜 V).IsSimple) (c : Fin (N + 3)) :
    (polyOf 𝕜 (rotFn V c)).IsSimple := by
  rw [polyOf_rotFn]; exact (polyOf 𝕜 V).isSimple_rotateBy h _

lemma carrier_polyOf_rotFn (V : Fin (N + 3) → E) (c : Fin (N + 3)) :
    (polyOf 𝕜 (rotFn V c)).carrier = (polyOf 𝕜 V).carrier := by
  rw [polyOf_rotFn, Polygon.carrier_rotateBy]

namespace PolygonalLink

/-- **Moving the last vertex of a component, vertex-function form.** -/
theorem reaches_polyOf_update [NoZeroSMulDivisors 𝕜 E]
    (L : PolygonalLink 𝕜 E) (m : Fin L.k) (V : Fin (N + 3) → E)
    (hm : L.comp m = polyOf 𝕜 V) {w p q : E}
    (hc : MoveConds 𝕜 (coreSet 𝕜 V ∪ L.rest m) (V (iA N)) (V 0) (V (Fin.last (N + 2))) w p q) :
    L.Reaches m (polyOf 𝕜 (Function.update V (Fin.last (N + 2)) w)) := by
  have hm' : L.comp m = Polygon.ofList 𝕜 (V 0 :: (midList V ++ [V (iA N), V (Fin.last (N + 2))]))
      (by simp) := by
    rw [hm, polyOf_eq_ofList]; exact Polygon.ofList_congr _ (ofFn_split V)
  have hcore := pathCarrier_path (𝕜 := 𝕜) V
  have r := reaches_moveLast L m (V 0) (V (iA N)) (V (Fin.last (N + 2))) w p q (midList V)
    (by simp) hm' hc.hp hc.hq (by rw [hcore]; exact hc.hcut) hc.hwq hc.hwp hc.hwseg
    (by rw [hcore]; exact hc.hins) (by rw [hcore]; exact hc.hdq) (by rw [hcore]; exact hc.hdp)
  set V' := Function.update V (Fin.last (N + 2)) w
  have e : V 0 :: (midList V ++ [V (iA N), w]) = List.ofFn V' := by
    rw [ofFn_split]
    have h0 : V' 0 = V 0 := Function.update_of_ne (by simp [Fin.ext_iff]) _ _
    have hA : V' (iA N) = V (iA N) := Function.update_of_ne iA_ne_last _ _
    have hL : V' (Fin.last (N + 2)) = w := Function.update_self _ _ _
    have hmid : midList V' = midList V := by
      simp only [midList]
      congr 1; funext k
      exact Function.update_of_ne (by simp [Fin.ext_iff]; omega) _ _
    rw [h0, hA, hL, hmid]
  rw [polyOf_eq_ofList]
  exact r.congr e

/-- Re-indexing a component, vertex-function form. -/
theorem reaches_rotFn (L : PolygonalLink 𝕜 E) (m : Fin L.k) (V : Fin (N + 3) → E)
    (hm : L.comp m = polyOf 𝕜 V) (c : Fin (N + 3)) : L.Reaches m (polyOf 𝕜 (rotFn V c)) := by
  have hm' : L.comp m = Polygon.ofList 𝕜 (List.ofFn V) (by simp) := by rw [hm, polyOf_eq_ofList]
  rw [polyOf_eq_ofList]
  exact (reaches_rotate L m _ _ hm' c.val).congr (ofFn_rotFn V c).symm

/-- **Moving vertex `k` of a component.** Re-index so that `k` is last, move it, re-index back.
The conditions are those of `reaches_polyOf_update` for the re-indexed vertex function. -/
theorem reaches_moveAt [NoZeroSMulDivisors 𝕜 E]
    (L : PolygonalLink 𝕜 E) (m : Fin L.k) (V : Fin (N + 3) → E)
    (hm : L.comp m = polyOf 𝕜 V) (k : Fin (N + 3)) {w p q : E}
    (hc : MoveConds 𝕜 (coreSet 𝕜 (rotFn V (k + 1)) ∪ L.rest m) (rotFn V (k + 1) (iA N))
      (rotFn V (k + 1) 0) (rotFn V (k + 1) (Fin.last (N + 2))) w p q) :
    L.Reaches m (polyOf 𝕜 (Function.update V k w)) := by
  refine (reaches_rotFn L m V hm (k + 1)).trans' fun L1 m1 h1 r1 => ?_
  refine (reaches_polyOf_update L1 m1 _ h1 (r1 ▸ hc)).trans' fun L2 m2 h2 _ => ?_
  rw [update_rotFn] at h2
  have := reaches_rotFn L2 m2 _ h2 (-(k + 1))
  rwa [rotFn_rotFn_neg] at this

end PolygonalLink

end QOU.MathlibExt.PL
