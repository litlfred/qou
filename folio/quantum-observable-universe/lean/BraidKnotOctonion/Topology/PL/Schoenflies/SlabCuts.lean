/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.CutSphere

set_option autoImplicit false

/-!
# Cutting a sphere until it misses a slab

`Strips A φ K J a b`: between the levels `a` and `b` the set `A` is the union of the convex sets `K j`,
`j ∈ J`, each of which goes from a level `≤ a` to a level `≥ b`. For a triangulated surface without a vertex
between the two levels these are its triangles.

`Triangles.TriSphere.isStandard_of_slab`: to prove that such a sphere is standard it is enough to prove it
for spheres that miss a slab `a' < φ < b'` inside the given one, and that have each property that cuts at
levels between `a` and `b` preserve.

A cut at a new level `c` divides the sphere into `X ∪ D` and `Y ∪ D`, where `X` is below and `Y` above the
plane at some common point `x`. For `X ∪ D` we go on between `c` and `b`, for `Y ∪ D` between `a` and `c`. A
strip through `x` is then lost in both cases, so the number of strips goes down. The levels of the cuts are
all different, so the flat discs never meet.
-/

namespace QOU.MathlibExt.PL

open Finset

variable {ι : Type}

/-- **Between the levels `a` and `b` the set `A` is a union of convex strips** that cross this slab. -/
structure Strips (A : Set (Fin 3 → ℝ)) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (K : ι → Set (Fin 3 → ℝ))
    (J : Finset ι) (a b : ℝ) : Prop where
  convex : ∀ j ∈ J, Convex ℝ (K j)
  sub : ∀ j ∈ J, ∀ x ∈ K j, a < φ x → φ x < b → x ∈ A
  cover : ∀ x ∈ A, a < φ x → φ x < b → ∃ j ∈ J, x ∈ K j
  low : ∀ j ∈ J, ∃ y ∈ K j, φ y ≤ a
  high : ∀ j ∈ J, ∃ y ∈ K j, b ≤ φ y

namespace Strips

variable {A X Y D : Set (Fin 3 → ℝ)} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {K : ι → Set (Fin 3 → ℝ)}
  {J : Finset ι} {a b c l r : ℝ}

/-- A segment takes each value between those at its ends. -/
lemma exists_level {x y : Fin 3 → ℝ} {t : ℝ} (h1 : φ x < t) (h2 : t < φ y) :
    ∃ z ∈ openSegment ℝ x y, φ z = t := by
  have h : 0 < φ y - φ x := by linarith
  refine ⟨((φ y - t) / (φ y - φ x)) • x + ((t - φ x) / (φ y - φ x)) • y,
    ⟨_, _, div_pos (by linarith) h, div_pos (by linarith) h, ?_, rfl⟩, ?_⟩
  · rw [← add_div, show φ y - t + (t - φ x) = φ y - φ x by ring, div_self h.ne']
  · rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, div_mul_eq_mul_div, div_mul_eq_mul_div,
      ← add_div, div_eq_iff h.ne']
    ring

/-- **The strips of one part after a cut.** -/
lemma part (h : Strips A φ K J a b) (hA : A = X ∪ Y) (hX : IsClosed X) (hY : IsClosed Y)
    (hXY : ∀ x ∈ X, x ∈ Y → φ x = c) (hD : ∀ x ∈ D, φ x = c) (hl : a ≤ l) (hr : r ≤ b)
    (hc : c ≤ l ∨ r ≤ c) :
    ∃ J' ⊆ J, Strips (X ∪ D) φ K J' l r ∧ ∀ j ∈ J', ∀ x ∈ K j, l < φ x → φ x < r → x ∈ X := by
  have hfin : {j | j ∈ J ∧ ∀ x ∈ K j, l < φ x → φ x < r → x ∈ X}.Finite :=
    J.finite_toSet.subset fun j hj => hj.1
  have hm : ∀ {j}, j ∈ hfin.toFinset ↔ j ∈ J ∧ ∀ x ∈ K j, l < φ x → φ x < r → x ∈ X := fun {j} => by
    rw [Set.Finite.mem_toFinset]; rfl
  have hne : ∀ x, l < φ x → φ x < r → φ x ≠ c := fun x h1 h2 h3 => by
    rcases hc with h | h <;> linarith
  refine ⟨hfin.toFinset, fun j hj => (hm.1 hj).1,
    ⟨fun j hj => h.convex j (hm.1 hj).1, fun j hj x hx h1 h2 => Or.inl ((hm.1 hj).2 x hx h1 h2),
      fun x hx h1 h2 => ?_, fun j hj => ?_, fun j hj => ?_⟩, fun j hj => (hm.1 hj).2⟩
  · have hxX : x ∈ X := hx.resolve_right fun hD' => hne x h1 h2 (hD x hD')
    obtain ⟨j, hj, hxj⟩ := h.cover x (hA ▸ Or.inl hxX) (hl.trans_lt h1) (h2.trans_le hr)
    refine ⟨j, hm.2 ⟨hj, fun y hy h3 h4 => ?_⟩, hxj⟩
    -- the part of the strip in the slab is connected
    have hcv : Convex ℝ (K j ∩ ({x | l < φ x} ∩ {x | φ x < r})) := (h.convex j hj).inter
      ((convex_halfSpace_gt φ.isLinear l).inter (convex_halfSpace_lt φ.isLinear r))
    rcases isPreconnected_iff_subset_of_disjoint_closed.1 hcv.isPreconnected X Y hX hY
      (fun z hz => hA ▸ h.sub j hj z hz.1 (hl.trans_lt hz.2.1) (hz.2.2.trans_le hr))
      (Set.eq_empty_of_forall_notMem fun z hz => hne z hz.1.2.1 hz.1.2.2 (hXY z hz.2.1 hz.2.2)) with g | g
    · exact g ⟨hy, h3, h4⟩
    · exact absurd (hXY x hxX (g ⟨hxj, h1, h2⟩)) (hne x h1 h2)
  · obtain ⟨y, hy, h1⟩ := h.low j (hm.1 hj).1; exact ⟨y, hy, h1.trans hl⟩
  · obtain ⟨y, hy, h1⟩ := h.high j (hm.1 hj).1; exact ⟨y, hy, hr.trans h1⟩

