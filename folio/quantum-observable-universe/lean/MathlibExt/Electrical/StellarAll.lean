import MathlibExt.Electrical.RefinementTower

/-!
# Kennelly 1→3 refinement of every triangle at once

Data: a network `N` and a finite set `T` of triangles (ordered triples of distinct vertices) with
positive weights `w t`. Write `share(a, b) = ∑_{t ∋ a, b} w t` and assume `share(a, b) ≤ c(a, b)`.
The **stellar refinement** `stellar` adds one vertex `u_t` per triangle, joined to its three
corners with conductance `3 w t` (Kennelly's Y of the equilateral Δ with conductance `w t` on each
side: `s/w = 3w`), and lowers each old conductance to `c(a, b) − share(a, b)`.

* `stellar_connected`: the refinement is connected when `N` is.
* `stellarAll_exact`: its Kron reduction onto the old vertices is `N` (each `u_t` gives back
  `3w·3w/9w = w` on each side of `t`).
* `stellarAll_effRes`: every effective resistance between old vertices is unchanged.

The general (non-equilateral) single-triangle step is `stellar_exact`; this file does all
triangles of a triangulation at once, with equal shares on the three sides of each triangle.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `x` is a corner of the triangle `t`. -/
def InTri (x : V) (t : V × V × V) : Prop := x = t.1 ∨ x = t.2.1 ∨ x = t.2.2

instance (x : V) (t : V × V × V) : Decidable (InTri x t) := by unfold InTri; infer_instance

/-- A triangle with three distinct corners. -/
def Distinct3 (t : V × V × V) : Prop := t.1 ≠ t.2.1 ∧ t.2.1 ≠ t.2.2 ∧ t.1 ≠ t.2.2

theorem ite_inTri {M : Type*} [AddCommMonoid M] {t : V × V × V} (ht : Distinct3 t) (x : V)
    (f : M) : (if InTri x t then f else 0)
      = (if x = t.1 then f else 0) + (if x = t.2.1 then f else 0) + (if x = t.2.2 then f else 0) := by
  obtain ⟨h12, h23, h13⟩ := ht
  unfold InTri
  by_cases h1 : x = t.1
  · subst h1; simp [h12, h13]
  · by_cases h2 : x = t.2.1
    · subst h2; simp [h1, h23]
    · by_cases h3 : x = t.2.2 <;> simp [h1, h2, h3, Ne.symm h13, Ne.symm h23]

