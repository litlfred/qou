/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Complex

set_option autoImplicit false

/-!
# Lifted triangles over a plane

Let `φ e = 1`. A triangle in the plane `φ = c` is lifted when its vertices are moved up along `e` (`lift`). The projection along `e`
takes the lifted triangle back, so the barycentric weights of a point of the lifted triangle are those of its projection.

* `mem_hull_lift` : a point of a lifted triangle over a face of the triangle is in the lifted face,
* `inter_hull` : faces of a triangle meet in the hull of the common vertices,
* `mem_hull_plane` : a set on one side of a plane meets the plane in the hull of its points on the plane.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {e : Fin 3 → ℝ}

/-- A set of vertices of a triangle is the image of a set of indices. -/
lemma exists_index {p : Fin 3 → Fin 3 → ℝ} {A : Set (Fin 3 → ℝ)} (hA : A ⊆ Set.range p) : ∃ I : Finset (Fin 3), A = p '' I := by
  refine ⟨(Set.toFinite {k | p k ∈ A}).toFinset, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨k, rfl⟩ := hA hx
    exact ⟨k, by simpa using hx, rfl⟩
  · rintro ⟨k, hk, rfl⟩; simpa using hk

/-- The weights of a point in a triangle. -/
lemma weights_unique {p : Fin 3 → Fin 3 → ℝ} (hp : Frame ℝ (p 0) (p 1) (p 2)) {t s : Fin 3 → ℝ} {I J : Finset (Fin 3)} (ht : IsBaryOn I t)
    (hs : IsBaryOn J s) (h : realize p t = realize p s) : t = s := by
  have key : ∀ {I : Finset (Fin 3)} {t : Fin 3 → ℝ}, IsBaryOn I t → IsBaryOn (univ.image (id : Fin 3 → Fin 3)) t := fun h =>
    ⟨h.1, h.2.1, fun v hv => absurd (mem_image_of_mem id (mem_univ v)) hv⟩
  exact unique_of_frame (f := p) (p := id) hp (key ht) (key hs) h

/-- **Faces of a triangle meet in the common face.** -/
theorem inter_hull {p : Fin 3 → Fin 3 → ℝ} (hp : Frame ℝ (p 0) (p 1) (p 2)) {A B : Set (Fin 3 → ℝ)} (hA : A ⊆ Set.range p) (hB : B ⊆ Set.range p)
    {x : Fin 3 → ℝ} (h1 : x ∈ convexHull ℝ A) (h2 : x ∈ convexHull ℝ B) : x ∈ convexHull ℝ (A ∩ B) := by
  obtain ⟨I, rfl⟩ := exists_index hA
  obtain ⟨J, rfl⟩ := exists_index hB
  obtain ⟨t, ht, rfl⟩ := mem_hull_iff.1 h1
  obtain ⟨s, hs, h3⟩ := mem_hull_iff.1 h2
  obtain rfl := weights_unique hp hs ht h3
  refine convexHull_mono (s := p '' (I ∩ J : Finset (Fin 3))) ?_ (mem_hull_iff.2 ⟨s, ⟨hs.1, hs.2.1, fun v hv => ?_⟩, rfl⟩)
  · rintro _ ⟨k, hk, rfl⟩
    obtain ⟨h4, h5⟩ := mem_inter.1 (mem_coe.1 hk)
    exact ⟨⟨k, h4, rfl⟩, ⟨k, h5, rfl⟩⟩
  · by_cases g : v ∈ I
    · exact hs.2.2 v fun g' => hv (mem_inter.2 ⟨g, g'⟩)
    · exact ht.2.2 v g

