/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMoveVertex
import BraidKnotOctonion.Topology.PL.TriangleParam

set_option autoImplicit false

/-!
# Dropping a run of vertices that lies in one horizontal plane

A component of a polygonal link in `ℝ³` ends with a run of vertices `y₀, h₁, …, h_r` in the plane
`z = H`, `H = ±D`, `D > 0`, and starts at a vertex `x` in the plane `z = 0` with `x 0 = M`. Suppose
every other point of the link lies in the plane `z = 0`, in the plane `z = H`, in the wall
`y = -a`, or in the box `x ≤ M - 1`, `|z| ≤ 1`; the run lies on the side `y ≥ -a` of the wall and
less than `D` to the left of `M`, and `x` lies strictly on that side. Then the run `h₁, …, h_r` can
be deleted one vertex at a time by Δ-moves: each triangle `y, x, c` of the fan from `x` meets
`z = 0` only in `x`, meets `z = H` and the wall only in its edge `[y, c]`, and misses the box,
since a point of the triangle at height `|z| ≤ 1` is within `1` of the apex in the first
coordinate.

## What is a THEOREM here

* `pathCarrier_append_cons`, `pathCarrier_subset_of_convex` — paths through a list.
* `fan_hull_subset` — the fan triangle meets the three sets only in its two edges at `c`.
* `PolygonalLink.reaches_dropFan` — **the run can be deleted.**

Segments and convex hulls in `ℝ³`, linear arithmetic only; no limit.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

section Paths

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

lemma pathCarrier_append_cons (l r : List E) (y : E) :
    pathCarrier 𝕜 (l ++ y :: r) = pathCarrier 𝕜 (l ++ [y]) ∪ pathCarrier 𝕜 (y :: r) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    cases l with
    | nil =>
      cases r with
      | nil => simp
      | cons b r => simp
    | cons b l =>
      simp only [List.cons_append, pathCarrier_cons_cons] at ih ⊢
      rw [ih, union_assoc]

lemma pathCarrier_subset_of_convex {C : Set E} (hC : Convex 𝕜 C) :
    ∀ l : List E, (∀ p ∈ l, p ∈ C) → pathCarrier 𝕜 l ⊆ C
  | [], _ => by simp
  | [_], _ => by simp
  | x :: y :: t, h => by
    rw [pathCarrier_cons_cons]
    refine union_subset (hC.segment_subset (h x (by simp)) (h y (by simp))) ?_
    exact pathCarrier_subset_of_convex hC (y :: t) fun p hp => h p (List.mem_cons_of_mem _ hp)

end Paths

local notation "E3" => Fin 3 → ℝ

/-- The plane `z = 0`, the plane `z = H`, the wall `y = -a`, and the box `x ≤ M - 1`, `|z| ≤ 1`. -/
def fanSets (H a M : ℝ) : Set E3 :=
  {p | p 2 = 0} ∪ {p | p 2 = H} ∪ {p | p 1 = -a} ∪ {p | p 0 ≤ M - 1 ∧ -1 ≤ p 2 ∧ p 2 ≤ 1}

