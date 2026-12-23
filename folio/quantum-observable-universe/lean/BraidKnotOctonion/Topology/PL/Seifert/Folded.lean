/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Surface
import BraidKnotOctonion.Topology.PL.Seifert.PlanePaths
import BraidKnotOctonion.Topology.PL.LinkDiagram.Lift

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The triangles of a Seifert surface over the plane

Let the vertices of a Seifert surface be in general position over the plane (`Generic`): no three of their images are collinear, and no three
segments between disjoint pairs of images have a common point. Each triangle is then the graph of an affine function `z T` over a
triangle `R T` of the plane.

* `z_ne`: over a point inside `R T'` and in the closure of `R T` the two triangles have different heights.
* `exists_edge`: where two triangles have the same height, they have a common vertex or a common edge.
* `eq_of_three`: a point off the vertices lies on at most two of the segments.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L)

/-- The image of a vertex in the plane. -/
noncomputable def P (v : S.V) : ℝ × ℝ := pr (S.pos v)

/-- **The vertices are in general position over the plane**, and two triangles have not the same three vertices. -/
structure Generic : Prop where
  apart : ∀ T T', T ≠ T' → ∃ k, ∀ l, S.tri T' l ≠ S.tri T k
  coll : ∀ a b c, a ≠ b → a ≠ c → b ≠ c → side (S.P a) (S.P b) (S.P c) ≠ 0
  triple : ∀ a b c d e f : S.V, [a, b, c, d, e, f].Nodup → ∀ x, x ∈ segment ℝ (S.P a) (S.P b) →
    x ∈ segment ℝ (S.P c) (S.P d) → x ∉ segment ℝ (S.P e) (S.P f)

/-- Twice the signed area. -/
noncomputable def ar (T : S.T) : ℝ := side (S.P (S.tri T 0)) (S.P (S.tri T 1)) (S.P (S.tri T 2))

/-- The barycentric coordinate of `p` at the corner `k`. -/
noncomputable def bary (T : S.T) (k : Fin 3) (p : ℝ × ℝ) : ℝ := side (S.P (S.tri T (k + 1))) (S.P (S.tri T (k + 2))) p / S.ar T

/-- The open triangle in the plane. -/
def Rg (T : S.T) : Set (ℝ × ℝ) := {p | ∀ k, 0 < S.bary T k p}

/-- The closed triangle in the plane. -/
def Rc (T : S.T) : Set (ℝ × ℝ) := {p | ∀ k, 0 ≤ S.bary T k p}

/-- The height of the triangle. -/
noncomputable def ht (T : S.T) (p : ℝ × ℝ) : ℝ := ∑ k, S.bary T k p * S.pos (S.tri T k) 2

/-- The weights of the point of the triangle over `p`. -/
noncomputable def wt (T : S.T) (p : ℝ × ℝ) (v : S.V) : ℝ := ∑ k, if S.tri T k = v then S.bary T k p else 0

variable {S}

lemma ar_eq (T : S.T) (k : Fin 3) : side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) (S.P (S.tri T (k + 2))) = S.ar T := by
  fin_cases k <;> simp only [ar, Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk, zero_add, Fin.isValue] <;>
    simp only [Fin.reduceAdd, Fin.isValue, side] <;> ring

lemma wt_tri (T : S.T) (p : ℝ × ℝ) (k : Fin 3) : S.wt T p (S.tri T k) = S.bary T k p := by
  unfold wt
  rw [Finset.sum_eq_single k (fun j _ hj => if_neg fun e => hj (S.tri_injective T e)) (fun h => absurd (Finset.mem_univ k) h), if_pos rfl]

lemma wt_of_notMem {T : S.T} {p : ℝ × ℝ} {v : S.V} (h : ∀ k, S.tri T k ≠ v) : S.wt T p v = 0 :=
  Finset.sum_eq_zero fun k _ => if_neg (h k)

