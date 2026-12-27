/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Flat
import BraidKnotOctonion.Topology.PL.LinkDiagram.Subdivide
import BraidKnotOctonion.Topology.PL.LinkDiagram.PlaneCrossing

set_option autoImplicit false

/-!
# The crossings of a regular projection

For a link with a regular projection the **double points** are the points of the plane with two preimages
(`PolygonalLink.doublePoints`). The two edges over a double point cross (`IsRegularProj.crosses`), and there are finitely
many of them (`IsRegularProj.finite_doublePoints`).

If the edges near the crossings are short (`Fine`), the link is a lift of a shadow whose crossings are the double
points (`exists_shadow`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv MathlibExt.LinkDiagram

namespace PolygonalLink

variable (L : PolygonalLink ℝ (Fin 3 → ℝ))

/-- The edge from the vertex `p`. -/
def seg (p : L.Vtx) : Set (Fin 3 → ℝ) := segment ℝ (L.vert p) (L.vert (L.succ p))

/-- **The double points** of the projection. -/
def doublePoints : Set (ℝ × ℝ) := {z | ∃ x ∈ L.carrier, ∃ y ∈ L.carrier, x ≠ y ∧ pr x = z ∧ pr y = z}

/-- The place of the vertex `p` in the plane. -/
noncomputable def pt (p : L.Vtx) : ℝ × ℝ := pr (L.vert p)

/-- The hull of the ends of two edges in the plane. -/
def hull₂ (p q : L.Vtx) : Set (ℝ × ℝ) := convexHull ℝ {L.pt p, L.pt (L.succ p), L.pt q, L.pt (L.succ q)}

variable {L}

lemma seg_sub (p : L.Vtx) : L.seg p ⊆ L.carrier := seg_subset p

lemma left_mem (p : L.Vtx) : L.vert p ∈ L.seg p := left_mem_segment ℝ _ _
lemma right_mem (p : L.Vtx) : L.vert (L.succ p) ∈ L.seg p := right_mem_segment ℝ _ _

lemma exists_seg {x : Fin 3 → ℝ} (hx : x ∈ L.carrier) : ∃ p, x ∈ L.seg p := by
  obtain ⟨e, ⟨i, j, rfl⟩, h⟩ := mem_carrier.1 hx
  exact ⟨⟨i, j⟩, h⟩

/-- A polygon has at least three vertices. -/
lemma succ_succ_ne (p : L.Vtx) : L.succ (L.succ p) ≠ p := fun h => by
  obtain ⟨i, j⟩ := p
  have h' : L.succ^[2] ⟨i, j⟩ = ⟨i, j⟩ := h
  rw [succ_iterate] at h'
  have := ((L.comp i).iterate_next_eq_self 2 j).1 (by simpa using h')
  have h2 := (L.comp i).two_le
  have := Nat.le_of_dvd (by norm_num) this
  omega

/-- Two different edges have at most one common point. -/
lemma seg_unique {p q : L.Vtx} (hpq : p ≠ q) {x y : Fin 3 → ℝ} (h1 : x ∈ L.seg p) (h2 : x ∈ L.seg q)
    (h3 : y ∈ L.seg p) (h4 : y ∈ L.seg q) : x = y := by
  rcases seg_meet hpq h1 h2 with ⟨e1, e2⟩ | ⟨e1, e2⟩ <;> rcases seg_meet hpq h3 h4 with ⟨e3, e4⟩ | ⟨e3, e4⟩
  · rw [e2, e4]
  · exact absurd (by rw [← e1, ← e3]) (succ_succ_ne p)
  · exact absurd (by rw [← e3, ← e1]) (succ_succ_ne p)
  · rw [e2, e4]

namespace IsRegularProj

variable (hL : L.IsRegularProj)
include hL

lemma two {x y z : Fin 3 → ℝ} (hx : x ∈ L.carrier) (hy : y ∈ L.carrier) (hz : z ∈ L.carrier) (hxy : x ≠ y)
    (h1 : pr x = pr y) (h2 : pr z = pr x) : z = x ∨ z = y := by
  rcases hL.1 x hx y hy z hz h1 h2.symm with h | h | h
  exacts [absurd h hxy, Or.inl h.symm, Or.inr h.symm]

lemma vtx {x : Fin 3 → ℝ} (hx : x ∈ L.carrier) (p : L.Vtx) (h : pr x = L.pt p) : x = L.vert p := hL.2 p.1 p.2 x hx h

lemma pt_ne (p : L.Vtx) : L.pt p ≠ L.pt (L.succ p) := fun h =>
  vert_ne p (hL.vtx (seg_sub p (left_mem p)) _ h)

lemma inj {p : L.Vtx} {x y : Fin 3 → ℝ} (hx : x ∈ L.seg p) (hy : y ∈ L.seg p) (h : pr x = pr y) : x = y :=
  eq_of_pr_eq_of_mem_segment (hL.pt_ne p) hx hy h

/-- A vertex does not lie over a double point. -/
lemma ne_vert {x y : Fin 3 → ℝ} (hx : x ∈ L.carrier) (hy : y ∈ L.carrier) (hxy : x ≠ y) (h : pr x = pr y) (p : L.Vtx) :
    pr x ≠ L.pt p := fun e => hxy ((hL.vtx hx p e).trans (hL.vtx hy p (h.symm.trans e)).symm)

/-- A point over a double point lies on one edge only. -/
lemma seg_eq {x y : Fin 3 → ℝ} (hy : y ∈ L.carrier) (hxy : x ≠ y) (h : pr x = pr y) {p q : L.Vtx} (hp : x ∈ L.seg p)
    (hq : x ∈ L.seg q) : p = q := by
  by_contra hpq
  rcases seg_meet hpq hp hq with ⟨-, e⟩ | ⟨-, e⟩
  · exact hL.ne_vert (seg_sub p hp) hy hxy h q (congrArg pr e)
  · exact hL.ne_vert (seg_sub p hp) hy hxy h p (congrArg pr e)

/-- **The two edges over a double point cross.** -/
theorem crosses {x y : Fin 3 → ℝ} {p q : L.Vtx} (hx : x ∈ L.seg p) (hy : y ∈ L.seg q) (hxy : x ≠ y) (h : pr x = pr y) :
    PlaneCrosses (L.pt p) (L.pt (L.succ p)) (L.pt q) (L.pt (L.succ q)) ∨
      PlaneCrosses (L.pt q) (L.pt (L.succ q)) (L.pt p) (L.pt (L.succ p)) := by
  have hpq : p ≠ q := by rintro rfl; exact hxy (hL.inj hx hy h)
  have hv := hL.ne_vert (seg_sub p hx) (seg_sub q hy) hxy h
  have h2 : pr x ∈ segment ℝ (L.pt q) (L.pt (L.succ q)) := h ▸ pr_mem_segment hy
  rcases crosses_or_overlap (hL.pt_ne p) (hL.pt_ne q) (pr_mem_segment hx) h2 (hv _) (hv _) (hv _) (hv _) with
    h | h | ⟨u, v, huv, u1, u2, v1, v2, u3, v3⟩
  · exact Or.inl h
  · exact Or.inr h
  exfalso
  -- an end that lies on both edges in the plane is a common point in space
  have key : ∀ u, u ∈ segment ℝ (L.pt p) (L.pt (L.succ p)) → u ∈ segment ℝ (L.pt q) (L.pt (L.succ q)) →
      (∃ r, u = L.pt r) → ∃ z, z ∈ L.seg p ∧ z ∈ L.seg q ∧ pr z = u := by
    rintro u h1 h2 ⟨r, hr⟩
    obtain ⟨z, hz, e⟩ := exists_pr h1
    obtain ⟨z', hz', e'⟩ := exists_pr h2
    have e1 := hL.vtx (seg_sub p hz) r (e.trans hr)
    have e2 := hL.vtx (seg_sub q hz') r (e'.trans hr)
    refine ⟨z, hz, ?_, e⟩
    rw [e1, ← e2]; exact hz'
  have ends : ∀ u, (u = L.pt p ∨ u = L.pt (L.succ p) ∨ u = L.pt q ∨ u = L.pt (L.succ q)) → ∃ r, u = L.pt r := by
    rintro u (h | h | h | h)
    exacts [⟨_, h⟩, ⟨_, h⟩, ⟨_, h⟩, ⟨_, h⟩]
  obtain ⟨z, z1, z2, z3⟩ := key u u1 u2 (ends u u3)
  obtain ⟨z', z1', z2', z3'⟩ := key v v1 v2 (ends v v3)
  exact huv (by rw [← z3, ← z3', seg_unique hpq z1 z2 z1' z2'])

/-- **There are finitely many double points.** -/
theorem finite_doublePoints : L.doublePoints.Finite := by
  have : L.doublePoints ⊆ ⋃ p : L.Vtx, ⋃ q : L.Vtx, {z | ∃ x ∈ L.seg p, ∃ y ∈ L.seg q, x ≠ y ∧ pr x = z ∧ pr y = z} := by
    rintro z ⟨x, hx, y, hy, hxy, h1, h2⟩
    obtain ⟨p, hp⟩ := exists_seg hx
    obtain ⟨q, hq⟩ := exists_seg hy
    exact mem_iUnion.2 ⟨p, mem_iUnion.2 ⟨q, x, hp, y, hq, hxy, h1, h2⟩⟩
  refine (finite_iUnion fun p => finite_iUnion fun q => Set.Subsingleton.finite ?_).subset this
  rintro z ⟨x, hx, y, hy, hxy, h1, h2⟩ z' ⟨x', hx', y', hy', -, h1', h2'⟩
  -- a point of the edge of `p` on the line of the edge of `q`
  have hs : side (L.pt q) (L.pt (L.succ q)) (L.pt p) ≠ side (L.pt q) (L.pt (L.succ q)) (L.pt (L.succ p)) := by
    rcases hL.crosses hx hy hxy (h1.trans h2.symm) with h | h
    · exact (h.hb.trans h.ha).ne'
    · exact (h.hc.trans h.hd).ne
  obtain ⟨s, t, -, -, hst, e⟩ := pr_mem_segment hx
  obtain ⟨s', t', -, -, hst', e'⟩ := pr_mem_segment hx'
  have k1 := side_of_mem (pr_mem_segment hy)
  have k2 := side_of_mem (pr_mem_segment hy')
  change side (L.pt q) (L.pt (L.succ q)) _ = 0 at k1 k2
  change s • L.pt p + t • L.pt (L.succ p) = _ at e
  change s' • L.pt p + t' • L.pt (L.succ p) = _ at e'
  rw [h2, ← h1, ← e, side_add_smul _ _ _ _ hst] at k1
  rw [h2', ← h1', ← e', side_add_smul _ _ _ _ hst'] at k2
  obtain rfl : s = 1 - t := by linarith
  obtain rfl : s' = 1 - t' := by linarith
  have : (t - t') * (side (L.pt q) (L.pt (L.succ q)) (L.pt p) - side (L.pt q) (L.pt (L.succ q)) (L.pt (L.succ p))) = 0 := by
    linear_combination k2 - k1
  have ht : t = t' := sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right (sub_ne_zero.2 hs))
  rw [← h1, ← h1', ← e, ← e', ht]

end IsRegularProj

/-! ## Short edges at the crossings -/

variable (L) in
/-- **The edges at the crossings are short.** -/
structure Fine : Prop where
  reg : L.IsRegularProj
  height : ∀ p q x y, x ∈ L.seg p → y ∈ L.seg q → pr x = pr y → x 2 < y 2 →
    Shadow.Under (L.vert p 2) (L.vert (L.succ p) 2) (L.vert q 2) (L.vert (L.succ q) 2)
  clean : ∀ p q x y, x ∈ L.seg p → y ∈ L.seg q → pr x = pr y → x ≠ y → ∀ v, v ≠ p → v ≠ q → ∀ z ∈ L.hull₂ p q,
    z ∈ segment ℝ (L.pt v) (L.pt (L.succ v)) → z = L.pt p ∨ z = L.pt (L.succ p) ∨ z = L.pt q ∨ z = L.pt (L.succ q)
  apart : ∀ p q x y p' q' x' y', x ∈ L.seg p → y ∈ L.seg q → pr x = pr y → x ≠ y → x' ∈ L.seg p' → y' ∈ L.seg q' →
    pr x' = pr y' → x' ≠ y' → pr x ≠ pr x' → Disjoint (L.hull₂ p q) (L.hull₂ p' q')

/-- **A link with short edges at the crossings is a lift of a shadow** on its own vertices, whose crossings are the double points. -/
theorem Fine.exists_shadow_vert (h : L.Fine) [Fintype L.doublePoints] [DecidableEq L.doublePoints] :
    ∃ (D : Shadow L.Vtx L.doublePoints) (ε : L.doublePoints → Bool),
      D.Fits Finset.univ ε (fun p => L.vert p 2) ∧ D.IsLift Finset.univ (fun p => L.vert p 2) L ∧ D.r = L.pt ∧ D.σ = L.succ ∧
      ∀ x, x.1 ∈ segment ℝ (D.r (D.a x)) (D.r (D.σ (D.a x))) ∧ x.1 ∈ segment ℝ (D.r (D.c x)) (D.r (D.σ (D.c x))) := by
  have hL := h.reg
  have key : ∀ z : L.doublePoints, ∃ p q x y, x ∈ L.seg p ∧ y ∈ L.seg q ∧ x ≠ y ∧ pr x = z.1 ∧ pr y = z.1 ∧
      PlaneCrosses (L.pt p) (L.pt (L.succ p)) (L.pt q) (L.pt (L.succ q)) := by
    rintro ⟨z, x, hx, y, hy, hxy, h1, h2⟩
    obtain ⟨p, hp⟩ := exists_seg hx
    obtain ⟨q, hq⟩ := exists_seg hy
    rcases hL.crosses hp hq hxy (h1.trans h2.symm) with h' | h'
    · exact ⟨p, q, x, y, hp, hq, hxy, h1, h2, h'⟩
    · exact ⟨q, p, y, x, hq, hp, hxy.symm, h2, h1, h'⟩
  choose a key using key
  choose c key using key
  choose x key using key
  choose y key using key
  choose ha hc hxy hx hy hcr using key
  let D : Shadow L.Vtx L.doublePoints :=
    { r := L.pt
      σ := L.succ
      a := a
      c := c
      ne := hL.pt_ne
      cross := hcr
      meet := fun v w hvw hp z h1 h2 => by
        obtain ⟨x', hx', rfl⟩ := exists_pr h1
        obtain ⟨y', hy', e⟩ := exists_pr h2
        by_cases hxy' : x' = y'
        · subst hxy'
          rcases seg_meet hvw hx' hy' with ⟨e1, e2⟩ | ⟨e1, e2⟩
          · exact Or.inl ⟨e1, congrArg pr e2⟩
          · exact Or.inr ⟨e1, congrArg pr e2⟩
        · exfalso
          obtain ⟨d, hdx⟩ : ∃ d : L.doublePoints, d.1 = pr x' :=
            ⟨⟨pr x', x', seg_sub v hx', y', seg_sub w hy', hxy', rfl, e⟩, rfl⟩
          have hyx : y d ≠ x d := (hxy d).symm
          have hxyd : pr (x d) = pr (y d) := (hx d).trans (hy d).symm
          have hd := hp d
          have m1 := hL.two (seg_sub _ (ha d)) (seg_sub _ (hc d)) (seg_sub v hx') (hxy d) hxyd (hdx.symm.trans (hx d).symm)
          have m2 := hL.two (seg_sub _ (ha d)) (seg_sub _ (hc d)) (seg_sub w hy') (hxy d) hxyd
            (e.trans (hdx.symm.trans (hx d).symm))
          rcases m1 with rfl | rfl <;> rcases m2 with rfl | rfl
          · exact hxy' rfl
          · exact hd.1 ⟨hL.seg_eq (seg_sub _ (hc d)) (hxy d) hxyd hx' (ha d),
              hL.seg_eq (seg_sub _ (ha d)) hyx hxyd.symm hy' (hc d)⟩
          · exact hd.2 ⟨hL.seg_eq (seg_sub _ (ha d)) hyx hxyd.symm hx' (hc d),
              hL.seg_eq (seg_sub _ (hc d)) (hxy d) hxyd hy' (ha d)⟩
          · exact hxy' rfl
      clean := fun d v h1 h2 z hz hz' =>
        h.clean _ _ _ _ (ha d) (hc d) ((hx d).trans (hy d).symm) (hxy d) v h1 h2 z hz hz'
      apart := fun d d' hd => h.apart _ _ _ _ _ _ _ _ (ha d) (hc d) ((hx d).trans (hy d).symm) (hxy d) (ha d') (hc d')
        ((hx d').trans (hy d').symm) (hxy d') fun e => hd (Subtype.ext ((hx d).symm.trans (e.trans (hx d')))) }
  have hnext : D.next Finset.univ = L.succ := by
    ext1 v
    rcases D.next_cases Finset.univ v with ⟨h, -⟩ | ⟨x, hx, -⟩
    · exact h
    · exact absurd (Finset.mem_univ x) hx
  refine ⟨D, fun d => decide (y d 2 < x d 2), fun d _ => ⟨fun e => ?_, fun e => ?_⟩, ?_, rfl, rfl, fun d => ?_⟩
  · exact h.height _ _ _ _ (hc d) (ha d) ((hy d).trans (hx d).symm) (of_decide_eq_true e)
  · have h1 : x d 2 ≠ y d 2 := fun e => hxy d (by
      rw [← above_pr (x d), ← above_pr (y d), hx d, hy d, e])
    exact h.height _ _ _ _ (ha d) (hc d) ((hx d).trans (hy d).symm)
      (lt_of_le_of_ne (not_lt.1 (of_decide_eq_false e)) h1)
  · have e : ∀ p, D.lift (fun p => L.vert p 2) p = L.vert p := fun p => above_pr _
    unfold Shadow.IsLift
    rw [hnext, dedges_eq_edgeSet]
    congr 1
    · funext p; exact (e p).symm
    · funext p; exact (e _).symm
  · exact ⟨hx d ▸ pr_mem_segment (ha d), hy d ▸ pr_mem_segment (hc d)⟩

/-- **A link with short edges at the crossings is a lift of a shadow** whose crossings are the double points. -/
theorem Fine.exists_shadow (h : L.Fine) [Fintype L.doublePoints] [DecidableEq L.doublePoints] :
    ∃ (D : Shadow L.Vtx L.doublePoints) (ε : L.doublePoints → Bool) (h : L.Vtx → ℝ),
      D.Fits Finset.univ ε h ∧ D.IsLift Finset.univ h L :=
  let ⟨D, ε, h1, h2, _⟩ := h.exists_shadow_vert
  ⟨D, ε, _, h1, h2⟩

end PolygonalLink

end QOU.MathlibExt.PL
