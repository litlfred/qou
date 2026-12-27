/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.PolytopeCut
import BraidKnotOctonion.Topology.PL.Schoenflies.Shift
import Mathlib.Analysis.Convex.Combination
import Mathlib.LinearAlgebra.AffineSpace.Basis

set_option autoImplicit false

/-!
# Pushing a facet of a simplex across the simplex

Let `Δ` be a full-dimensional simplex with a chosen vertex `o`, and let `F` be the facet opposite
`o`. Let `X` be a finite union of polytopes that meets `Δ` only in the relative boundary of `F`.
`exists_facetPush`: some compactly supported PL homeomorphism of the whole space fixes `X`
pointwise and carries `F` onto the union of the other facets.

This is the elementary move of the piecewise-linear Schönflies theorem (J. W. Alexander, *On the
subdivision of 3-space by a polyhedron*, 1924): a surface `X ∪ F` is replaced by the surface that
runs around the other side of `Δ`. It holds in every dimension and over every strict ordered field.

## Why it holds

Let `c` be the centroid of `F` and `w = o - c`. For `0 < κ < 1` the bipyramid over `F` whose
apexes lie slightly beyond `o` and slightly behind `c` is given by the inequalities
`0 ≤ n λᵢ + κ λₒ` and `0 ≤ n λᵢ + κ⁻¹ λₒ`, where `λ` are barycentric coordinates and `n` is the
number of vertices of `F`. The shift along `w` by the minimum of these functions moves `c` to `o`,
is linear along each ray from `c`, and fixes everything outside the bipyramid. So it carries the
cone `F` from `c` over `∂F` onto the cone from `o` over `∂F`, which is the union of the other
facets. As `κ` tends to `0` the bipyramid shrinks to `Δ`, and a linear bound on each polytope of `X`
shows that for small `κ` its interior misses `X` (`exists_wedge`).
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- An affine function is bounded above on a polytope. -/
lemma exists_upper_bound (V : Finset E) (g : E →ᵃ[𝕜] 𝕜) :
    ∃ K : 𝕜, 0 < K ∧ ∀ x ∈ convexHull 𝕜 (V : Set E), g x ≤ K := by
  obtain ⟨K, hK, h⟩ := exists_linear_bound V (AffineMap.const 𝕜 E 1) g
    (fun _ _ => by simp) (fun _ _ h => by simp at h)
  exact ⟨K, hK, fun x hx => by simpa using h x hx⟩

section Wedge

variable {J : Type*} [Fintype J] [Nonempty J]

omit [Nonempty J] in
/-- Finitely many affine functions have a common upper bound on a polytope. -/
lemma exists_upper_bound_family (V : Finset E) (L : J → E →ᵃ[𝕜] 𝕜) :
    ∃ K : 𝕜, 0 < K ∧ ∀ x ∈ convexHull 𝕜 (V : Set E), ∀ i, L i x ≤ K := by
  choose K hK h using fun i => exists_upper_bound V (L i)
  refine ⟨1 + ∑ i, K i, ?_, fun x hx i => ?_⟩
  · have := Finset.sum_nonneg fun i (_ : i ∈ Finset.univ) => (hK i).le
    linarith
  · have := Finset.single_le_sum (f := K) (fun i _ => (hK i).le) (Finset.mem_univ i)
    linarith [h i x hx]

