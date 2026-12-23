/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Triple

set_option autoImplicit false

/-!
# Towers of descending polygons

A **tower** for a linear functional `f` is a link whose components are stacked: all of a component lies above all of the
next ones, and each component descends from its first vertex to its last one, and then closes up by one edge
(`IsTower`).

* `IsTower.drop`: if a component has more than three vertices, its second vertex can be removed. The triangle that
  is swept meets no other edge; for the closing edge this holds because the link is embedded.
* `IsTower.exists_triangles`: so a tower has the type of a tower of triangles.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- The edges of closed polygons with the vertices `p i 0, …, p i (k i)`. -/
def loopEdges {n : ℕ} (k : Fin n → ℕ) (p : Fin n → ℕ → Fin 3 → ℝ) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  {e | ∃ i, (∃ j < k i, e = (p i j, p i (j + 1))) ∨ e = (p i (k i), p i 0)}

/-- **A tower**: stacked descending polygons. -/
structure IsTower (f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) {n : ℕ} (k : Fin n → ℕ) (p : Fin n → ℕ → Fin 3 → ℝ)
    (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop where
  two : ∀ i, 2 ≤ k i
  desc : ∀ i j j', j < j' → j' ≤ k i → f (p i j') < f (p i j)
  stack : ∀ i i' j j', i < i' → j ≤ k i → j' ≤ k i' → f (p i' j') < f (p i j)
  edges : L.dedges = loopEdges k p