/-- **The fan triangle.** The apex `x` is at `z = 0`, `x 0 = M`, `x 1 > -a`; the edge `[y, c]` is at
height `H = ±D`, on the side `y ≥ -a` of the wall and less than `D` to the left of `M`. -/
theorem fan_hull_subset {H D a M : ℝ} (hD : 0 < D) (hHD : H = D ∨ H = -D) {x y c : E3}
    (hy : y 2 = H) (hc : c 2 = H) (hx : x 2 = 0) (hx0 : x 0 = M) (hya : -a ≤ y 1)
    (hca : -a ≤ c 1) (hxa : -a < x 1) (hy0 : M - D < y 0) (hc0 : M - D < c 0) {S : Set E3}
    (hS : S ⊆ fanSets H a M) :
    convexHull ℝ {y, x, c} ∩ S ⊆ segment ℝ y c ∪ segment ℝ c x := by
  have hH : H ≠ 0 := by rcases hHD with rfl | rfl <;> [exact hD.ne'; exact neg_ne_zero.2 hD.ne']
  rintro z ⟨hz, hzS⟩
  obtain ⟨⟨s, u⟩, ⟨hs, hu, hsu⟩, rfl⟩ := convexHull_triple_subset_image (𝕜 := ℝ) y x c hz
  have h2 : triPt y x c (s, u) 2 = H - s * H := by
    simp only [triPt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, hy, hc, hx]; ring
  have h1 : triPt y x c (s, u) 1 = y 1 + s * (x 1 - y 1) + u * (c 1 - y 1) := by
    simp only [triPt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  have h0 : triPt y x c (s, u) 0 = y 0 + s * (M - y 0) + u * (c 0 - y 0) := by
    simp only [triPt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, hx0]
  have hyc : s = 0 → triPt y x c (s, u) ∈ segment ℝ y c := by
    rintro rfl
    rw [segment_eq_image']
    exact ⟨u, ⟨hu, by linarith⟩, by simp [triPt]⟩
  have hapex : s = 1 → triPt y x c (s, u) ∈ segment ℝ c x := by
    intro hs1
    have hu0 : u = 0 := by linarith
    subst hs1 hu0
    convert right_mem_segment ℝ c x using 1
    simp [triPt]
  have hsH : s * H = 0 → s = 0 := fun h => by
    rcases mul_eq_zero.mp h with h | h
    · exact h
    · exact absurd h hH
  rcases hS hzS with ((h0' | hH') | hw) | hbox
  · -- `z = 0`: the apex
    have h0'' : triPt y x c (s, u) 2 = 0 := h0'
    rw [h2] at h0''
    have : (1 - s) * H = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inr (hapex (by linarith))
    · exact absurd h hH
  · -- `z = H`: the edge `[y, c]`
    have hH'' : triPt y x c (s, u) 2 = H := hH'
    rw [h2] at hH''
    exact Or.inl (hyc (hsH (by linarith)))
  · -- the wall: again the edge `[y, c]`
    left
    refine hyc ?_
    have hw' : triPt y x c (s, u) 1 = -a := hw
    rw [h1] at hw'
    have : s * (x 1 + a) ≤ 0 := by nlinarith
    have hpos : 0 < x 1 + a := by linarith
    nlinarith
  · -- the box: empty
    exfalso
    obtain ⟨hb0, hb1, hb2⟩ := hbox
    rw [h0] at hb0
    rw [h2] at hb1 hb2
    have hDs : (1 - s) * D ≤ 1 := by
      rcases hHD with rfl | rfl <;> nlinarith
    have hw1 : 0 ≤ 1 - s - u := by linarith
    have e1 : 0 ≤ (1 - s - u) * (D - (M - y 0)) := mul_nonneg hw1 (by linarith)
    have e2 : 0 ≤ u * (D - (M - c 0)) := mul_nonneg hu (by linarith)
    have hsum : (1 - s - u) * (D - (M - y 0)) + u * (D - (M - c 0)) ≤ 0 := by nlinarith
    have z1 : (1 - s - u) * (D - (M - y 0)) = 0 := by linarith
    have z2 : u * (D - (M - c 0)) = 0 := by linarith
    have hu0 : u = 0 := by
      rcases mul_eq_zero.mp z2 with h | h
      · exact h
      · linarith
    have hs1 : 1 - s - u = 0 := by
      rcases mul_eq_zero.mp z1 with h | h
      · exact h
      · linarith
    subst hu0
    have : s = 1 := by linarith
    subst this
    linarith

namespace PolygonalLink

/-- **Deleting a run of vertices in the plane `z = H`.** -/
theorem reaches_dropFan {H D a M : ℝ} (hD : 0 < D) (hHD : H = D ∨ H = -D) (x y₀ : E3)
    (t : List E3) (ht : t ≠ []) (hx : x 2 = 0) (hx0 : x 0 = M) (hxa : -a < x 1) :
    ∀ (hs : List E3) (L : PolygonalLink ℝ E3) (m : Fin L.k)
      (h : 3 ≤ (x :: (t ++ y₀ :: hs)).length),
      L.comp m = Polygon.ofList ℝ (x :: (t ++ y₀ :: hs)) h →
      (∀ p ∈ y₀ :: hs, p 2 = H ∧ -a ≤ p 1 ∧ M - D < p 0) →
      pathCarrier ℝ (x :: (t ++ [y₀])) ∪ L.rest m ⊆ fanSets H a M →
      L.Reaches m (Polygon.ofList ℝ (x :: (t ++ [y₀]))
        (by have := List.length_pos_of_ne_nil ht; simp; omega)) := by
  intro hs
  induction hs using List.reverseRecOn with
  | nil =>
    intro L m h hm _ _
    have := Reaches.refl L m
    rw [hm] at this
    exact this
  | append_singleton hs' c ih =>
    intro L m h hm hall hbase
    obtain ⟨init, y, hiy⟩ : ∃ init y, y₀ :: hs' = init ++ [y] :=
      ⟨(y₀ :: hs').dropLast, (y₀ :: hs').getLast (by simp),
        (List.dropLast_append_getLast (by simp)).symm⟩
    have e : x :: (t ++ y₀ :: (hs' ++ [c])) = x :: ((t ++ init) ++ [y, c]) := by
      rw [show y₀ :: (hs' ++ [c]) = (y₀ :: hs') ++ [c] from rfl, hiy]; simp
    have hm' : L.comp m = Polygon.ofList ℝ (x :: ((t ++ init) ++ [y, c])) (e ▸ h) := by
      rw [hm]; exact Polygon.ofList_congr _ e
    have hyl : y ∈ y₀ :: hs' := by rw [hiy]; simp
    have hyH := hall y (List.mem_cons.mpr (by
      rcases List.mem_cons.mp hyl with h | h
      · exact Or.inl h
      · exact Or.inr (List.mem_append_left _ h)))
    have hcH := hall c (by simp)
    have hT : convexHull ℝ {y, x, c} ∩ (pathCarrier ℝ (x :: ((t ++ init) ++ [y, c])) ∪ L.rest m) ⊆
        segment ℝ y c ∪ segment ℝ c x := by
      refine fan_hull_subset hD hHD hyH.1 hcH.1 hx hx0 hyH.2.1 hcH.2.1 hxa hyH.2.2 hcH.2.2 ?_
      rw [← e, ← List.cons_append, pathCarrier_append_cons]
      have hZ : pathCarrier ℝ (y₀ :: (hs' ++ [c])) ⊆ {p : E3 | p 2 = H} :=
        pathCarrier_subset_of_convex (fun p hp q hq α β _ _ hab => by
          have hp' : p 2 = H := hp
          have hq' : q 2 = H := hq
          show (α • p + β • q) 2 = H
          simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hp', hq']
          rw [← add_mul, hab, one_mul])
          _ fun p hp => (hall p hp).1
      intro z hz
      rcases hz with (hz | hz) | hz
      · exact hbase (Or.inl (by simpa using hz))
      · exact Or.inl (Or.inl (Or.inr (hZ hz)))
      · exact hbase (Or.inr hz)
    have htI : t ++ init ≠ [] := by simp [ht]
    refine (reaches_drop L m x y c (t ++ init) htI _ hm' hT).trans' fun L' m' h' r' => ?_
    have e' : x :: ((t ++ init) ++ [y]) = x :: (t ++ y₀ :: hs') := by
      rw [List.append_assoc, ← hiy]
    exact ih L' m' (by have := List.length_pos_of_ne_nil ht; simp; omega)
      (h'.trans (Polygon.ofList_congr _ e')) (fun p hp => hall p (by
      rcases List.mem_cons.mp hp with h | h
      · exact List.mem_cons.mpr (Or.inl h)
      · exact List.mem_cons.mpr (Or.inr (List.mem_append_left _ h)))) (r' ▸ hbase)

end PolygonalLink

section Lists

variable {α : Type*}

/-- A rotated list, cut at two places. -/
lemma rotate_split (l : List α) {T R : ℕ} (hTR : T < R) (hR : R < l.length) :
    l.rotate R = l[R] :: ((l.drop (R + 1) ++ l.take T) ++
      l[T] :: (l.take R).drop (T + 1)) := by
  have hT : T < (l.take R).length := by simp; omega
  have e1 : l.take R = l.take T ++ (l.take R).drop T := by
    conv_lhs => rw [← List.take_append_drop T (l.take R)]
    rw [List.take_take, min_eq_left hTR.le]
  have e2 : (l.take R).drop T = l[T] :: (l.take R).drop (T + 1) := by
    rw [List.drop_eq_getElem_cons hT, List.getElem_take]
  have e3 : l.drop R = l[R] :: l.drop (R + 1) := List.drop_eq_getElem_cons hR
  rw [List.rotate_eq_drop_append_take hR.le]
  conv_lhs => rw [e1, e2]
  rw [e3]
  simp only [List.cons_append, List.append_assoc]

lemma take_cons_append_cons (x y : α) (t hs : List α) :
    (x :: (t ++ y :: hs)).take (t.length + 2) = x :: (t ++ [y]) := by
  simp [List.take_append]

end Lists

end QOU.MathlibExt.PL
