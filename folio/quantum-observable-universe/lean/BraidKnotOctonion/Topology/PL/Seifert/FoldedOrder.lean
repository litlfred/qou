/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Folded

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The order of the triangles near a point of the plane

Let a Seifert surface be in general position over the plane, and let `x` be a point of the plane that lies on at most one of the segments between
images of vertices. Then each triangle contains `x`, or is away from `x`, or has `x` on one edge (`trichotomy`), and any two triangles keep their
order near `x` (`order`): where they have the same height, they have a common edge (`common_edge`), and near this edge one of them is above.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram
open scoped Topology

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface L}

private lemma fin_cases₃ : ∀ k j : Fin 3, j = k ∨ j = k + 1 ∨ j = k + 2 := by decide
private lemma fin_ne : ∀ i j : Fin 3, i ≠ j → j = i + 1 ∨ i = j + 1 := by decide
private lemma fin_add : ∀ k : Fin 3, k + 2 = k + 1 + 1 := by decide

/-- The edge `k` of the triangle `T` in the plane, without its ends. -/
def ed (S : SeifertSurface L) (T : S.T) (k : Fin 3) : Set (ℝ × ℝ) := openSegment ℝ (S.P (S.tri T k)) (S.P (S.tri T (k + 1)))

lemma tri_ne (T : S.T) (k : Fin 3) : S.tri T k ≠ S.tri T (k + 1) :=
  (S.tri_injective T).ne (by revert k; decide)

lemma bary_eq_side (T : S.T) (k : Fin 3) (y : ℝ × ℝ) :
    S.bary T (k + 2) y = side (S.P (S.tri T k)) (S.P (S.tri T (k + 1))) y / S.ar T := by
  have e2 : k + 2 + 1 = k := by revert k; decide
  have e3 : k + 2 + 2 = k + 1 := by revert k; decide
  rw [bary, e2, e3]

lemma forall_fin (k : Fin 3) {p : Fin 3 → Prop} : (∀ j, p j) ↔ p k ∧ p (k + 1) ∧ p (k + 2) := by
  constructor
  · exact fun h => ⟨h _, h _, h _⟩
  · rintro ⟨h1, h2, h3⟩ j
    rcases fin_cases₃ k j with rfl | rfl | rfl <;> assumption