end Strips

/-- **Cutting a sphere until it misses a slab.** Let `I` be a property of sets that cuts at levels between
`a₀` and `b₀` preserve. If each triangulated sphere with this property that misses a slab between these
levels is standard, then so is each one that has the property and is a union of strips there. -/
theorem Triangles.TriSphere.isStandard_of_slab {b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)}
    {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ} (he : φ e = 1) {a₀ b₀ : ℝ} (I : Set (Fin 3 → ℝ) → Prop)
    (hI : ∀ (X Y D : Set (Fin 3 → ℝ)) (c : ℝ), a₀ < c → c < b₀ → IsCut φ c X Y D → I (X ∪ Y) →
      I (X ∪ D) ∧ I (Y ∪ D))
    (base : ∀ (S : Type) (_ : Fintype S) (Q : Triangles S), Q.TriSphere →
      I (area ℝ Q.P univ) → (∃ a' b', a₀ ≤ a' ∧ a' < b' ∧ b' ≤ b₀ ∧
        ∀ x ∈ area ℝ Q.P univ, ¬ (a' < φ x ∧ φ x < b')) → IsStandard b (area ℝ Q.P univ))
    {S : Type} [Fintype S] {Q : Triangles S} (hQ : Q.TriSphere)
    (hQI : I (area ℝ Q.P univ)) {K : ι → Set (Fin 3 → ℝ)} {J : Finset ι} (hab : a₀ < b₀)
    (hJ : Strips (area ℝ Q.P univ) φ K J a₀ b₀) : IsStandard b (area ℝ Q.P univ) := by
  suffices key : ∀ (n : ℕ) (S : Type) (_ : Fintype S) (Q : Triangles S), Q.TriSphere →
      I (area ℝ Q.P univ) → ∀ (J : Finset ι) (a' b' : ℝ), J.card ≤ n → a₀ ≤ a' → a' < b' → b' ≤ b₀ →
        Strips (area ℝ Q.P univ) φ K J a' b' → IsStandard b (area ℝ Q.P univ) from
    key J.card S _ Q hQ hQI J a₀ b₀ le_rfl le_rfl hab le_rfl hJ
  intro n
  induction n with
  | zero =>
    intro S _ Q hQ hQI J a' b' hn ha hab hb hJ
    refine base S _ Q hQ hQI ⟨a', b', ha, hab, hb, fun x hx h => ?_⟩
    obtain ⟨j, hj, -⟩ := hJ.cover x hx h.1 h.2
    rw [card_eq_zero.1 (Nat.le_zero.1 hn)] at hj
    exact notMem_empty _ hj
  | succ n ih =>
    intro S _ Q hQ hQI J a' b' hn ha hab hb hJ
    rcases J.eq_empty_or_nonempty with rfl | ⟨j₀, hj₀⟩
    · exact ih S _ Q hQ hQI ∅ a' b' (by simp) ha hab hb hJ
    haveI := (Fintype.equivFin S).decidableEq
    -- a level without a vertex
    obtain ⟨c, ⟨hac, hcb⟩, hc⟩ : ∃ c ∈ Set.Ioo a' b', c ∉ Set.range fun x : S × Fin 3 => φ (Q.P x.1 x.2) :=
      ((Set.Ioo_infinite hab).diff (Set.finite_range _)).nonempty
    obtain ⟨y, hy, hy'⟩ := hJ.low j₀ hj₀
    obtain ⟨y₂, hy₂, hy₂'⟩ := hJ.high j₀ hj₀
    obtain ⟨z, hz, hzc⟩ := Strips.exists_level (φ := φ) (hy'.trans_lt hac) (hcb.trans_le hy₂')
    have hzA := hJ.sub j₀ hj₀ z ((hJ.convex j₀ hj₀).openSegment_subset hy hy₂ hz)
      (by rw [hzc]; exact hac) (by rw [hzc]; exact hcb)
    obtain ⟨S₁, S₂, _, _, _, _, Q₁, Q₂, X, Y, D, h₁, h₂, hA, a₁, a₂, cut, hstd⟩ :=
      hQ.exists_cut he (c := c) (fun t k h => hc ⟨(t, k), h⟩) ⟨z, hzA, hzc⟩
    obtain ⟨i₁, i₂⟩ := hI X Y D c (ha.trans_lt hac) (hcb.trans_le hb) cut (hA ▸ hQI)
    have hXY : ∀ x ∈ X, x ∈ Y → φ x = c := fun x hx hy => cut.level x (cut.inter ⟨hx, hy⟩)
    obtain ⟨J₁, s₁, t₁, u₁⟩ := hJ.part (l := c) (r := b') hA cut.closedX cut.closedY hXY cut.level hac.le
      le_rfl (Or.inl le_rfl)
    obtain ⟨J₂, s₂, t₂, u₂⟩ := hJ.part (l := a') (r := c) (hA.trans (Set.union_comm _ _)) cut.closedY
      cut.closedX (fun x hx hy => hXY x hy hx) cut.level le_rfl hcb.le (Or.inr le_rfl)
    -- the strip through a common point is lost
    obtain ⟨x, ⟨hxX, hxY⟩, hY, hX⟩ := cut.side
    have hxc := hXY x hxX hxY
    obtain ⟨j, hj, hxj⟩ := hJ.cover x (hA ▸ Or.inl hxX) (by rw [hxc]; exact hac) (by rw [hxc]; exact hcb)
    have hj₁ : j ∉ J₁ := fun h => by
      obtain ⟨w, hw, hw'⟩ := hJ.high j hj
      obtain ⟨v, hv, hvm⟩ := Strips.exists_level (φ := φ) (x := x) (y := w) (t := (c + b') / 2)
        (by rw [hxc]; linarith) (by linarith)
      have hvK := (hJ.convex j hj).openSegment_subset hxj hw hv
      refine hX v (by rw [hvm]; linarith) fun p hp => u₁ j h p
        ((hJ.convex j hj).openSegment_subset hxj hvK hp) ?_ ?_ <;>
      · obtain ⟨r, s, hr, hs, hrs, rfl⟩ := hp
        rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, hxc, hvm]
        obtain rfl : r = 1 - s := by linarith
        nlinarith
    have hj₂ : j ∉ J₂ := fun h => by
      obtain ⟨w, hw, hw'⟩ := hJ.low j hj
      obtain ⟨v, hv, hvm⟩ := Strips.exists_level (φ := φ) (x := w) (y := x) (t := (a' + c) / 2)
        (by linarith) (by rw [hxc]; linarith)
      have hvK := (hJ.convex j hj).openSegment_subset hw hxj hv
      refine hY v (by rw [hvm]; linarith) fun p hp => u₂ j h p
        ((hJ.convex j hj).openSegment_subset hxj hvK hp) ?_ ?_ <;>
      · obtain ⟨r, s, hr, hs, hrs, rfl⟩ := hp
        rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, hxc, hvm]
        obtain rfl : r = 1 - s := by linarith
        nlinarith
    have card : ∀ {J' : Finset ι}, J' ⊆ J → j ∉ J' → J'.card ≤ n := fun hs h => by
      have := card_lt_card (Finset.ssubset_iff_subset_ne.2 ⟨hs, fun e => h (e ▸ hj)⟩)
      omega
    rw [hA]
    refine hstd b ?_ ?_
    · rw [← a₁]
      exact ih S₁ _ Q₁ h₁ (a₁ ▸ i₁) J₁ c b' (card s₁ hj₁) (ha.trans hac.le) hcb hb (a₁ ▸ t₁)
    · rw [← a₂]
      exact ih S₂ _ Q₂ h₂ (a₂ ▸ i₂) J₂ a' c (card s₂ hj₂) ha hac (hcb.le.trans hb) (a₂ ▸ t₂)

end QOU.MathlibExt.PL