lemma sum_wt {F : Type*} [AddCommGroup F] [Module ℝ F] (T : S.T) (p : ℝ × ℝ) (f : S.V → F) :
    ∑ v, S.wt T p v • f v = ∑ k, S.bary T k p • f (S.tri T k) := by
  simp only [wt, Finset.sum_smul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp only [ite_smul, zero_smul]
  rw [Finset.sum_ite_eq, if_pos (Finset.mem_univ _)]

lemma isOpen_bary (T : S.T) (k : Fin 3) : IsOpen {p | 0 < S.bary T k p} := by
  unfold bary side; exact isOpen_lt (by fun_prop) (by fun_prop)

lemma isOpen_ht_lt (T T' : S.T) : IsOpen {p | S.ht T p < S.ht T' p} := by
  unfold ht bary side; exact isOpen_lt (by fun_prop) (by fun_prop)

lemma isOpen_ht_gt (T : S.T) (z : ℝ) : IsOpen {p | z < S.ht T p} := by
  unfold ht bary side; exact isOpen_lt (by fun_prop) (by fun_prop)

lemma isOpen_ht_lt' (T : S.T) (z : ℝ) : IsOpen {p | S.ht T p < z} := by
  unfold ht bary side; exact isOpen_lt (by fun_prop) (by fun_prop)

lemma isOpen_Rg (T : S.T) : IsOpen (S.Rg T) := by
  rw [Rg, setOf_forall]; exact isOpen_iInter_of_finite (isOpen_bary T)

lemma isClosed_Rc (T : S.T) : IsClosed (S.Rc T) := by
  rw [Rc, setOf_forall]; unfold bary side; exact isClosed_iInter fun k => isClosed_le (by fun_prop) (by fun_prop)

lemma bary_affine (T : S.T) (k : Fin 3) (p q : ℝ × ℝ) {s t : ℝ} (h : s + t = 1) :
    S.bary T k (s • p + t • q) = s * S.bary T k p + t * S.bary T k q := by
  obtain rfl : s = 1 - t := by linarith
  simp only [bary, side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

lemma ht_affine (T : S.T) (p q : ℝ × ℝ) {s t : ℝ} (h : s + t = 1) :
    S.ht T (s • p + t • q) = s * S.ht T p + t * S.ht T q := by
  simp only [ht, bary_affine T _ p q h, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun k _ => by ring

lemma convex_Rg (T : S.T) : Convex ℝ (S.Rg T) := fun p hp q hq s t hs ht h k => by
  rw [bary_affine T k p q h]
  have h1 := hp k; have h2 := hq k
  rcases hs.eq_or_lt with rfl | hs
  · obtain rfl : t = 1 := by linarith
    linarith
  · nlinarith [mul_pos hs h1, mul_nonneg ht h2.le]

/-- From the closed triangle into the open one. -/
lemma mem_Rg_of_mix {T : S.T} {p q : ℝ × ℝ} (hp : p ∈ S.Rc T) (hq : q ∈ S.Rg T) {s t : ℝ} (hs : 0 ≤ s) (ht : 0 < t) (h : s + t = 1) :
    s • p + t • q ∈ S.Rg T := fun k => by
  rw [bary_affine T k p q h]
  exact add_pos_of_nonneg_of_pos (mul_nonneg hs (hp k)) (mul_pos ht (hq k))

lemma Rg_subset (T : S.T) : S.Rg T ⊆ S.Rc T := fun _ h k => (h k).le

namespace Generic

variable (hS : S.Generic)
include hS

lemma ar_ne (T : S.T) : S.ar T ≠ 0 :=
  hS.coll _ _ _ ((S.tri_injective T).ne (by decide)) ((S.tri_injective T).ne (by decide)) ((S.tri_injective T).ne (by decide))

lemma sum_bary (T : S.T) (p : ℝ × ℝ) : ∑ k, S.bary T k p = 1 := by
  have h := hS.ar_ne T
  simp only [bary, ← Finset.sum_div, Fin.sum_univ_three]
  rw [div_eq_one_iff_eq h]
  simp only [ar, Fin.isValue, zero_add, Fin.reduceAdd, side]; ring

lemma sum_bary_smul (T : S.T) (p : ℝ × ℝ) : ∑ k, S.bary T k p • S.P (S.tri T k) = p := by
  have h := hS.ar_ne T
  have e : ∀ k, S.bary T k p • S.P (S.tri T k) =
      (S.ar T)⁻¹ • (side (S.P (S.tri T (k + 1))) (S.P (S.tri T (k + 2))) p • S.P (S.tri T k)) := fun k => by
    rw [smul_smul, bary, div_eq_inv_mul]
  simp only [e, ← Finset.smul_sum]
  rw [inv_smul_eq_iff₀ h]
  simp only [Fin.sum_univ_three, ar, Fin.isValue, zero_add, Fin.reduceAdd]
  ext <;> simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring

lemma isBaryOn_wt {T : S.T} {p : ℝ × ℝ} (hp : p ∈ S.Rc T) : IsBaryOn (Finset.univ.image (S.tri T)) (S.wt T p) := by
  refine ⟨fun v => Finset.sum_nonneg fun k _ => ?_, ?_, fun v hv => wt_of_notMem fun k e => hv (e ▸ Finset.mem_image_of_mem _ (Finset.mem_univ k))⟩
  · split_ifs; exacts [hp k, le_rfl]
  · have := sum_wt (S := S) T p fun _ => (1 : ℝ)
    simp only [smul_eq_mul, mul_one] at this
    rw [this, hS.sum_bary]

lemma realize_wt (T : S.T) (p : ℝ × ℝ) : realize S.pos (S.wt T p) = above p (S.ht T p) := by
  rw [realize, sum_wt, ← above_pr (∑ k, S.bary T k p • S.pos (S.tri T k))]
  congr 1
  · rw [map_sum]
    exact (Finset.sum_congr rfl fun k _ => map_smul _ _ _).trans (hS.sum_bary_smul T p)

/-- Two triangles with the same height over `p` have the same weights there. -/
lemma wt_eq {T T' : S.T} {p : ℝ × ℝ} (h : p ∈ S.Rc T) (h' : p ∈ S.Rc T') (e : S.ht T p = S.ht T' p) : S.wt T p = S.wt T' p :=
  S.meets T T' _ _ (hS.isBaryOn_wt h) (hS.isBaryOn_wt h') (by rw [hS.realize_wt, hS.realize_wt, e])

lemma mem_of_bary_ne {T T' : S.T} {p : ℝ × ℝ} (h : p ∈ S.Rc T) (h' : p ∈ S.Rc T') (e : S.ht T p = S.ht T' p) {k : Fin 3}
    (hk : S.bary T k p ≠ 0) : ∃ l, S.tri T' l = S.tri T k := by
  by_contra hc
  push_neg at hc
  exact hk (by rw [← wt_tri, hS.wt_eq h h' e, wt_of_notMem hc])

lemma P_inj (h3 : ∀ a b : S.V, a ≠ b → ∃ c, c ≠ a ∧ c ≠ b) {a b : S.V} (h : S.P a = S.P b) : a = b := by
  by_contra hab
  obtain ⟨c, h1, h2⟩ := h3 a b hab
  exact hS.coll a b c hab h1.symm h2.symm (by rw [h]; simp [side])

/-- A corner with weight `0`: the point is on the opposite edge. -/
lemma eq_edge {T : S.T} {k : Fin 3} {p : ℝ × ℝ} (h : S.bary T k p = 0) :
    p = S.bary T (k + 1) p • S.P (S.tri T (k + 1)) + S.bary T (k + 2) p • S.P (S.tri T (k + 2)) ∧ S.bary T (k + 1) p + S.bary T (k + 2) p = 1 := by
  have h1 := hS.sum_bary_smul T p
  have h2 := hS.sum_bary T p
  rw [Fin.sum_univ_three] at h1 h2
  fin_cases k <;> simp only [Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk, zero_add, Fin.isValue, Fin.reduceAdd] at h ⊢ <;> rw [h] at h1 h2
  · exact ⟨by rw [zero_smul, zero_add] at h1; exact h1.symm, by linarith⟩
  · exact ⟨by rw [zero_smul, add_zero, add_comm] at h1; exact h1.symm, by linarith⟩
  · exact ⟨by rw [zero_smul, add_zero] at h1; exact h1.symm, by linarith⟩

/-- The coordinates of a point of an edge. -/
lemma bary_edge (T : S.T) (k : Fin 3) (s t : ℝ) (h : s + t = 1) :
    S.bary T k (s • S.P (S.tri T k) + t • S.P (S.tri T (k + 1))) = s ∧ S.bary T (k + 1) (s • S.P (S.tri T k) + t • S.P (S.tri T (k + 1))) = t ∧
      S.bary T (k + 2) (s • S.P (S.tri T k) + t • S.P (S.tri T (k + 1))) = 0 := by
  have ha := hS.ar_ne T
  obtain rfl : s = 1 - t := by linarith
  have e : k + 1 + 2 = k := by revert k; decide
  have e2 : k + 2 + 1 = k := by revert k; decide
  have e3 : k + 2 + 2 = k + 1 := by revert k; decide
  have e4 : k + 1 + 1 = k + 2 := by revert k; decide
  simp only [bary, e, e2, e3, e4]
  rw [div_eq_iff ha, div_eq_iff ha, div_eq_iff ha, ← ar_eq T k]
  refine ⟨?_, ?_, ?_⟩ <;> simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring

/-- **Over a point inside `R T'` and in the closure of `R T`** the heights are different. -/
lemma ht_ne {T T' : S.T} (hT : T ≠ T') {p : ℝ × ℝ} (h : p ∈ S.Rc T) (h' : p ∈ S.Rg T') : S.ht T p ≠ S.ht T' p := fun e => by
  obtain ⟨k, hk⟩ := hS.apart T' T hT.symm
  obtain ⟨l, hl⟩ := hS.mem_of_bary_ne (Rg_subset _ h') h e.symm (h' k).ne'
  exact hk l hl

lemma exists_third (a b : S.V) : ∃ c, c ≠ a ∧ c ≠ b := by
  obtain ⟨T, -, -⟩ := S.used a
  by_contra hc
  push_neg at hc
  have h01 := (S.tri_injective T).ne (show (0 : Fin 3) ≠ 1 by decide)
  have h02 := (S.tri_injective T).ne (show (0 : Fin 3) ≠ 2 by decide)
  have h12 := (S.tri_injective T).ne (show (1 : Fin 3) ≠ 2 by decide)
  by_cases h0 : S.tri T 0 = a
  · have h1 := hc (S.tri T 1) (h0 ▸ h01.symm)
    have h2 := hc (S.tri T 2) (h0 ▸ h02.symm)
    exact h12 (h1.trans h2.symm)
  · have h0' := hc _ h0
    by_cases h1 : S.tri T 1 = a
    · exact h02 (h0'.trans (hc (S.tri T 2) (h1 ▸ h12.symm)).symm)
    · exact h01 (h0'.trans (hc _ h1).symm)

lemma P_injective : Function.Injective S.P := fun _ _ h => hS.P_inj (fun a b _ => hS.exists_third a b) h

omit hS in
lemma side_segment {a b x : ℝ × ℝ} (h : x ∈ segment ℝ a b) : side a b x = 0 := by
  obtain ⟨s, t, -, -, hst, rfl⟩ := h
  obtain rfl : s = 1 - t := by linarith
  simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- A segment contains no vertex but its ends. -/
lemma notMem_segment {a b c : S.V} (h1 : a ≠ b) (h2 : c ≠ a) (h3 : c ≠ b) : S.P c ∉ segment ℝ (S.P a) (S.P b) := fun h =>
  hS.coll a b c h1 h2.symm h3.symm (side_segment h)

omit hS in
/-- Two segments from one point in different directions. -/
lemma eq_of_common {a b c x : ℝ × ℝ} (h : side a b c ≠ 0) (h1 : x ∈ segment ℝ a b) (h2 : x ∈ segment ℝ a c) : x = a := by
  obtain ⟨s, t, -, -, hst, rfl⟩ := h1
  have := side_segment h2
  obtain rfl : s = 1 - t := by linarith
  have e : side a c ((1 - t) • a + t • b) = -t * side a b c := by
    simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
  rw [e] at this
  obtain rfl : t = 0 := by simpa [h] using this
  simp

/-- Two segments with a common end and another common point. -/
lemma eq_P_of_common {a b c : S.V} (h1 : a ≠ b) (h2 : a ≠ c) (h3 : b ≠ c) {x : ℝ × ℝ} (hx : x ∈ segment ℝ (S.P a) (S.P b))
    (hx' : x ∈ segment ℝ (S.P a) (S.P c)) : x = S.P a := eq_of_common (hS.coll a b c h1 h2 h3) hx hx'

/-- **A point off the vertices lies on at most two of the segments.** -/
theorem eq_of_three {a b c d e f : S.V} (hab : a ≠ b) (hcd : c ≠ d) (hef : e ≠ f) {x : ℝ × ℝ} (hx : ∀ v, x ≠ S.P v)
    (h1 : x ∈ segment ℝ (S.P a) (S.P b)) (h2 : x ∈ segment ℝ (S.P c) (S.P d)) (h3 : x ∈ segment ℝ (S.P e) (S.P f)) :
    s(a, b) = s(c, d) ∨ s(a, b) = s(e, f) ∨ s(c, d) = s(e, f) := by
  have key : ∀ {a b c d : S.V}, a ≠ b → c ≠ d → x ∈ segment ℝ (S.P a) (S.P b) → x ∈ segment ℝ (S.P c) (S.P d) → s(a, b) ≠ s(c, d) →
      a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d := by
    intro a b c d hab hcd h1 h2 hne
    refine ⟨?_, ?_, ?_, ?_⟩ <;> rintro rfl
    · exact hx _ (hS.eq_P_of_common hab hcd (fun h => hne (by rw [h])) h1 h2)
    · rw [segment_symm] at h2
      exact hx _ (hS.eq_P_of_common hab hcd.symm (fun h => hne (by rw [h, Sym2.eq_swap])) h1 h2)
    · rw [segment_symm] at h1
      exact hx _ (hS.eq_P_of_common hab.symm hcd (fun h => hne (by rw [h, Sym2.eq_swap])) h1 h2)
    · rw [segment_symm] at h1 h2
      exact hx _ (hS.eq_P_of_common hab.symm hcd.symm (fun h => hne (by rw [h])) h1 h2)
  by_contra hc
  push_neg at hc
  obtain ⟨n1, n2, n3⟩ := hc
  obtain ⟨p1, p2, p3, p4⟩ := key hab hcd h1 h2 n1
  obtain ⟨q1, q2, q3, q4⟩ := key hab hef h1 h3 n2
  obtain ⟨r1, r2, r3, r4⟩ := key hcd hef h2 h3 n3
  refine hS.triple a b c d e f ?_ x h1 h2 h3
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true]
  exact ⟨⟨hab, p1, p2, q1, q2⟩, ⟨p3, p4, q3, q4⟩, ⟨hcd, r1, r2⟩, ⟨r3, r4⟩, hef⟩

end Generic

variable (S) in
/-- The common points of two different segments; among them the vertices. -/
def Zs : Set (ℝ × ℝ) :=
  {x | ∃ a b c d, a ≠ b ∧ c ≠ d ∧ s(a, b) ≠ s(c, d) ∧ x ∈ segment ℝ (S.P a) (S.P b) ∧ x ∈ segment ℝ (S.P c) (S.P d)}

lemma eq_of_notMem_Zs {x : ℝ × ℝ} (hx : x ∉ S.Zs) {a b c d : S.V} (h1 : a ≠ b) (h2 : c ≠ d) (h3 : x ∈ segment ℝ (S.P a) (S.P b))
    (h4 : x ∈ segment ℝ (S.P c) (S.P d)) : s(a, b) = s(c, d) := by_contra fun h => hx ⟨a, b, c, d, h1, h2, h, h3, h4⟩

namespace Generic

variable (hS : S.Generic)
include hS

lemma P_mem_Zs (v : S.V) : S.P v ∈ S.Zs := by
  obtain ⟨b, hb, -⟩ := hS.exists_third v v
  obtain ⟨c, hc, hcb⟩ := hS.exists_third v b
  refine ⟨v, b, v, c, hb.symm, hc.symm, fun h => ?_, left_mem_segment ℝ _ _, left_mem_segment ℝ _ _⟩
  rcases Sym2.eq_iff.1 h with ⟨-, h⟩ | ⟨h, -⟩
  exacts [hcb h.symm, hc h.symm]

lemma finite_Zs : S.Zs.Finite := by
  have h : S.Zs ⊆ ⋃ q : (S.V × S.V) × (S.V × S.V), {x | q.1.1 ≠ q.1.2 ∧ q.2.1 ≠ q.2.2 ∧ s(q.1.1, q.1.2) ≠ s(q.2.1, q.2.2) ∧
      x ∈ segment ℝ (S.P q.1.1) (S.P q.1.2) ∧ x ∈ segment ℝ (S.P q.2.1) (S.P q.2.2)} := by
    rintro x ⟨a, b, c, d, h⟩; exact mem_iUnion.2 ⟨((a, b), (c, d)), h⟩
  refine (finite_iUnion fun q => Set.Subsingleton.finite ?_).subset h
  obtain ⟨⟨a, b⟩, c, d⟩ := q
  rintro x ⟨h1, h2, h3, h4, h5⟩ y ⟨-, -, -, h6, h7⟩
  -- one of the ends of the second segment is off the line of the first
  obtain ⟨e, he, ha, hb⟩ : ∃ e, (e = c ∨ e = d) ∧ e ≠ a ∧ e ≠ b := by
    by_contra hc
    push_neg at hc
    by_cases h : c = a
    · subst h
      exact h3 (by rw [hc d (Or.inr rfl) h2.symm])
    · have := hc c (Or.inl rfl) h
      subst this
      exact h3 (by rw [Sym2.eq_swap, ← hc d (Or.inr rfl) |>.mt h2.symm |> not_not.1])
  have hs := hS.coll a b e h1 ha.symm hb.symm
  have hx := side_segment h4
  have hy := side_segment h6
  obtain ⟨s, t, -, -, hst, rfl⟩ := h5
  obtain ⟨s', t', -, -, hst', rfl⟩ := h7
  obtain rfl : s = 1 - t := by linarith
  obtain rfl : s' = 1 - t' := by linarith
  have ex : ∀ t : ℝ, side (S.P a) (S.P b) ((1 - t) • S.P c + t • S.P d) = (1 - t) * side (S.P a) (S.P b) (S.P c) + t * side (S.P a) (S.P b) (S.P d) :=
    fun t => by simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
  rw [ex] at hx hy
  have : (t - t') * (side (S.P a) (S.P b) (S.P d) - side (S.P a) (S.P b) (S.P c)) = 0 := by linear_combination hx - hy
  rcases mul_eq_zero.1 this with h | h
  · rw [sub_eq_zero.1 h]
  · exfalso
    rw [sub_eq_zero.1 h] at hx
    have h0 : side (S.P a) (S.P b) (S.P c) = 0 := by linear_combination hx
    rcases he with rfl | rfl
    exacts [hs h0, hs ((sub_eq_zero.1 h).trans h0)]

end Generic

end SeifertSurface

end QOU.MathlibExt.PL