/-- The opposite edges of two triangles. -/
def Opp (S : SeifertSurface L) (T T' : S.T) (k l : Fin 3) : Prop := S.tri T' l = S.tri T (k + 1) ∧ S.tri T' (l + 1) = S.tri T k

lemma Opp.symm {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) : S.Opp T' T l k := ⟨h.2.symm, h.1.symm⟩

lemma Opp.ed_eq {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) : S.ed T' l = S.ed T k := by
  unfold ed; rw [h.1, h.2, openSegment_symm]

/-- Two triangles with two common vertices have opposite edges. -/
lemma exists_opp {T T' : S.T} (hT : T ≠ T') {k i j : Fin 3} (hi : S.tri T' i = S.tri T k) (hj : S.tri T' j = S.tri T (k + 1)) :
    S.Opp T T' k j := by
  have hij : i ≠ j := fun e => S.tri_ne T k (by rw [← hi, ← hj, e])
  rcases fin_ne i j hij with rfl | rfl
  · have := S.coherent (a₁ := (T, k)) (a₂ := (T', i)) (Prod.ext hi.symm hj.symm)
    exact absurd (congrArg Prod.fst this) hT
  · exact ⟨hj, hi⟩

namespace Generic

variable (hS : S.Generic)
include hS

lemma ed_coord {T : S.T} {k : Fin 3} {x : ℝ × ℝ} (hx : x ∈ S.ed T k) : 0 < S.bary T k x ∧ 0 < S.bary T (k + 1) x ∧ S.bary T (k + 2) x = 0 := by
  obtain ⟨s, t, hs, ht, hst, rfl⟩ := hx
  obtain ⟨h1, h2, h3⟩ := hS.bary_edge T k s t hst
  rw [h1, h2]; exact ⟨hs, ht, h3⟩

lemma ed_subset {T : S.T} {k : Fin 3} : S.ed T k ⊆ S.Rc T := fun x hx => by
  obtain ⟨h1, h2, h3⟩ := hS.ed_coord hx
  exact (forall_fin k (p := fun j => 0 ≤ S.bary T j x)).2 ⟨h1.le, h2.le, h3.ge⟩

lemma ed_notMem {T : S.T} {k : Fin 3} {x : ℝ × ℝ} (hx : x ∈ S.ed T k) : x ∉ S.Rg T := fun h => (h (k + 2)).ne' (hS.ed_coord hx).2.2

/-- Near an edge the triangle is one side. -/
lemma near_edge {T : S.T} {k : Fin 3} {x : ℝ × ℝ} (hx : x ∈ S.ed T k) : ∀ᶠ y in 𝓝 x, (y ∈ S.Rg T ↔ 0 < S.bary T (k + 2) y) := by
  obtain ⟨h1, h2, -⟩ := hS.ed_coord hx
  filter_upwards [(continuous_bary T k).continuousAt.eventually (lt_mem_nhds h1), (continuous_bary T (k + 1)).continuousAt.eventually (lt_mem_nhds h2)]
    with y a b
  exact (forall_fin k (p := fun j => 0 < S.bary T j y)).trans ⟨fun h => h.2.2, fun h => ⟨a, b, h⟩⟩

lemma ht_edge {T : S.T} {k : Fin 3} {s t : ℝ} (h : s + t = 1) :
    S.ht T (s • S.P (S.tri T k) + t • S.P (S.tri T (k + 1))) = s * S.pos (S.tri T k) 2 + t * S.pos (S.tri T (k + 1)) 2 := by
  obtain ⟨h1, h2, h3⟩ := hS.bary_edge T k s t h
  rw [ht, Fin.sum_univ_three]
  fin_cases k <;> simp only [Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk, zero_add, Fin.isValue, Fin.reduceAdd] at h1 h2 h3 ⊢ <;>
    rw [h1, h2, h3] <;> ring

lemma ht_opp {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) {x : ℝ × ℝ} (hx : x ∈ S.ed T k) : S.ht T x = S.ht T' x := by
  obtain ⟨s, t, -, -, hst, rfl⟩ := hx
  have h2 := hS.ht_edge (T := T') (k := l) (s := t) (t := s) (by linarith)
  rw [h.1, h.2, add_comm] at h2
  rw [hS.ht_edge hst, h2]; ring

/-- **A point on at most one segment**: it is inside of a triangle, or away from it, or on one edge. -/
lemma trichotomy (T : S.T) {x : ℝ × ℝ} (hx : x ∉ S.Zs) : x ∈ S.Rg T ∨ (∀ᶠ y in 𝓝 x, y ∉ S.Rg T) ∨ ∃ k, x ∈ S.ed T k := by
  by_cases h : x ∈ S.Rc T
  · by_cases h' : x ∈ S.Rg T
    · exact Or.inl h'
    · right; right
      obtain ⟨k, hk⟩ := not_forall.1 h'
      have hk0 : S.bary T k x = 0 := le_antisymm (not_lt.1 hk) (h k)
      obtain ⟨e1, e2⟩ := hS.eq_edge hk0
      have e := fin_add k
      have hne : ∀ v, x ≠ S.P v := fun v e => hx (e ▸ hS.P_mem_Zs v)
      refine ⟨k + 1, _, _, lt_of_le_of_ne (h (k + 1)) fun h0 => ?_, lt_of_le_of_ne (h (k + 2)) fun h0 => ?_, e2, by rw [← e]; exact e1.symm⟩
      · rw [← h0, zero_add] at e2; rw [← h0, e2, zero_smul, one_smul, zero_add] at e1; exact hne _ e1
      · rw [← h0, add_zero] at e2; rw [← h0, e2, zero_smul, one_smul, add_zero] at e1; exact hne _ e1
  · exact Or.inr (Or.inl ((isClosed_Rc T).isOpen_compl.eventually_mem h |>.mono fun y hy h => hy (Rg_subset T h)))

/-- A point of the closed triangle has inner points nearby. -/
lemma Rc_subset_closure (T : S.T) : S.Rc T ⊆ closure (S.Rg T) := fun x h => by
  set b := (3⁻¹ : ℝ) • (S.P (S.tri T 0) + S.P (S.tri T 1) + S.P (S.tri T 2)) with hb
  have hbm : b ∈ S.Rg T := fun k => by
    have ha := hS.ar_ne T
    have : S.bary T k b = 3⁻¹ := by
      rw [bary, div_eq_iff ha]
      fin_cases k <;> simp only [Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk, zero_add, Fin.isValue, Fin.reduceAdd, hb, ar, side, Prod.fst_add,
        Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
    rw [this]; norm_num
  have hc : Filter.Tendsto (fun t : ℝ => (1 - t) • x + t • b) (𝓝[>] 0) (𝓝 x) := by
    have : Continuous fun t : ℝ => (1 - t) • x + t • b := by fun_prop
    have h := this.tendsto 0
    simp only [sub_zero, one_smul, zero_smul, add_zero] at h
    exact h.mono_left nhdsWithin_le_nhds
  refine mem_closure_of_tendsto hc ?_
  filter_upwards [Ioo_mem_nhdsGT (zero_lt_one' ℝ)] with t ht
  exact mem_Rg_of_mix h hbm (by linarith [ht.2]) ht.1 (by ring)

/-- **Where two triangles have the same height, they have a common edge.** -/
theorem common_edge {T T' : S.T} (hT : T ≠ T') {x : ℝ × ℝ} (hx : x ∉ S.Zs) (h : x ∈ S.Rc T) (h' : x ∈ S.Rc T') (e : S.ht T x = S.ht T' x) :
    ∃ k l, x ∈ S.ed T k ∧ S.Opp T T' k l := by
  rcases hS.trichotomy T hx with h1 | h1 | ⟨k, hk⟩
  · exact absurd e.symm (hS.ht_ne hT.symm h' h1)
  · exfalso
    exact (mem_closure_iff_frequently.1 (hS.Rc_subset_closure T h)) h1
  · obtain ⟨c1, c2, -⟩ := hS.ed_coord hk
    obtain ⟨i, hi⟩ := hS.mem_of_bary_ne h h' e c1.ne'
    obtain ⟨j, hj⟩ := hS.mem_of_bary_ne h h' e c2.ne'
    exact ⟨k, j, hk, exists_opp hT hi hj⟩

/-- **Two triangles with a common edge keep their order.** -/
lemma order_opp {T T' : S.T} (hT : T ≠ T') {k l : Fin 3} (h : S.Opp T T' k l) :
    (∀ y ∈ S.Rg T, y ∈ S.Rg T' → S.ht T y < S.ht T' y) ∨ ∀ y ∈ S.Rg T, y ∈ S.Rg T' → S.ht T' y < S.ht T y := by
  -- the difference is a multiple of one coordinate
  set c := S.pos (S.tri T (k + 2)) 2 - S.ht T' (S.P (S.tri T (k + 2))) with hc
  have e0 : S.ht T' (S.P (S.tri T k)) = S.pos (S.tri T k) 2 := by
    have := hS.ht_edge (T := T') (k := l) (s := 0) (t := 1) (by norm_num)
    rw [h.1, h.2] at this; simpa using this
  have e1 : S.ht T' (S.P (S.tri T (k + 1))) = S.pos (S.tri T (k + 1)) 2 := by
    have := hS.ht_edge (T := T') (k := l) (s := 1) (t := 0) (by norm_num)
    rw [h.1, h.2] at this; simpa using this
  have aff : ∀ y, S.ht T' y = ∑ j, S.bary T j y * S.ht T' (S.P (S.tri T j)) := fun y => by
    have h1 := hS.sum_bary T y
    conv_lhs => rw [← hS.sum_bary_smul T y]
    simp only [ht, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    have : S.bary T' j (∑ i, S.bary T i y • S.P (S.tri T i)) = ∑ i, S.bary T i y * S.bary T' j (S.P (S.tri T i)) := by
      rw [Fin.sum_univ_three] at h1
      simp only [Fin.sum_univ_three]
      generalize S.bary T 0 y = a₀ at h1 ⊢
      generalize S.bary T 1 y = a₁ at h1 ⊢
      generalize S.bary T 2 y = a₂ at h1 ⊢
      obtain rfl : a₀ = 1 - a₁ - a₂ := by linarith
      simp only [bary, side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
    rw [this, Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by ring
  have key : ∀ y, S.ht T y - S.ht T' y = S.bary T (k + 2) y * c := fun y => by
    rw [aff, ht, ← Finset.sum_sub_distrib]
    have : ∀ j, j ≠ k + 2 → S.bary T j y * S.pos (S.tri T j) 2 - S.bary T j y * S.ht T' (S.P (S.tri T j)) = 0 := fun j hj => by
      rcases fin_cases₃ k j with rfl | rfl | rfl
      · rw [e0, sub_self]
      · rw [e1, sub_self]
      · exact absurd rfl hj
    rw [Finset.sum_eq_single (k + 2) (fun j _ hj => this j hj) (fun h => absurd (Finset.mem_univ _) h), hc]; ring
  rcases lt_trichotomy c 0 with h0 | h0 | h0
  · exact Or.inl fun y hy _ => by have := key y; have := mul_neg_of_pos_of_neg (hy (k + 2)) h0; linarith
  · exact Or.inl fun y hy hy' => absurd (by have := key y; rw [h0, mul_zero] at this; linarith) (hS.ht_ne hT (Rg_subset _ hy) hy')
  · exact Or.inr fun y hy _ => by have := key y; have := mul_pos (hy (k + 2)) h0; linarith

omit hS in
lemma ht_lt_near {T T' : S.T} {x : ℝ × ℝ} (h : S.ht T x < S.ht T' x) : ∀ᶠ y in 𝓝 x, S.ht T y < S.ht T' y :=
  (isOpen_lt (continuous_ht T) (continuous_ht T')).mem_nhds h

/-- **Two triangles keep their order near a point on at most one segment.** -/
theorem order {T T' : S.T} (hT : T ≠ T') {x : ℝ × ℝ} (hx : x ∉ S.Zs) :
    (∀ᶠ y in 𝓝 x, y ∈ S.Rg T → y ∈ S.Rg T' → S.ht T y < S.ht T' y) ∨ ∀ᶠ y in 𝓝 x, y ∈ S.Rg T → y ∈ S.Rg T' → S.ht T' y < S.ht T y := by
  have away : ∀ T : S.T, x ∉ S.Rc T → ∀ᶠ y in 𝓝 x, y ∉ S.Rg T := fun T h =>
    (isClosed_Rc T).isOpen_compl.eventually_mem h |>.mono fun y hy h => hy (Rg_subset T h)
  by_cases h : x ∈ S.Rc T
  · by_cases h' : x ∈ S.Rc T'
    · rcases lt_trichotomy (S.ht T x) (S.ht T' x) with e | e | e
      · exact Or.inl ((ht_lt_near e).mono fun y h _ _ => h)
      · obtain ⟨k, l, -, ho⟩ := hS.common_edge hT hx h h' e
        exact (hS.order_opp hT ho).imp (fun h => Filter.Eventually.of_forall h) fun h => Filter.Eventually.of_forall h
      · exact Or.inr ((ht_lt_near e).mono fun y h _ _ => h)
    · exact Or.inl ((away T' h').mono fun y h _ h' => absurd h' h)
  · exact Or.inl ((away T h).mono fun y h h' => absurd h' h)

end Generic

end SeifertSurface

end QOU.MathlibExt.PL