/-- **Thin wedges miss a polytope.** Suppose a polytope meets the cone `{0 ≤ s, 0 ≤ Lᵢ}` only where
`s = 0` and some `Lᵢ = 0`. Then for all small `κ > 0` it misses the open set on which every
`Lᵢ + κ s` and every `Lᵢ + κ⁻¹ s` is positive. -/
theorem exists_wedge [DecidableEq E] (V : Finset E) (s : E →ᵃ[𝕜] 𝕜) (L : J → E →ᵃ[𝕜] 𝕜)
    (H : ∀ x ∈ convexHull 𝕜 (V : Set E), 0 ≤ s x → (∀ i, 0 ≤ L i x) →
      s x = 0 ∧ ∃ i, L i x = 0) :
    ∃ κ₀ : 𝕜, 0 < κ₀ ∧ ∀ κ : 𝕜, 0 < κ → κ ≤ κ₀ → ∀ x ∈ convexHull 𝕜 (V : Set E),
      ∃ i, L i x + κ * s x ≤ 0 ∨ L i x + κ⁻¹ * s x ≤ 0 := by
  obtain ⟨M₁, hM₁, hs⟩ := exists_upper_bound V s
  obtain ⟨M₂, hM₂, hL⟩ := exists_upper_bound_family V L
  set M := M₁ + M₂ with hM
  -- `W` spans `convexHull V × [0, M]`
  set W : Finset (E × 𝕜) := V ×ˢ ({0, M} : Finset 𝕜) with hW
  have hWm : ∀ (x : E) (t : 𝕜), x ∈ convexHull 𝕜 (V : Set E) → 0 ≤ t → t ≤ M →
      (x, t) ∈ convexHull 𝕜 (W : Set (E × 𝕜)) := by
    intro x t hx h0 h1
    rw [hW, Finset.coe_product, convexHull_prod]
    refine ⟨hx, ?_⟩
    simp only [Finset.coe_insert, Finset.coe_singleton, convexHull_pair]
    rw [segment_eq_Icc (by linarith)]
    exact ⟨h0, h1⟩
  have hWx : ∀ p ∈ convexHull 𝕜 (W : Set (E × 𝕜)),
      p.1 ∈ convexHull 𝕜 (V : Set E) ∧ 0 ≤ p.2 := by
    intro p hp
    rw [hW, Finset.coe_product, convexHull_prod] at hp
    refine ⟨hp.1, ?_⟩
    have := hp.2
    simp only [Finset.coe_insert, Finset.coe_singleton, convexHull_pair] at this
    rw [segment_eq_Icc (by linarith)] at this
    exact this.1
  set π₁ : E × 𝕜 →ᵃ[𝕜] E := (LinearMap.fst 𝕜 E 𝕜).toAffineMap with hπ₁
  set π₂ : E × 𝕜 →ᵃ[𝕜] 𝕜 := (LinearMap.snd 𝕜 E 𝕜).toAffineMap with hπ₂
  -- above: `s ≤ K t` once `0 ≤ s` and `0 ≤ Lᵢ + t`
  obtain ⟨W₁, hW₁⟩ := exists_finset_convexHull_inter Finset.univ W
    (fun i : Option J => i.elim (s.comp π₁) fun i => (L i).comp π₁ + π₂)
  have hm₁ : ∀ x t, (x, t) ∈ convexHull 𝕜 (W₁ : Set (E × 𝕜)) ↔
      (x, t) ∈ convexHull 𝕜 (W : Set (E × 𝕜)) ∧ 0 ≤ s x ∧ ∀ i, 0 ≤ L i x + t := by
    intro x t
    rw [← hW₁]
    simp [Option.forall, hπ₁, hπ₂]
  obtain ⟨K₁, hK₁, hb₁⟩ := exists_linear_bound W₁ π₂ (s.comp π₁)
    (fun p hp => (hWx p ((hm₁ p.1 p.2).mp hp).1).2)
    (fun p hp h0 => by
      obtain ⟨hp1, hp2, hp3⟩ := (hm₁ p.1 p.2).mp hp
      have h0' : p.2 = 0 := h0
      exact (H p.1 (hWx p hp1).1 hp2 fun i => by simpa [h0'] using hp3 i).1.le)
  -- below: `t ≤ K (-s)` once `s ≤ 0` and `t ≤ Lᵢ`
  obtain ⟨W₂, hW₂⟩ := exists_finset_convexHull_inter Finset.univ W
    (fun i : Option J => i.elim (-(s.comp π₁)) fun i => (L i).comp π₁ - π₂)
  have hm₂ : ∀ x t, (x, t) ∈ convexHull 𝕜 (W₂ : Set (E × 𝕜)) ↔
      (x, t) ∈ convexHull 𝕜 (W : Set (E × 𝕜)) ∧ s x ≤ 0 ∧ ∀ i, t ≤ L i x := by
    intro x t
    rw [← hW₂]
    simp [Option.forall, hπ₁, hπ₂]
  obtain ⟨K₂, hK₂, hb₂⟩ := exists_linear_bound W₂ (-(s.comp π₁)) π₂
    (fun p hp => by
      have := ((hm₂ p.1 p.2).mp hp).2.1
      simpa [hπ₁] using this)
    (fun p hp h0 => by
      obtain ⟨hp1, -, hp3⟩ := (hm₂ p.1 p.2).mp hp
      have h0' : s p.1 = 0 := by simpa [hπ₁] using h0
      obtain ⟨hx, ht⟩ := hWx p hp1
      obtain ⟨-, i, hi⟩ := H p.1 hx h0'.ge fun i => ht.trans (hp3 i)
      exact (hp3 i).trans hi.le)
  refine ⟨min 1 (min (K₁⁻¹ / 2) (K₂⁻¹ / 2)), by positivity, fun κ hκ hκ₀ x hx => ?_⟩
  have hκ1 : κ ≤ 1 := hκ₀.trans (min_le_left _ _)
  have hκK₁ : K₁ * κ < 1 := by
    have h := hκ₀.trans ((min_le_right _ _).trans (min_le_left _ _))
    calc K₁ * κ ≤ K₁ * (K₁⁻¹ / 2) := mul_le_mul_of_nonneg_left h hK₁.le
      _ = 1 / 2 := by linear_combination (1 / 2 : 𝕜) * mul_inv_cancel₀ hK₁.ne'
      _ < 1 := by norm_num
  have hκK₂ : K₂ * κ < 1 := by
    have h := hκ₀.trans ((min_le_right _ _).trans (min_le_right _ _))
    calc K₂ * κ ≤ K₂ * (K₂⁻¹ / 2) := mul_le_mul_of_nonneg_left h hK₂.le
      _ = 1 / 2 := by linear_combination (1 / 2 : 𝕜) * mul_inv_cancel₀ hK₂.ne'
      _ < 1 := by norm_num
  by_contra hcon
  push_neg at hcon
  obtain ⟨i₀⟩ := ‹Nonempty J›
  rcases lt_or_ge (s x) 0 with hneg | hpos
  · -- below the facet
    set t := κ⁻¹ * (-s x) with ht
    have ht0 : 0 < t := mul_pos (inv_pos.mpr hκ) (by linarith)
    have htL : ∀ i, t ≤ L i x := fun i => by
      have := (hcon i).2
      rw [ht]; linarith
    have htM : t ≤ M := by linarith [htL i₀, hL x hx i₀]
    have := hb₂ (x, t) ((hm₂ x t).mpr ⟨hWm x t hx ht0.le htM, hneg.le, htL⟩)
    have h2 : t ≤ K₂ * (-s x) := by simpa [hπ₁, hπ₂] using this
    have h3 : -s x = κ * t := by rw [ht, mul_inv_cancel_left₀ hκ.ne']
    rw [h3, ← mul_assoc] at h2
    nlinarith
  · -- above the facet
    have h0 : 0 ≤ κ * s x := mul_nonneg hκ.le hpos
    have h1 : κ * s x ≤ M := by
      have := mul_le_mul_of_nonneg_right hκ1 hpos
      linarith [hs x hx]
    have := hb₁ (x, κ * s x)
      ((hm₁ x _).mpr ⟨hWm x _ hx h0 h1, hpos, fun i => (hcon i).1.le⟩)
    have h2 : s x ≤ K₁ * (κ * s x) := by simpa [hπ₁, hπ₂] using this
    have h3 : s x = 0 := by
      by_contra hne
      have : 0 < s x := lt_of_le_of_ne hpos (Ne.symm hne)
      nlinarith
    have h4 : ∀ i, 0 < L i x := fun i => by simpa [h3] using (hcon i).1
    obtain ⟨-, i, hi⟩ := H x hx hpos fun i => (h4 i).le
    exact absurd hi (h4 i).ne'

end Wedge

section Facet

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (b : AffineBasis ι 𝕜 E)

/-- The facet of the simplex on `b` opposite the vertex `b i`. -/
def facet (i : ι) : Set E := convexHull 𝕜 (b '' {i}ᶜ)

/-- The facet opposite `b i` in barycentric coordinates. -/
lemma mem_facet_iff (i : ι) (x : E) :
    x ∈ facet b i ↔ b.coord i x = 0 ∧ ∀ j, 0 ≤ b.coord j x := by
  constructor
  · intro hx
    refine convexHull_min (t := {x | b.coord i x = 0 ∧ ∀ j, 0 ≤ b.coord j x}) ?_ ?_ hx
    · rintro _ ⟨j, hj, rfl⟩
      refine ⟨b.coord_apply_ne (Ne.symm hj), fun k => ?_⟩
      rw [b.coord_apply]
      split_ifs <;> norm_num
    · have h1 : Convex 𝕜 {x | b.coord i x = 0} := (convex_singleton (0 : 𝕜)).affine_preimage _
      have h2 : Convex 𝕜 (⋂ j, {x | 0 ≤ b.coord j x}) :=
        convex_iInter fun j => (convex_Ici (0 : 𝕜)).affine_preimage (b.coord j)
      convert h1.inter h2 using 1
      ext; simp
  · rintro ⟨h0, h⟩
    rw [← b.linear_combination_coord_eq_self x,
      ← Finset.sum_erase Finset.univ (a := i) (by rw [h0, zero_smul])]
    refine (convex_convexHull 𝕜 _).sum_mem (fun j _ => h j) ?_ fun j hj => ?_
    · rw [Finset.sum_erase Finset.univ (f := fun j => b.coord j x) h0, b.sum_coord_apply_eq_one]
    · exact subset_convexHull 𝕜 _ ⟨j, by simpa using hj, rfl⟩

variable {b}

/-- A sum over all indices, with the term at `o` split off. -/
lemma sum_eq_add_sum_ne {M : Type*} [AddCommMonoid M] (o : ι)
    (g : ι → M) : ∑ i, g i = g o + ∑ i : {i : ι // i ≠ o}, g i := by
  rw [← Finset.add_sum_erase _ g (Finset.mem_univ o)]
  congr 1
  exact Finset.sum_subtype _ (by simp) g

/-- **Pushing a facet across a simplex.** Let `F` be the facet opposite the vertex `o` of a
full-dimensional simplex, and let `X` be a finite family of polytopes meeting the simplex only in
points that lie both on `F` and on another facet. Then a compactly supported PL homeomorphism of the
whole space fixes every polytope of the family pointwise and carries `F` onto the union of the other
facets. -/
theorem exists_facetPush [DecidableEq E] [Nontrivial ι] (o : ι) (X : Finset (Finset E))
    (hX : ∀ V ∈ X, convexHull 𝕜 (V : Set E) ∩ convexHull 𝕜 (range b) ⊆
      facet b o ∩ ⋃ i ∈ ({o}ᶜ : Set ι), facet b i) :
    ∃ h : E ≃ E, IsCompactPL 𝕜 h ∧ (∀ V ∈ X, ∀ x ∈ convexHull 𝕜 (V : Set E), h x = x) ∧
      h '' facet b o = ⋃ i ∈ ({o}ᶜ : Set ι), facet b i := by
  let J := {i : ι // i ≠ o}
  haveI : Nonempty J := let ⟨i, hi⟩ := exists_ne o; ⟨⟨i, hi⟩⟩
  set n : 𝕜 := (Fintype.card J : 𝕜) with hn
  have hn0 : 0 < n := by rw [hn]; exact_mod_cast Fintype.card_pos
  set s : E →ᵃ[𝕜] 𝕜 := b.coord o with hs
  set L : J → E →ᵃ[𝕜] 𝕜 := fun i => n • b.coord i with hL
  have hLx : ∀ i x, L i x = n * b.coord i x := fun i x => rfl
  have hone : ∀ x, s x + ∑ i : J, b.coord i x = 1 := fun x => by
    rw [← sum_eq_add_sum_ne o fun i => b.coord i x, b.sum_coord_apply_eq_one]
  have hself : ∀ x, s x • b o + ∑ i : J, b.coord i x • b i = x := fun x =>
    (sum_eq_add_sum_ne o fun i => b.coord i x • b i).symm.trans
      (b.linear_combination_coord_eq_self x)
  -- the centroid of the facet, and the direction to the vertex
  set c : E := ∑ i : J, n⁻¹ • b i with hc
  have hcsum : ∑ _i : J, n⁻¹ = 1 := by
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← hn, mul_inv_cancel₀ hn0.ne']
  set w : E := b o - c with hw
  have hcc : ∀ j, b.coord j c = if j = o then 0 else n⁻¹ := by
    intro j
    rw [hc, affine_sum _ _ _ _ hcsum]
    simp only [b.coord_apply]
    split_ifs with h
    · exact Finset.sum_eq_zero fun i _ => by
        rw [if_neg (by rw [h]; exact Ne.symm i.2), mul_zero]
    · rw [Finset.sum_eq_single (⟨j, h⟩ : J)]
      · simp
      · intro i _ hi
        rw [if_neg (fun h' => hi (Subtype.ext h'.symm)), mul_zero]
      · simp
  have hlin : ∀ j, (b.coord j).linear w = b.coord j (b o) - b.coord j c := fun j => by
    rw [hw, ← vsub_eq_sub, AffineMap.linearMap_vsub, vsub_eq_sub]
  have hsw : s.linear w = 1 := by rw [hs, hlin, hcc]; simp
  have hbw : ∀ i : J, (b.coord i).linear w = -n⁻¹ := fun i => by
    rw [hlin, hcc, if_neg i.2, b.coord_apply_ne i.2, zero_sub]
  have hLw : ∀ i, (L i).linear w = -1 := fun i => by
    change n * (b.coord i).linear w = -1
    rw [hbw, mul_neg, mul_inv_cancel₀ hn0.ne']
  -- a bipyramid thin enough for all of `X`
  have hwedge : ∀ V ∈ X, ∃ κ₀ : 𝕜, 0 < κ₀ ∧ ∀ κ : 𝕜, 0 < κ → κ ≤ κ₀ →
      ∀ x ∈ convexHull 𝕜 (V : Set E), ∃ i, L i x + κ * s x ≤ 0 ∨ L i x + κ⁻¹ * s x ≤ 0 := by
    refine fun V hV => exists_wedge V s L fun x hx h0 hLi => ?_
    have hxΔ : x ∈ convexHull 𝕜 (range b) := by
      rw [b.convexHull_eq_nonneg_coord]
      intro j
      by_cases hj : j = o
      · rw [hj]; exact h0
      · exact nonneg_of_mul_nonneg_right (hLi ⟨j, hj⟩) hn0
    obtain ⟨h1, h2⟩ := hX V hV ⟨hx, hxΔ⟩
    simp only [mem_iUnion] at h2
    obtain ⟨i, hi, h3⟩ := h2
    refine ⟨((mem_facet_iff b o x).mp h1).1, ⟨i, hi⟩, ?_⟩
    rw [hLx, ((mem_facet_iff b i x).mp h3).1, mul_zero]
  choose! κ₀ hκ₀ hκ using hwedge
  obtain ⟨κ, hκ0, hκ1, hκX⟩ : ∃ κ : 𝕜, 0 < κ ∧ κ < 1 ∧ ∀ V ∈ X, κ ≤ κ₀ V := by
    refine ⟨X.fold min (1 / 2) κ₀, ?_, ?_, fun V hV => ?_⟩
    · exact Finset.lt_fold_min _ |>.mpr ⟨by norm_num, hκ₀⟩
    · exact lt_of_le_of_lt ((Finset.fold_min_le _).mpr (Or.inl le_rfl)) (by norm_num)
    · exact (Finset.fold_min_le _).mpr (Or.inr ⟨V, hV, le_rfl⟩)
  -- the functions cutting out the bipyramid
  let β : J ⊕ J → E →ᵃ[𝕜] 𝕜 := Sum.elim (fun i => L i + κ • s) (fun i => L i + κ⁻¹ • s)
  have hβl : ∀ i x, β (Sum.inl i) x = L i x + κ * s x := fun i x => rfl
  have hβr : ∀ i x, β (Sum.inr i) x = L i x + κ⁻¹ * s x := fun i x => rfl
  have hβw : ∀ i, -1 < (β i).linear w := by
    rintro (i | i)
    · change -1 < (L i).linear w + κ * s.linear w
      rw [hLw, hsw]; linarith
    · change -1 < (L i).linear w + κ⁻¹ * s.linear w
      rw [hLw, hsw]; linarith [inv_pos.mpr hκ0]
  have hκ' : 1 < κ⁻¹ := (one_lt_inv₀ hκ0).mpr hκ1
  -- the apexes of the bipyramid
  set p : E := c + (1 - κ)⁻¹ • w with hp
  set q : E := c - (κ⁻¹ - 1)⁻¹ • w with hq
  have hcx : ∀ x (a : 𝕜), ∑ i : J, (b.coord i x + n⁻¹ * (a * s x)) • b i =
      x - s x • b o + (a * s x) • c := by
    intro x a
    simp_rw [add_smul, Finset.sum_add_distrib]
    congr 1
    · rw [eq_sub_iff_add_eq, add_comm]; exact hself x
    · rw [hc, Finset.smul_sum]
      exact Finset.sum_congr rfl fun i _ => by rw [smul_smul, mul_comm]
  have hcs : ∀ x (a : 𝕜), ∑ i : J, (b.coord i x + n⁻¹ * (a * s x)) = 1 - s x + a * s x := by
    intro x a
    rw [Finset.sum_add_distrib, ← Finset.sum_mul, hcsum, one_mul, ← hone x]
    ring
  have hin : ∀ (S : Set E) (z : E) (r a : 𝕜) (x : E), Convex 𝕜 S → (∀ i : J, b i ∈ S) → z ∈ S →
      0 ≤ r → (∀ i, 0 ≤ L i x + a * s x) → r + (1 - s x + a * s x) = 1 →
      r • z + (x - s x • b o + (a * s x) • c) ∈ S := by
    intro S z r a x hS hbS hz hr hLi hr1
    have := hS.sum_mem (t := Finset.univ)
      (w := fun i : Option J => i.elim r fun i => b.coord i x + n⁻¹ * (a * s x))
      (z := fun i : Option J => i.elim z fun i => b i)
      (by
        rintro (_ | i) _
        · exact hr
        · have h := mul_nonneg (inv_nonneg.mpr hn0.le) (hLi i)
          rw [hLx, mul_add, inv_mul_cancel_left₀ hn0.ne'] at h
          exact h)
      (by rw [Fintype.sum_option]; simpa [hcs] using hr1)
      (by
        rintro (_ | i) _
        · exact hz
        · exact hbS i)
    rw [Fintype.sum_option] at this
    simpa [hcx] using this
  refine ⟨shiftEquiv hβw, ⟨isPL_shiftEquiv hβw, isPL_shiftEquiv_symm hβw, ?_⟩, ?_, ?_⟩
  · -- the support is the bipyramid
    refine ⟨insert p (insert q (range b)), ((finite_range b).insert q).insert p, fun x hx => shiftEquiv_eq_self hβw ?_⟩
    by_contra hcon
    push_neg at hcon
    apply hx
    set S := convexHull 𝕜 (insert p (insert q (range b)))
    have hbS : ∀ i : J, b i ∈ S := fun i => subset_convexHull 𝕜 _ (by simp)
    have hpS : p ∈ S := subset_convexHull 𝕜 _ (by simp)
    have hqS : q ∈ S := subset_convexHull 𝕜 _ (by simp)
    rcases le_total 0 (s x) with h | h
    · have h1 := hin S p ((1 - κ) * s x) κ x (convex_convexHull 𝕜 _) hbS hpS
        (mul_nonneg (by linarith) h) (fun i => (hcon (Sum.inl i)).le) (by ring)
      have h2 : ((1 - κ) * s x) • p = ((1 - κ) * s x) • c + s x • w := by
        have : (1 - κ) ≠ 0 := by linarith
        rw [hp, smul_add, smul_smul]
        congr 2
        linear_combination s x * mul_inv_cancel₀ this
      rw [h2, hw] at h1
      convert h1 using 1
      module
    · have h1 := hin S q ((κ⁻¹ - 1) * (-s x)) κ⁻¹ x (convex_convexHull 𝕜 _) hbS hqS
        (mul_nonneg (by linarith) (by linarith)) (fun i => (hcon (Sum.inr i)).le) (by ring)
      have h2 : ((κ⁻¹ - 1) * (-s x)) • q = ((κ⁻¹ - 1) * (-s x)) • c + s x • w := by
        have : (κ⁻¹ - 1) ≠ 0 := by linarith
        rw [hq, smul_sub, smul_smul, mul_right_comm, mul_inv_cancel₀ this, one_mul, neg_smul,
          sub_neg_eq_add]
      rw [h2, hw] at h1
      convert h1 using 1
      module
  · intro V hV x hx
    refine shiftEquiv_eq_self hβw ?_
    obtain ⟨i, h | h⟩ := hκ V hV κ hκ0 (hκX V hV) x hx
    · exact ⟨Sum.inl i, h⟩
    · exact ⟨Sum.inr i, h⟩
  · have hcoord : ∀ (j : ι) (x : E) (t : 𝕜),
        b.coord j (x + t • w) = b.coord j x + t * (b.coord j).linear w := fun j x t =>
      apply_add_smul (b := fun j => b.coord j) (w := w) j x t
    ext y
    simp only [mem_iUnion]
    constructor
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨hx0, hxj⟩ := (mem_facet_iff b o x).mp hx
      rw [shiftEquiv_apply]
      obtain ⟨h0, h1, k, hk⟩ := (shiftAmount_eq_iff β x _).mp rfl
      set t := shiftAmount β x with ht
      have hsx : s x = 0 := hx0
      obtain ⟨i, hi⟩ : ∃ i, L i x ≤ t := by
        rcases k with i | i
        · exact ⟨i, by simpa [hβl, hsx] using hk⟩
        · exact ⟨i, by simpa [hβr, hsx] using hk⟩
      have hle : ∀ i, t ≤ L i x := by
        intro i
        rcases h0.eq_or_lt with h | h
        · rw [← h, hLx]; exact mul_nonneg hn0.le (hxj i)
        · simpa [hβl, hsx] using h1 h (Sum.inl i)
      have hval : ∀ i : J, b.coord i (x + t • w) = n⁻¹ * (L i x - t) := fun i => by
        rw [hcoord, hbw, hLx, mul_sub, inv_mul_cancel_left₀ hn0.ne']; ring
      refine ⟨i, i.2, (mem_facet_iff b i _).mpr ⟨?_, fun j => ?_⟩⟩
      · rw [hval, le_antisymm hi (hle i), sub_self, mul_zero]
      · by_cases hj : j = o
        · have : b.coord o (x + t • w) = t := by
            rw [hcoord, hx0, zero_add]
            change t * s.linear w = t
            rw [hsw, mul_one]
          rw [hj, this]; exact h0
        · rw [hval ⟨j, hj⟩]
          exact mul_nonneg (inv_nonneg.mpr hn0.le) (sub_nonneg.mpr (hle _))
    · rintro ⟨i, hi, hy⟩
      obtain ⟨hyi, hyj⟩ := (mem_facet_iff b i y).mp hy
      set t := s y with ht
      have ht0 : 0 ≤ t := hyj o
      have hval : ∀ i : J, b.coord i (y + (-t) • w) = b.coord i y + n⁻¹ * t := fun i => by
        rw [hcoord, hbw]; ring
      have hs0 : s (y + (-t) • w) = 0 := by
        change b.coord o (y + (-t) • w) = 0
        rw [hcoord]
        change s y + -t * s.linear w = 0
        rw [hsw]; ring
      have hLv : ∀ i, L i (y + (-t) • w) = n * b.coord i y + t := fun i => by
        rw [hLx, hval, mul_add, mul_inv_cancel_left₀ hn0.ne']
      have hamt : shiftAmount β (y + (-t) • w) = t := by
        rw [shiftAmount_eq_iff]
        refine ⟨ht0, fun _ => ?_, Sum.inl ⟨i, hi⟩, ?_⟩
        · rintro (j | j)
          · rw [hβl, hs0, hLv]
            linarith [mul_nonneg hn0.le (hyj j)]
          · rw [hβr, hs0, hLv]
            linarith [mul_nonneg hn0.le (hyj j)]
        · rw [hβl, hs0, hLv, hyi]
          linarith
      refine ⟨y + (-t) • w, (mem_facet_iff b o _).mpr ⟨hs0, fun j => ?_⟩, ?_⟩
      · by_cases hj : j = o
        · rw [hj]; exact hs0.ge
        · rw [hval ⟨j, hj⟩]
          exact add_nonneg (hyj j) (mul_nonneg (inv_nonneg.mpr hn0.le) ht0)
      · rw [shiftEquiv_apply, hamt]
        module

/-- The same move as an ambient equivalence of the two surfaces: `X ∪ F` is ambient PL equivalent
to `X` together with the other facets. -/
theorem ambientPL_facetPush [DecidableEq E] [Nontrivial ι] (o : ι) (X : Finset (Finset E))
    (hX : ∀ V ∈ X, convexHull 𝕜 (V : Set E) ∩ convexHull 𝕜 (range b) ⊆
      facet b o ∩ ⋃ i ∈ ({o}ᶜ : Set ι), facet b i) :
    AmbientPL 𝕜 ((⋃ V ∈ X, convexHull 𝕜 (V : Set E)) ∪ facet b o)
      ((⋃ V ∈ X, convexHull 𝕜 (V : Set E)) ∪ ⋃ i ∈ ({o}ᶜ : Set ι), facet b i) := by
  obtain ⟨h, hh, hfix, hF⟩ := exists_facetPush o X hX
  refine ⟨h, hh, ?_⟩
  rw [image_union, hF]
  congr 1
  have : EqOn h id (⋃ V ∈ X, convexHull 𝕜 (V : Set E)) := by
    intro x hx
    simp only [mem_iUnion] at hx
    obtain ⟨V, hV, hx⟩ := hx
    exact hfix V hV x hx
  rw [this.image_eq, image_id]

end Facet

end QOU.MathlibExt.PL
