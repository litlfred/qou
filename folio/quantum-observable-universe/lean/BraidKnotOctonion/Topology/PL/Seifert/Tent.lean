/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneRefine
import BraidKnotOctonion.Topology.PL.Seifert.GeneralSurface

set_option autoImplicit false

/-!
# Pushing a surface with a tent function

A **tent** is the function `max 0 (min_i (φ i x + d i))` for finitely many linear functions `φ i` and numbers `d i`; the **push** along a
vector `e` is `x ↦ x + tent x • e` (`tentPush`).

* `push_injective` : if `φ i e > -1` for all `i`, the push is injective,
* `exists_affine` : on a triangle that lies on one side of the planes `φ i + d i = 0` and `φ i + d i = φ j + d j`, the push is affine,
* `SeifertSurface.exists_push` : each surface has a subdivision whose image under the push is a surface again; the pushes along `θ e`,
  `0 ≤ θ ≤ 1`, show that the boundaries of the two have the same type.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {ι : Type} [Fintype ι] [Nonempty ι] (φ : ι → (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (d : ι → ℝ) (e : Fin 3 → ℝ)

/-- The tent function. -/
def tent (x : Fin 3 → ℝ) : ℝ := max 0 (Finset.univ.inf' Finset.univ_nonempty fun i => φ i x + d i)

/-- The push along `e`. -/
def tentPush (x : Fin 3 → ℝ) : Fin 3 → ℝ := x + tent φ d x • e

variable {φ d e}

lemma tent_nonneg (x : Fin 3 → ℝ) : 0 ≤ tent φ d x := le_max_left _ _

lemma tent_eq_zero {x : Fin 3 → ℝ} {i : ι} (h : φ i x + d i ≤ 0) : tent φ d x = 0 :=
  max_eq_left ((Finset.inf'_le _ (Finset.mem_univ i)).trans h)

lemma tent_eq {x : Fin 3 → ℝ} {i : ι} (h : ∀ j, φ i x + d i ≤ φ j x + d j) (h0 : 0 ≤ φ i x + d i) : tent φ d x = φ i x + d i := by
  have : (Finset.univ.inf' Finset.univ_nonempty fun i => φ i x + d i) = φ i x + d i :=
    le_antisymm (Finset.inf'_le _ (Finset.mem_univ i)) (Finset.le_inf' _ _ fun j _ => h j)
  rw [tent, this, max_eq_right h0]

lemma push_eq_self {x : Fin 3 → ℝ} {i : ι} (h : φ i x + d i ≤ 0) : tentPush φ d e x = x := by
  rw [tentPush, tent_eq_zero h, zero_smul, add_zero]

/-- **The push is injective.** -/
theorem push_injective (he : ∀ i, -1 < φ i e) : Function.Injective (tentPush φ d e) := by
  have key : ∀ x y, tentPush φ d e x = tentPush φ d e y → ¬tent φ d y < tent φ d x := by
    intro x y h hlt
    have hy : y = x + (tent φ d x - tent φ d y) • e := by
      have h' : x + tent φ d x • e = y + tent φ d y • e := h
      rw [sub_smul, ← add_sub_assoc, h', add_sub_cancel_right]
    have hpos : 0 < tent φ d x := (tent_nonneg y).trans_lt hlt
    have hx : ∀ i, tent φ d x ≤ φ i x + d i := fun i => by
      have h1 : tent φ d x = Finset.univ.inf' Finset.univ_nonempty fun i => φ i x + d i := by
        unfold tent at hpos ⊢
        rcases max_choice (0 : ℝ) (Finset.univ.inf' Finset.univ_nonempty fun i => φ i x + d i) with h | h
        · rw [h] at hpos; exact absurd hpos (lt_irrefl _)
        · exact h
      rw [h1]; exact Finset.inf'_le _ (Finset.mem_univ i)
    have h2 : tent φ d y < Finset.univ.inf' Finset.univ_nonempty fun i => φ i y + d i := by
      rw [Finset.lt_inf'_iff]
      intro i _
      have h3 : φ i y = φ i x + (tent φ d x - tent φ d y) * φ i e := by
        conv_lhs => rw [hy]
        rw [map_add, map_smul, smul_eq_mul]
      have h4 := mul_lt_mul_of_pos_left (he i) (sub_pos.2 hlt)
      have h5 := hx i
      rw [h3]; linarith
    exact absurd h2 (not_lt.2 (le_max_right _ _))
  intro x y h
  have h1 : tent φ d x = tent φ d y := le_antisymm (not_lt.1 (key x y h)) (not_lt.1 (key y x h.symm))
  have h2 : x + tent φ d x • e = y + tent φ d y • e := h
  rw [h1] at h2; exact add_right_cancel h2

/-- **On a set of points on which the comparisons of the functions `φ i + d i` with `0` and with each other do not change, the push is
affine.** -/
theorem exists_affine {κ : Type} (p : κ → Fin 3 → ℝ) (h0 : ∀ i, (∀ k, φ i (p k) ≤ -d i) ∨ ∀ k, -d i ≤ φ i (p k))
    (h1 : ∀ i j, (∀ k, (φ i - φ j) (p k) ≤ d j - d i) ∨ ∀ k, d j - d i ≤ (φ i - φ j) (p k)) :
    ∃ (ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ), ∀ x ∈ convexHull ℝ (Set.range p), tent φ d x = ψ x + c := by
  let r : ι → ι → Prop := fun i j => ∀ k, φ i (p k) + d i ≤ φ j (p k) + d j
  have tot : ∀ i j, r i j ∨ r j i := fun i j => by
    rcases h1 i j with h | h
    · exact Or.inl fun k => by have := h k; rw [LinearMap.sub_apply] at this; linarith
    · exact Or.inr fun k => by have := h k; rw [LinearMap.sub_apply] at this; linarith
  obtain ⟨i, hi⟩ : ∃ i, ∀ j, r i j := by
    have : ∀ s : Finset ι, s.Nonempty → ∃ i ∈ s, ∀ j ∈ s, r i j := by
      intro s hs
      induction hs using Finset.Nonempty.cons_induction with
      | singleton a => exact ⟨a, Finset.mem_singleton_self a, fun j hj k => by rw [Finset.mem_singleton.1 hj]⟩
      | cons a s ha _ ih =>
        obtain ⟨i, hi, h⟩ := ih
        rcases tot a i with h' | h'
        · refine ⟨a, Finset.mem_cons_self a s, fun j hj => ?_⟩
          rcases Finset.mem_cons.1 hj with rfl | hj
          exacts [fun k => le_rfl, fun k => (h' k).trans (h j hj k)]
        · refine ⟨i, Finset.mem_cons_of_mem hi, fun j hj => ?_⟩
          rcases Finset.mem_cons.1 hj with rfl | hj
          exacts [h', h j hj]
    obtain ⟨i, -, h⟩ := this Finset.univ Finset.univ_nonempty
    exact ⟨i, fun j => h j (Finset.mem_univ j)⟩
  rcases h0 i with h | h
  · refine ⟨0, 0, fun x hx => ?_⟩
    have : φ i x ≤ -d i := convexHull_min (t := {x | φ i x ≤ -d i}) (by rintro _ ⟨k, rfl⟩; exact h k) (convex_halfSpace_le (φ i).isLinear _) hx
    rw [tent_eq_zero (i := i) (by linarith)]; simp
  · refine ⟨φ i, d i, fun x hx => tent_eq (fun j => ?_) ?_⟩
    · have : (φ i - φ j) x ≤ d j - d i := convexHull_min (t := {x | (φ i - φ j) x ≤ d j - d i})
        (by rintro _ ⟨k, rfl⟩; have := hi j k; rw [Set.mem_setOf_eq, LinearMap.sub_apply]; linarith)
        (convex_halfSpace_le (φ i - φ j).isLinear _) hx
      rw [LinearMap.sub_apply] at this; linarith
    · have : -d i ≤ φ i x := convexHull_min (t := {x | -d i ≤ φ i x}) (by rintro _ ⟨k, rfl⟩; exact h k) (convex_halfSpace_ge (φ i).isLinear _) hx
      linarith

/-- The point with given weights on a triangle lies in the triangle. -/
lemma realize_mem_hull {V : Type} [Fintype V] [DecidableEq V] {f : V → Fin 3 → ℝ} {t : Fin 3 → V} {w : V → ℝ}
    (hw : IsBaryOn (Finset.univ.image t) w) : realize f w ∈ convexHull ℝ (Set.range fun k => f (t k)) := by
  have e : realize f w = ∑ v ∈ Finset.univ.image t, w v • f v := by
    unfold realize
    exact (Finset.sum_subset (Finset.subset_univ _) fun v _ hv => by rw [hw.2.2 v hv, zero_smul]).symm
  rw [e]
  refine (convex_convexHull ℝ _).sum_mem (fun v _ => hw.1 v) ?_ fun v hv => ?_
  · rw [← hw.2.1]
    exact Finset.sum_subset (Finset.subset_univ _) fun v _ hv => hw.2.2 v hv
  · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hv
    exact subset_convexHull ℝ _ ⟨k, rfl⟩

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- **The image of a surface under a push**, after a subdivision for which the points of `Z` are not inside edges.
Each triangle of the image is the image of a triangle. -/
theorem exists_push_image (he : ∀ i, -1 < φ i e) (S : SeifertSurface L) (hs : S.Simple) {Z : Set (Fin 3 → ℝ)} (hZ : Z.Finite) :
    ∃ (K : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface K) (K' : PolygonalLink ℝ (Fin 3 → ℝ)) (S'' : SeifertSurface K'),
      Refined S S' ∧ (∀ f ∈ S'.pdir, ∀ z ∈ Z, z ∉ openSegment ℝ f.1 f.2) ∧
      K'.dedges = Prod.map (tentPush φ d e) (tentPush φ d e) '' K.dedges ∧ S''.Simple ∧ (S'.Connected → S''.Connected) ∧ S''.euler = S'.euler ∧
      DeltaEquiv K K' ∧ (∀ i, S'.OneSide (φ i) (-d i)) ∧
      ∀ t, ∃ t', convexHull ℝ (Set.range fun k => S''.pos (S''.tri t k)) =
        tentPush φ d e '' convexHull ℝ (Set.range fun k => S'.pos (S'.tri t' k)) := by
  obtain ⟨L₁, S₁, r₁, h1⟩ := exists_oneSides ((Finset.univ.toList.map fun i => (φ i, -d i)) ++
    ((Finset.univ : Finset (ι × ι)).toList.map fun q => (φ q.1 - φ q.2, d q.2 - d q.1))) S hs
  obtain ⟨K, S', r₂, h2, -⟩ := S₁.exists_vertices hZ r₁.simple
  have h3 : ∀ i, S'.OneSide (φ i) (-d i) := fun i =>
    (h1 (φ i, -d i) (List.mem_append_left _ (List.mem_map.2 ⟨i, Finset.mem_toList.2 (Finset.mem_univ i), rfl⟩))).refined r₂
  have h4 : ∀ i j, S'.OneSide (φ i - φ j) (d j - d i) := fun i j =>
    (h1 (φ i - φ j, d j - d i) (List.mem_append_right _ (List.mem_map.2 ⟨(i, j), Finset.mem_toList.2 (Finset.mem_univ _), rfl⟩))).refined r₂
  -- the push is affine on each triangle
  have h5 : ∀ (e : Fin 3 → ℝ) (t : S'.T) (w : S'.V → ℝ), IsBaryOn (Finset.univ.image (S'.tri t)) w →
      realize (tentPush φ d e ∘ S'.pos) w = tentPush φ d e (realize S'.pos w) := by
    intro e t w hw
    obtain ⟨ψ, c, h⟩ := exists_affine (fun k => S'.pos (S'.tri t k)) (fun i => h3 i t) fun i j => h4 i j t
    have e1 : ∀ v, w v • (tentPush φ d e ∘ S'.pos) v = w v • S'.pos v + (ψ (w v • S'.pos v) + w v * c) • e := fun v => by
      by_cases hv : v ∈ Finset.univ.image (S'.tri t)
      · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hv
        rw [Function.comp_apply, tentPush, h _ (subset_convexHull ℝ _ ⟨k, rfl⟩), map_smul, smul_eq_mul]; module
      · rw [hw.2.2 v hv]; simp
    rw [tentPush, h _ (realize_mem_hull hw)]
    unfold realize
    rw [Finset.sum_congr rfl fun v _ => e1 v, Finset.sum_add_distrib, ← Finset.sum_smul, Finset.sum_add_distrib, ← map_sum,
      ← Finset.sum_mul, hw.2.1, one_mul]
  have hg' : ∀ e, (∀ i, -1 < φ i e) → ∀ i j, MeetsProperly (tentPush φ d e ∘ S'.pos) (Finset.univ.image (S'.tri i)) (Finset.univ.image (S'.tri j)) := by
    intro e he i j w w' hw hw' h
    rw [h5 e i w hw, h5 e j w' hw'] at h
    exact S'.meets i j w w' hw hw' (push_injective he h)
  have hg := hg' e he
  obtain ⟨K', hK'⟩ := (S'.edgeSystem hg).exists_link
  have r := r₁.trans r₂
  refine ⟨K, S', K', S'.move hg hK', r, h2, ?_, r.simple, id, rfl, ?_, h3, fun t => ⟨t, ?_⟩⟩
  · rw [hK', S'.boundary]
    ext f
    constructor
    · rintro ⟨⟨⟨T, k⟩, hq⟩, rfl⟩
      exact ⟨_, ⟨T, k, rfl, fun j l h => hq j l ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩⟩, rfl⟩
    · rintro ⟨_, ⟨T, k, rfl, h⟩, rfl⟩
      exact ⟨⟨(T, k), fun j l h' => h j l (Prod.ext h'.1 h'.2)⟩, rfl⟩
  · have hθ : ∀ θ : unitInterval, ∀ i, -1 < φ i (θ.1 • e) := fun θ i => by
      rw [map_smul, smul_eq_mul]
      rcases le_or_gt 0 (φ i e) with h | h
      · linarith [mul_nonneg θ.2.1 h]
      · linarith [mul_le_mul_of_nonpos_right θ.2.2 h.le, he i]
    have hst : ∀ x, Straight fun θ : unitInterval => tentPush φ d (θ.1 • e) x := fun x =>
      ⟨x, tent φ d x • e, fun θ => congrArg (x + ·) (smul_comm _ _ _)⟩
    refine EdgeSystem.deltaEquiv_of_straight
      (I := {q : S'.T × Fin 3 // S'.Bd q.1 q.2})
      (fun θ q => tentPush φ d (θ.1 • e) (S'.pos (S'.tri q.1.1 q.1.2))) (fun θ q => tentPush φ d (θ.1 • e) (S'.pos (S'.tri q.1.1 (q.1.2 + 1))))
      (fun q => hst _) (fun q => hst _) (fun θ => S'.edgeSystem (hg' _ (hθ θ))) ?_ ?_
    · rw [S'.boundary]
      have h0 : ∀ x, tentPush φ d ((0 : unitInterval).1 • e) x = x := fun x => by simp [tentPush]
      simp only [h0]
      ext f
      constructor
      · rintro ⟨T, k, rfl, h⟩
        exact ⟨⟨(T, k), fun j l h' => h j l (Prod.ext h'.1 h'.2)⟩, rfl⟩
      · rintro ⟨⟨⟨T, k⟩, hq⟩, rfl⟩
        exact ⟨T, k, rfl, fun j l h => hq j l ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩⟩
    · rw [hK']
      have h1 : ((1 : unitInterval).1 • e) = e := one_smul _ _
      simp only [h1]; rfl
  · obtain ⟨ψ, c, h⟩ := exists_affine (fun k => S'.pos (S'.tri t k)) (fun i => h3 i t) fun i j => h4 i j t
    let A : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ) := AffineMap.id ℝ _ + (ψ.smulRight e).toAffineMap + AffineMap.const ℝ _ (c • e)
    have hA : ∀ x ∈ convexHull ℝ (Set.range fun k => S'.pos (S'.tri t k)), tentPush φ d e x = A x := fun x hx => by
      rw [tentPush, h x hx, add_smul, ← add_assoc]; rfl
    rw [Set.image_congr hA, A.image_convexHull, ← Set.range_comp]
    exact congrArg _ (congrArg Set.range (funext fun k => hA _ (subset_convexHull ℝ _ ⟨k, rfl⟩)))

/-- **The image of a surface under a push**, after a subdivision for which the points of `Z` are not inside edges. -/
theorem exists_push (he : ∀ i, -1 < φ i e) (S : SeifertSurface L) (hs : S.Simple) {Z : Set (Fin 3 → ℝ)} (hZ : Z.Finite) :
    ∃ (K : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface K) (K' : PolygonalLink ℝ (Fin 3 → ℝ)) (S'' : SeifertSurface K'),
      Refined S S' ∧ (∀ f ∈ S'.pdir, ∀ z ∈ Z, z ∉ openSegment ℝ f.1 f.2) ∧
      K'.dedges = Prod.map (tentPush φ d e) (tentPush φ d e) '' K.dedges ∧ S''.Simple ∧ (S'.Connected → S''.Connected) ∧ S''.euler = S'.euler ∧
      DeltaEquiv K K' := by
  obtain ⟨K, S', K', S'', h1, h2, h3, h4, h5, h6, h7, -⟩ := S.exists_push_image he hs hZ
  exact ⟨K, S', K', S'', h1, h2, h3, h4, h5, h6, h7⟩

end SeifertSurface

end QOU.MathlibExt.PL