theorem sum_ite_inTri {M : Type*} [AddCommMonoid M] {t : V × V × V} (ht : Distinct3 t) (f : M) :
    ∑ x, (if InTri x t then f else 0) = f + f + f := by
  simp_rw [ite_inTri ht, sum_add_distrib, sum_ite_eq']
  simp

namespace Network

variable (N : Network V K) (T : Finset (V × V × V)) (w : V × V × V → K)

/-- The conductance moved from the side `ab` into the triangles containing it. -/
def share (a b : V) : K := ∑ t ∈ T, if InTri a t ∧ InTri b t then w t else 0

theorem share_symm (a b : V) : share T w a b = share T w b a := by
  unfold share; simp_rw [and_comm]

variable (hT : ∀ t ∈ T, Distinct3 t) (hw : ∀ t ∈ T, 0 < w t)
  (hfit : ∀ a b, a ≠ b → share T w a b ≤ N.c a b)

/-- Conductances of the stellar refinement. -/
def stellarC : V ⊕ T → V ⊕ T → K
  | .inl a, .inl b => if a = b then 0 else N.c a b - share T w a b
  | .inl a, .inr t => if InTri a t.1 then 3 * w t.1 else 0
  | .inr t, .inl a => if InTri a t.1 then 3 * w t.1 else 0
  | .inr _, .inr _ => 0

include hw hfit in
/-- **The stellar refinement of every triangle of `T`.** -/
def stellar : Network (V ⊕ T) K where
  c := N.stellarC T w
  symm := by
    rintro (a | s) (b | t)
    · simp only [stellarC]
      by_cases h : a = b
      · subst h; rfl
      · rw [if_neg h, if_neg (Ne.symm h), N.symm, share_symm]
    · rfl
    · rfl
    · rfl
  nonneg := by
    rintro (a | s) (b | t)
    · simp only [stellarC]; split_ifs with h
      · exact le_refl _
      · exact sub_nonneg.2 (hfit a b h)
    · simp only [stellarC]; split_ifs
      · have := hw t.1 t.2; positivity
      · exact le_refl _
    · simp only [stellarC]; split_ifs
      · have := hw s.1 s.2; positivity
      · exact le_refl _
    · exact le_refl _

/-- The old vertices. -/
def oldT : Finset (V ⊕ T) := univ.map Function.Embedding.inl

theorem inl_mem_oldT (x : V) : (Sum.inl x : V ⊕ T) ∈ oldT T := by simp [oldT]

theorem inr_not_mem_oldT (t : T) : (Sum.inr t : V ⊕ T) ∉ oldT T := by simp [oldT]

theorem oldT_nonempty [Nonempty V] : (oldT T).Nonempty :=
  let ⟨v⟩ := ‹Nonempty V›
  ⟨_, inl_mem_oldT T v⟩

noncomputable def oldTEquiv : V ≃ oldT T :=
  Equiv.ofBijective (fun x => ⟨Sum.inl x, inl_mem_oldT T x⟩) (by
    constructor
    · intro x y h; simpa using congrArg Subtype.val h
    · rintro ⟨u, hu⟩
      obtain ⟨x, -, rfl⟩ := mem_map.1 hu
      exact ⟨x, rfl⟩)

theorem oldTEquiv_apply (x : V) : (oldTEquiv T x : V ⊕ T) = Sum.inl x := rfl

include hT in
theorem stellar_degree (t : T) :
    ∑ u, (N.stellar T w hw hfit).c (Sum.inr t) u = 9 * w t.1 := by
  rw [Fintype.sum_sum_type]
  simp only [stellar, stellarC, sum_const_zero, add_zero]
  rw [sum_ite_inTri (hT t.1 t.2)]; ring

theorem stellar_adj_corner {a : V} (t : T) (ha : InTri a t.1) :
    (N.stellar T w hw hfit).Adj (Sum.inl a) (Sum.inr t) ∧
      (N.stellar T w hw hfit).Adj (Sum.inr t) (Sum.inl a) := by
  have := hw t.1 t.2
  constructor <;> (unfold Adj; simp only [stellar, stellarC, if_pos ha]; positivity)

theorem stellar_connected (hN : N.Connected) : (N.stellar T w hw hfit).Connected := by
  set M := N.stellar T w hw hfit
  have hv : ∀ x y : V, Relation.ReflTransGen M.Adj (Sum.inl x) (Sum.inl y) := by
    intro x y
    induction hN x y with
    | refl => exact .refl
    | @tail y z _ hyz ih =>
      by_cases h : y = z
      · subst h; exact ih
      · by_cases hd : share T w y z < N.c y z
        · refine ih.tail ?_
          unfold Adj; simp only [M, stellar, stellarC, if_neg h]; linarith
        · have hpos : 0 < share T w y z := lt_of_lt_of_le hyz (not_lt.1 hd)
          obtain ⟨t, ht, hne⟩ := exists_ne_zero_of_sum_ne_zero hpos.ne'
          have hyt : InTri y t ∧ InTri z t := by
            by_contra hc; exact hne (if_neg hc)
          let t' : T := ⟨t, ht⟩
          exact (ih.tail (N.stellar_adj_corner T w hw hfit t' hyt.1).1).tail
            (N.stellar_adj_corner T w hw hfit t' hyt.2).2
  have hc : ∀ t : T, InTri t.1.1 t.1 := fun t => Or.inl rfl
  rintro (x | s) (y | t)
  · exact hv x y
  · exact (hv x _).trans (.single (N.stellar_adj_corner T w hw hfit t (hc t)).1)
  · exact (Relation.ReflTransGen.single (N.stellar_adj_corner T w hw hfit s (hc s)).2).trans (hv _ y)
  · exact ((Relation.ReflTransGen.single (N.stellar_adj_corner T w hw hfit s (hc s)).2).trans
      (hv _ _)).trans (.single (N.stellar_adj_corner T w hw hfit t (hc t)).1)

include hT in
/-- **One Kron reduction undoes the stellar refinement of every triangle.** -/
theorem stellarAll_exact [Nonempty V] (hN : N.Connected) (hloop : ∀ x, N.c x x = 0) (x y : V) :
    ((N.stellar T w hw hfit).kron
      ((N.stellar T w hw hfit).liouville_of_connected (N.stellar_connected T w hw hfit hN))
      (oldT_nonempty T) (N.stellar_connected T w hw hfit hN)).c (oldTEquiv T x) (oldTEquiv T y)
      = N.c x y := by
  set M := N.stellar T w hw hfit
  by_cases hxy : x = y
  · subst hxy
    change M.kronC _ _ _ _ = _
    simp [kronC, hloop]
  have hne : oldTEquiv T x ≠ oldTEquiv T y := (oldTEquiv T).injective.ne hxy
  have hind : ∀ u v, u ∉ oldT T → v ∉ oldT T → M.c u v = 0 := by
    rintro (u | s) (v | t) hu hv
    · exact absurd (inl_mem_oldT T u) hu
    · exact absurd (inl_mem_oldT T u) hu
    · exact absurd (inl_mem_oldT T v) hv
    · rfl
  have hd : ∀ u, u ∉ oldT T → 0 < ∑ v, M.c u v := by
    rintro (u | t) hu
    · exact absurd (inl_mem_oldT T u) hu
    · rw [N.stellar_degree T w hT hw hfit]; have := hw t.1 t.2; positivity
  rw [M.kron_independent _ _ _ hind hd _ _ hne, oldTEquiv_apply, oldTEquiv_apply]
  rw [sum_filter, Fintype.sum_sum_type]
  simp only [inl_mem_oldT, not_true_eq_false, if_false, sum_const_zero, zero_add,
    inr_not_mem_oldT, not_false_eq_true, if_true]
  have e : ∀ t : T, M.c (Sum.inl x) (Sum.inr t) * M.c (Sum.inr t) (Sum.inl y)
      / ∑ v, M.c (Sum.inr t) v = if InTri x t.1 ∧ InTri y t.1 then w t.1 else 0 := by
    intro t
    rw [N.stellar_degree T w hT hw hfit]
    have hwt := (hw t.1 t.2).ne'
    simp only [M, stellar, stellarC]
    by_cases hx : InTri x t.1 <;> by_cases hy : InTri y t.1 <;> simp [hx, hy]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    linear_combination (w ↑t * (w ↑t * (w ↑t)⁻¹)) * mul_inv_cancel₀ (show (9 : K) ≠ 0 by norm_num)
      + w ↑t * mul_inv_cancel₀ hwt
  rw [sum_congr rfl fun t _ => e t]
  rw [sum_coe_sort T (fun t => if InTri x t ∧ InTri y t then w t else 0)]
  show (if x = y then 0 else N.c x y - share T w x y) + share T w x y = N.c x y
  rw [if_neg hxy]; ring

include hT in
/-- **Stellar refinement keeps every effective resistance.** -/
theorem stellarAll_effRes [Nonempty V] (hN : N.Connected) (hloop : ∀ x, N.c x x = 0) (a b : V) :
    (N.stellar T w hw hfit).effRes (Sum.inl a) (Sum.inl b) = N.effRes a b :=
  (N.stellar T w hw hfit).effRes_refine _ (N.stellar_connected T w hw hfit hN) (oldT_nonempty T)
    N (oldTEquiv T) (N.stellarAll_exact T w hT hw hfit hN hloop) a b

end Network

end MathlibExt.Electrical