/-- The projection along `e` to the plane `φ = c`. -/
def proj (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (e x : Fin 3 → ℝ) : Fin 3 → ℝ := x - (φ x - c) • e

lemma proj_eq_self {x : Fin 3 → ℝ} (h : φ x = c) : proj φ c e x = x := by unfold proj; rw [h, sub_self, zero_smul, sub_zero]

lemma proj_add (he : φ e = 1) {x : Fin 3 → ℝ} (h : φ x = c) (r : ℝ) : proj φ c e (x + r • e) = x := by
  unfold proj; rw [map_add, map_smul, he, h, smul_eq_mul, mul_one, add_sub_cancel_left, add_sub_cancel_right]

lemma proj_realize {V : Type} [Fintype V] {q : V → Fin 3 → ℝ} {t : V → ℝ} (ht : ∑ v, t v = 1) :
    proj φ c e (realize q t) = realize (fun k => proj φ c e (q k)) t := by
  have h1 : φ (realize q t) = ∑ v, t v * φ (q v) := by unfold realize; rw [map_sum]; exact sum_congr rfl fun v _ => by rw [map_smul, smul_eq_mul]
  have h2 : φ (realize q t) - c = ∑ v, t v * (φ (q v) - c) := by
    simp only [mul_sub, sum_sub_distrib]; rw [← sum_mul, ht, one_mul, h1]
  unfold proj
  rw [h2]
  unfold realize
  rw [sum_smul, ← sum_sub_distrib]
  exact sum_congr rfl fun v _ => by module

/-- **A point of a lifted triangle over a face is in the lifted face.** -/
theorem mem_hull_lift {p : Fin 3 → Fin 3 → ℝ} (hp : Frame ℝ (p 0) (p 1) (p 2)) {f : (Fin 3 → ℝ) → Fin 3 → ℝ} (hf : ∀ k, proj φ c e (f (p k)) = p k)
    {A : Set (Fin 3 → ℝ)} (hA : A ⊆ Set.range p) {x : Fin 3 → ℝ} (h1 : x ∈ convexHull ℝ (Set.range fun k => f (p k)))
    (h2 : proj φ c e x ∈ convexHull ℝ A) : x ∈ convexHull ℝ (f '' A) := by
  obtain ⟨I, rfl⟩ := exists_index hA
  have e1 : (Set.range fun k => f (p k)) = (fun k => f (p k)) '' (univ : Finset (Fin 3)) := by rw [coe_univ, Set.image_univ]
  rw [e1] at h1
  obtain ⟨t, ht, rfl⟩ := mem_hull_iff.1 h1
  obtain ⟨s, hs, h3⟩ := mem_hull_iff.1 h2
  rw [proj_realize ht.2.1] at h3
  simp only [hf] at h3
  obtain rfl := weights_unique hp hs ht h3
  rw [Set.image_image]
  exact mem_hull_iff.2 ⟨s, hs, rfl⟩

/-- The projection of a point of a lifted triangle is in the triangle. -/
lemma proj_mem {p : Fin 3 → Fin 3 → ℝ} {f : (Fin 3 → ℝ) → Fin 3 → ℝ} (hf : ∀ k, proj φ c e (f (p k)) = p k) {x : Fin 3 → ℝ}
    (h1 : x ∈ convexHull ℝ (Set.range fun k => f (p k))) : proj φ c e x ∈ convexHull ℝ (Set.range p) := by
  have e1 : ∀ q : Fin 3 → Fin 3 → ℝ, Set.range q = q '' (univ : Finset (Fin 3)) := fun q => by rw [coe_univ, Set.image_univ]
  rw [e1] at h1 ⊢
  obtain ⟨t, ht, rfl⟩ := mem_hull_iff.1 h1
  refine mem_hull_iff.2 ⟨t, ht, ?_⟩
  rw [proj_realize ht.2.1]; simp only [hf]

/-- A lifted triangle is not degenerate. -/
lemma frame_lift {p q : Fin 3 → Fin 3 → ℝ} (hp : Frame ℝ (p 0) (p 1) (p 2)) (hq : ∀ k, proj φ c e (q k) = p k) : Frame ℝ (q 0) (q 1) (q 2) := by
  intro u v h
  refine hp u v ?_
  have h1 : u * (φ (q 1) - φ (q 0)) + v * (φ (q 2) - φ (q 0)) = 0 := by
    have := congrArg φ h
    simpa only [map_add, map_smul, map_sub, smul_eq_mul, map_zero] using this
  rw [← hq, ← hq, ← hq]
  unfold proj
  have : u • (q 1 - (φ (q 1) - c) • e - (q 0 - (φ (q 0) - c) • e)) + v • (q 2 - (φ (q 2) - c) • e - (q 0 - (φ (q 0) - c) • e)) =
      (u • (q 1 - q 0) + v • (q 2 - q 0)) - (u * (φ (q 1) - φ (q 0)) + v * (φ (q 2) - φ (q 0))) • e := by module
  rw [this, h, h1, zero_smul, sub_zero]

/-- The opposite orientation is not degenerate either. -/
lemma frame_rev {p : Fin 3 → Fin 3 → ℝ} (hp : Frame ℝ (p 0) (p 1) (p 2)) : Frame ℝ (p (-0)) (p (-1)) (p (-2)) := by
  intro u v h
  have := hp v u (by rw [← h, add_comm]; rfl)
  exact this.symm

/-- **A set below a plane meets the plane in the hull of its points on the plane.** -/
theorem mem_hull_plane {A : Set (Fin 3 → ℝ)} (hA : ∀ a ∈ A, φ a ≤ c) {x : Fin 3 → ℝ} (h : x ∈ convexHull ℝ A) (hx : c ≤ φ x) :
    x ∈ convexHull ℝ {a ∈ A | φ a = c} := by
  have key : convexHull ℝ A ⊆ {x | φ x < c ∨ x ∈ convexHull ℝ {a ∈ A | φ a = c}} := by
    refine convexHull_min (fun a ha => ?_) ?_
    · rcases (hA a ha).lt_or_eq with h | h
      exacts [Or.inl h, Or.inr (subset_convexHull ℝ _ ⟨ha, h⟩)]
    · have hle : ∀ {x}, x ∈ convexHull ℝ {a ∈ A | φ a = c} → φ x = c := fun hx => by
        have : convexHull ℝ {a ∈ A | φ a = c} ⊆ {x | φ x = c} := convexHull_min (fun a ha => ha.2) (convex_hyperplane φ.isLinear c)
        exact this hx
      intro x hx y hy a b ha hb hab
      by_cases ha0 : a = 0
      · obtain rfl : b = 1 := by rw [← hab, ha0, zero_add]
        rw [ha0, zero_smul, zero_add, one_smul]; exact hy
      by_cases hb0 : b = 0
      · obtain rfl : a = 1 := by rw [← hab, hb0, add_zero]
        rw [hb0, zero_smul, add_zero, one_smul]; exact hx
      have ha := lt_of_le_of_ne ha (Ne.symm ha0)
      have hb := lt_of_le_of_ne hb (Ne.symm hb0)
      have hv : φ (a • x + b • y) = a * φ x + b * φ y := by rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
      have hc : a * c + b * c = c := by rw [← add_mul, hab, one_mul]
      have wk : ∀ {x}, (φ x < c ∨ x ∈ convexHull ℝ {a ∈ A | φ a = c}) → φ x ≤ c := fun h => h.elim le_of_lt fun h => (hle h).le
      rcases hx with h1 | h1
      · left; rw [hv]
        have := mul_lt_mul_of_pos_left h1 ha
        have := mul_le_mul_of_nonneg_left (wk hy) hb.le
        linarith
      rcases hy with h2 | h2
      · left; rw [hv]
        have := mul_lt_mul_of_pos_left h2 hb
        have := mul_le_mul_of_nonneg_left (hle h1).le ha.le
        linarith
      · exact Or.inr (convex_convexHull ℝ _ h1 h2 ha.le hb.le hab)
  exact (key h).elim (fun h => absurd h (not_lt.2 hx)) id

end QOU.MathlibExt.PL