lemma lin_le {f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {u v z : Fin 3 → ℝ} {m : ℝ} (hu : f u ≤ m) (hv : f v ≤ m)
    (h : z ∈ segment ℝ u v) : f z ≤ m :=
  ((convex_Iic m).linear_preimage f).segment_subset hu hv h

lemma lin_ge {f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {u v z : Fin 3 → ℝ} {m : ℝ} (hu : m ≤ f u) (hv : m ≤ f v)
    (h : z ∈ segment ℝ u v) : m ≤ f z :=
  ((convex_Ici m).linear_preimage f).segment_subset hu hv h

/-- An edge from the top corner of a triangle to a point below the triangle leaves the triangle through the opposite
side. -/
lemma exists_opposite {f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {a b x l z : Fin 3 → ℝ} (hx : f x < f a) (hb : f b < f x)
    (hl : f l < f b) (hz : z ∈ convexHull ℝ {a, b, x}) (hz' : z ∈ segment ℝ l a) (hza : z ≠ a) :
    ∃ w ∈ segment ℝ x b, w ∈ segment ℝ l a := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, e⟩ := mem_tri.1 hz
  obtain ⟨t, r, ht, hr, htr, e'⟩ := hz'
  have hα : 0 < β + γ := by
    rcases (add_nonneg h2 h3).lt_or_eq with h | h
    · exact h
    · exfalso; apply hza
      have hβ : β = 0 := by linarith
      have hγ : γ = 0 := by linarith
      have hα : α = 1 := by linarith
      rw [← e, hβ, hγ, hα]; module
  obtain rfl : r = 1 - t := by linarith
  obtain rfl : α = 1 - (β + γ) := by linarith
  set w := (β + γ)⁻¹ • (β • b + γ • x) with hw
  have hwe : (β + γ) • w = β • b + γ • x := by rw [hw, smul_smul, mul_inv_cancel₀ hα.ne', one_smul]
  have hwx : w ∈ segment ℝ x b := ⟨(β + γ)⁻¹ * γ, (β + γ)⁻¹ * β, by positivity, by positivity,
    by rw [← mul_add, add_comm γ, inv_mul_cancel₀ hα.ne'], by rw [hw]; module⟩
  -- `w` lies on the ray from `a` through `l`
  have hray : (β + γ) • (w - a) = t • (l - a) := by
    have : (1 - (β + γ)) • a + β • b + γ • x = t • l + (1 - t) • a := by rw [e, e']
    rw [smul_sub, hwe]
    calc β • b + γ • x - (β + γ) • a = ((1 - (β + γ)) • a + β • b + γ • x) - a := by module
      _ = t • l + (1 - t) • a - a := by rw [this]
      _ = _ := by module
  refine ⟨w, hwx, ?_⟩
  have hs : t ≤ β + γ := by
    by_contra hlt
    have hlt := not_le.1 hlt
    have h5 := congrArg f hray
    rw [map_smul, map_smul, map_sub, map_sub, smul_eq_mul, smul_eq_mul] at h5
    have h6 : f b ≤ f w := lin_ge hb.le le_rfl hwx
    nlinarith [mul_pos (sub_pos.2 hlt) (show 0 < f a - f l by linarith),
      mul_nonneg hα.le (show 0 ≤ f w - f l by linarith), mul_pos hα (show 0 < f w - f l by linarith)]
  refine ⟨(β + γ)⁻¹ * t, 1 - (β + γ)⁻¹ * t, by positivity, ?_, by ring, ?_⟩
  · rw [sub_nonneg, inv_mul_le_iff₀ hα, mul_one]; exact hs
  · have : w - a = ((β + γ)⁻¹ * t) • (l - a) := by
      rw [mul_smul, ← hray, smul_smul, inv_mul_cancel₀ hα.ne', one_smul]
    calc _ = ((β + γ)⁻¹ * t) • (l - a) + a := by module
      _ = w := by rw [← this]; module

namespace IsTower

variable {f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {n : ℕ} {k : Fin n → ℕ} {p : Fin n → ℕ → Fin 3 → ℝ}
  {L : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma le (h : IsTower f k p L) {i : Fin n} {j j' : ℕ} (hj : j ≤ j') (hj' : j' ≤ k i) : f (p i j') ≤ f (p i j) := by
  rcases hj.eq_or_lt with rfl | hj
  · exact le_rfl
  · exact (h.desc i j j' hj hj').le

/-- **Remove the second vertex** of a component with more than three vertices. -/
theorem drop (h : IsTower f k p L) {i : Fin n} (hi : 3 ≤ k i) : ∃ p' L', DeltaEquiv L L' ∧
    IsTower f (Function.update k i (k i - 1)) p' L' := by
  classical
  set a := p i 0
  set x := p i 1
  set b := p i 2
  have hxa : f x < f a := h.desc i 0 1 (by omega) (by omega)
  have hbx : f b < f x := h.desc i 1 2 (by omega) (by omega)
  have hlb : f (p i (k i)) < f b := h.desc i 2 (k i) (by omega) le_rfl
  set S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) := {e | ∃ i', i' ≠ i ∧ ((∃ j < k i', e = (p i' j, p i' (j + 1))) ∨
    e = (p i' (k i'), p i' 0))} ∪ {e | (∃ j, 2 ≤ j ∧ j < k i ∧ e = (p i j, p i (j + 1))) ∨ e = (p i (k i), a)}
    with hS
  have hL : L.dedges = insert (a, x) (insert (x, b) S) := by
    rw [h.edges]
    ext e
    constructor
    · rintro ⟨i', he⟩
      by_cases hii : i' = i
      · subst hii
        rcases he with ⟨j, hj, rfl⟩ | rfl
        · rcases j with _ | _ | j
          · exact Or.inl rfl
          · exact Or.inr (Or.inl rfl)
          · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨j + 2, by omega, hj, rfl⟩)))
        · exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))
      · exact Or.inr (Or.inr (Or.inl ⟨i', hii, he⟩))
    · rintro (rfl | rfl | ⟨i', -, he⟩ | ⟨j, -, hj, rfl⟩ | rfl)
      · exact ⟨i, Or.inl ⟨0, by omega, rfl⟩⟩
      · exact ⟨i, Or.inl ⟨1, by omega, rfl⟩⟩
      · exact ⟨i', he⟩
      · exact ⟨i, Or.inl ⟨j, hj, rfl⟩⟩
      · exact ⟨i, Or.inr rfl⟩
  have hbot : ∀ z ∈ convexHull ℝ {a, b, x}, f z ≤ f b → z = b := by
    intro z hz hle
    refine hull_bot (f := f.toAffineMap) (p := b) (T := {a, x}) ?_ (by rwa [insert_comm] at hz) hle
    rintro t (rfl | rfl)
    · exact hbx.trans hxa
    · exact hbx
  have htop : ∀ z ∈ convexHull ℝ {a, b, x}, f z ≤ f a := by
    intro z hz
    have : convexHull ℝ {a, b, x} ⊆ f ⁻¹' Iic (f a) := by
      refine convexHull_min ?_ ((convex_Iic _).linear_preimage f)
      rintro _ (rfl | rfl | rfl)
      exacts [le_refl (f a), (hbx.trans hxa).le, hxa.le]
    exact this hz
  have hclean : Clean a b x S := by
    rintro e (⟨i', hii, he⟩ | ⟨j, hj2, hj, rfl⟩ | rfl) z hz hz'
    · -- another component
      have hends : ∃ j j', j ≤ k i' ∧ j' ≤ k i' ∧ e = (p i' j, p i' j') := by
        rcases he with ⟨j, hj, rfl⟩ | rfl
        exacts [⟨j, j + 1, hj.le, hj, rfl⟩, ⟨k i', 0, le_rfl, Nat.zero_le _, rfl⟩]
      obtain ⟨j, j', hj, hj', rfl⟩ := hends
      rcases lt_or_gt_of_ne hii with hlt | hlt
      · exfalso
        have e1 := h.stack i' i j 0 hlt hj (Nat.zero_le _)
        have e2 := h.stack i' i j' 0 hlt hj' (Nat.zero_le _)
        have := lin_ge (f := f) (m := min (f (p i' j)) (f (p i' j'))) (min_le_left _ _) (min_le_right _ _) hz'
        exact absurd (htop z hz) (not_le.2 ((lt_min e1 e2).trans_le this))
      · exact Or.inr (hbot z hz (lin_le (h.stack i i' 2 j hlt (by omega) hj).le
          (h.stack i i' 2 j' hlt (by omega) hj').le hz'))
    · exact Or.inr (hbot z hz (lin_le (h.le hj2 hj.le) (h.le (by omega) hj) hz'))
    · -- the closing edge
      by_contra hne
      push_neg at hne
      obtain ⟨w, hw, hw'⟩ := exists_opposite hxa hbx hlb hz hz' hne.1
      have e1 : (x, b) ∈ L.dedges := by rw [hL]; exact Or.inr (Or.inl rfl)
      have e2 : (p i (k i), a) ∈ L.dedges := by rw [hL]; exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))
      have hef : (x, b) ≠ (p i (k i), a) := fun e => (hbx.trans hxa).ne (congrArg f (congrArg Prod.snd e))
      rcases dedges_meet e1 e2 hef hw hw' with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact hlb.ne (congrArg f (h2.symm.trans h1))
      · exact hxa.ne (congrArg f (h1.symm.trans h2))
  have hab : a ≠ b := fun e => (hbx.trans hxa).ne (congrArg f e).symm
  obtain ⟨L', hd, hL'⟩ := exists_remove hL hab hclean
  refine ⟨Function.update p i fun j => if j = 0 then p i 0 else p i (j + 1), L',
    Relation.EqvGen.symm _ _ hd.deltaEquiv, ?_, ?_, ?_, ?_⟩
  · intro i'
    by_cases hii : i' = i
    · subst hii; rw [Function.update_self]; omega
    · rw [Function.update_of_ne hii]; exact h.two i'
  · intro i' j j' hj hj'
    by_cases hii : i' = i
    · subst hii
      rw [Function.update_self] at hj' ⊢
      rw [if_neg (by omega)]
      split_ifs with h0
      · exact h.desc _ _ _ (by omega) (by omega)
      · exact h.desc _ _ _ (by omega) (by omega)
    · rw [Function.update_of_ne hii] at hj' ⊢; exact h.desc i' j j' hj hj'
  · intro i₁ i₂ j j' hlt hj hj'
    have key : ∀ i' j, j ≤ Function.update k i (k i - 1) i' → ∃ j₀ ≤ k i',
        Function.update p i (fun j => if j = 0 then p i 0 else p i (j + 1)) i' j = p i' j₀ := by
      intro i' j hj
      by_cases hii : i' = i
      · subst hii
        rw [Function.update_self] at hj ⊢
        split_ifs with h0
        · exact ⟨0, Nat.zero_le _, rfl⟩
        · exact ⟨j + 1, by omega, rfl⟩
      · rw [Function.update_of_ne hii] at hj ⊢; exact ⟨j, hj, rfl⟩
    obtain ⟨j₁, h1, e1⟩ := key i₁ j hj
    obtain ⟨j₂, h2, e2⟩ := key i₂ j' hj'
    rw [e1, e2]; exact h.stack _ _ _ _ hlt h1 h2
  · rw [hL']
    ext e
    constructor
    · rintro (rfl | ⟨i', hii, he⟩ | ⟨j, hj2, hj, rfl⟩ | rfl)
      · exact ⟨i, Or.inl ⟨0, by rw [Function.update_self]; omega, by rw [Function.update_self]; rfl⟩⟩
      · exact ⟨i', by rw [Function.update_of_ne hii, Function.update_of_ne hii]; exact he⟩
      · refine ⟨i, Or.inl ⟨j - 1, by rw [Function.update_self]; omega, ?_⟩⟩
        rw [Function.update_self, if_neg (by omega), if_neg (by omega), show j - 1 + 1 = j by omega]
      · refine ⟨i, Or.inr ?_⟩
        rw [Function.update_self, Function.update_self, if_neg (by omega), if_pos rfl, show k i - 1 + 1 = k i by omega]
    · rintro ⟨i', he⟩
      by_cases hii : i' = i
      · subst hii
        rw [Function.update_self, Function.update_self] at he
        rcases he with ⟨j, hj, rfl⟩ | rfl
        · rcases j with _ | j
          · exact Or.inl (by rw [if_pos rfl, if_neg (by omega)])
          · refine Or.inr (Or.inr (Or.inl ⟨j + 2, by omega, by omega, ?_⟩))
            rw [if_neg (by omega), if_neg (by omega)]
        · refine Or.inr (Or.inr (Or.inr ?_))
          rw [if_neg (by omega), if_pos rfl, show k i' - 1 + 1 = k i' by omega]
      · rw [Function.update_of_ne hii, Function.update_of_ne hii] at he
        exact Or.inr (Or.inl ⟨i', hii, he⟩)

/-- **A tower has the type of a tower of triangles.** -/
theorem exists_triangles (h : IsTower f k p L) : ∃ p' L', DeltaEquiv L L' ∧ IsTower f (fun _ : Fin n => 2) p' L' := by
  induction hN : ∑ i, k i using Nat.strong_induction_on generalizing k p L with
  | _ N ih =>
  by_cases hk : ∃ i, 3 ≤ k i
  · obtain ⟨i, hi⟩ := hk
    obtain ⟨p₁, L₁, h1, h2⟩ := h.drop hi
    have hlt : ∑ i', Function.update k i (k i - 1) i' < N := by
      rw [← hN]
      refine Finset.sum_lt_sum (fun j _ => ?_) ⟨i, Finset.mem_univ i, by rw [Function.update_self]; omega⟩
      by_cases hj : j = i
      · subst hj; rw [Function.update_self]; omega
      · rw [Function.update_of_ne hj]
    obtain ⟨p', L', h3, h4⟩ := ih _ hlt h2 rfl
    exact ⟨p', L', Relation.EqvGen.trans _ _ _ h1 h3, h4⟩
  · push_neg at hk
    have : k = fun _ => 2 := funext fun i => le_antisymm (by have := hk i; omega) (h.two i)
    subst this
    exact ⟨p, L, Relation.EqvGen.refl _, h⟩

end IsTower

end QOU.MathlibExt.PL
