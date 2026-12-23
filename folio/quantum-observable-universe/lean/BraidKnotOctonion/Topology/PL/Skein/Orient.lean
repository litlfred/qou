/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Affine
import BraidKnotOctonion.Topology.PL.Skein.Align
import BraidKnotOctonion.Topology.PL.Braiding.SectorConst

set_option autoImplicit false

/-!
# Movable maps keep the orientation

A linear map multiplies all determinants by one number (`det_map`). For a movable map this number is
positive: along the straight line from the identity it does not vanish, and it is `1` at the start
(`Movable.det_pos`). So a movable map, and a translation, take a skein triple to a skein triple
(`SkeinAt.moved`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- **A linear map multiplies determinants by one number.** -/
lemma det_map (l : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) (u v w : Fin 3 → ℝ) :
    det₃ (l u) (l v) (l w) = det₃ (l (ax 0)) (l (ax 1)) (l (ax 2)) * det₃ u v w := by
  have e : ∀ v : Fin 3 → ℝ, l v = v 0 • l (ax 0) + v 1 • l (ax 1) + v 2 • l (ax 2) := fun v => by
    conv_lhs => rw [vec_eq v]
    simp only [map_add, map_smul]
  rw [e u, e v, e w]
  simp only [det₃, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

lemma ax_ne (i : Fin 3) : ax i ≠ 0 := fun h => by
  have := congrFun h i; simp [ax] at this

/-- An injective linear map has a nonzero determinant. -/
lemma det_ne_of_injective {l : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)} (hl : Function.Injective l) :
    det₃ (l (ax 0)) (l (ax 1)) (l (ax 2)) ≠ 0 := by
  intro h
  have h0 : ∀ v, l v = 0 → v = 0 := fun v hv => hl (hv.trans (map_zero l).symm)
  rcases det_zero (fun e => ax_ne 0 (h0 _ e)) h with ⟨κ, e⟩ | ⟨κ, μ, e⟩
  · have := h0 (ax 1 - κ • ax 0) (by rw [map_sub, map_smul, e, sub_self])
    have := congrFun this 1
    simp [ax] at this
  · have := h0 (ax 2 - (κ • ax 0 + μ • ax 1)) (by
      rw [map_sub, map_add, map_smul, map_smul, e, sub_self])
    have := congrFun this 2
    simp [ax] at this

lemma straight_det_pos {g : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ)} (h : StraightMap g) :
    0 < det₃ (g (ax 0)) (g (ax 1)) (g (ax 2)) := by
  let H : ℝ → (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) := fun t => (1 - t) • LinearMap.id + t • g.toLinearMap
  have hH : ∀ t v, H t v = (1 - t) • v + t • g v := fun t v => rfl
  have key := (Sec.sign_const (g := fun t => det₃ (H t (ax 0)) (H t (ax 1)) (H t (ax 2)))
    (a := 0) (b := 1) zero_le_one (by
      simp only [hH, det₃, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      fun_prop) (fun t ht => det_ne_of_injective (h t ht))).1 (by
      simp only [hH, sub_zero, one_smul, zero_smul, add_zero]
      simp [det₃, ax])
  simpa only [hH, sub_self, zero_smul, one_smul, zero_add] using key

/-- **Movable maps keep the orientation.** -/
theorem Movable.det_pos {g : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ)} (h : Movable g) :
    0 < det₃ (g (ax 0)) (g (ax 1)) (g (ax 2)) := by
  induction h with
  | refl => simp [det₃, ax]
  | @step f g _ hg ih =>
    have := det_map g.toLinearMap (f (ax 0)) (f (ax 1)) (f (ax 2))
    simp only [LinearEquiv.coe_coe] at this
    simp only [LinearEquiv.trans_apply]
    rw [this]
    exact mul_pos (straight_det_pos hg) ih

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c d m : Fin 3 → ℝ} {μ κ ν : ℝ}
  {P N O : PolygonalLink ℝ (Fin 3 → ℝ)} {g : (Fin 3 → ℝ) → Fin 3 → ℝ}

lemma AffMap.map_pt (hg : AffMap g) (a b : Fin 3 → ℝ) (u : ℝ) : g (pt a b u) = pt (g a) (g b) u := by
  have e : ∀ a b : Fin 3 → ℝ, pt a b u = (1 - u) • a + u • b := fun a b => by unfold pt; module
  rw [e, e, hg]

/-- **An affine map that keeps the orientation moves a skein triple to a skein triple.** -/
theorem SkeinAt.moved (h : SkeinAt S a b c d m μ κ ν P N O) (l : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ))
    (hl : 0 < det₃ (l (ax 0)) (l (ax 1)) (l (ax 2)))
    (w : Fin 3 → ℝ) (hg : g = fun v => l v + w) {P' N' O' : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hP : Moved g P P') (hN : Moved g N N') (hO : Moved g O O') :
    SkeinAt (Prod.map g g '' S) (g a) (g b) (g c) (g d) (g m) μ κ ν P' N' O' := by
  have ha : AffMap g := by subst hg; intro a b u; simp only [map_add, map_smul]; module
  have hi : Function.Injective g := by
    subst hg; intro x y e; exact l.injective (add_right_cancel e)
  have him : g '' convexHull ℝ {a, b, c, d, m} = convexHull ℝ {g a, g b, g c, g d, g m} := by
    let G : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ) :=
      { toFun := g
        linear := l.toLinearMap
        map_vadd' := fun p v => by subst hg; simp only [vadd_eq_add, map_add]; exact add_assoc _ _ _ }
    have hG : ⇑G = g := rfl
    rw [← hG, AffineMap.image_convexHull, hG]
    simp only [image_insert_eq, image_singleton]
  have hs : ∀ x y, g '' segment ℝ x y = segment ℝ (g x) (g y) := fun x y => by
    ext z
    constructor
    · rintro ⟨y, hy, rfl⟩
      obtain ⟨β, h0, h1, rfl⟩ := aff_seg hy
      rw [ha.map_pt]; exact pt_mem h0 h1
    · intro hz
      obtain ⟨β, h0, h1, rfl⟩ := aff_seg hz
      exact ⟨_, pt_mem h0 h1, ha.map_pt _ _ _⟩
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := h.cross
  refine ⟨⟨?_, μ0, μ1, κ0, κ1, ν0, ν1, ?_⟩, ?_, ?_, ?_, ?_⟩
  · have e : ∀ x y, g x - g y = l (x - y) := fun x y => by subst hg; simp only [map_sub]; abel
    rw [e, e, e]
    have := det_map l.toLinearMap (b - a) (d - c) (a - c)
    simp only [LinearEquiv.coe_coe] at this
    rw [this]; exact mul_pos hl hpos
  · rw [← ha.map_pt, ← ha.map_pt, ← ha.map_pt, heq]
  · rintro _ ⟨e, he, rfl⟩ z hz hz'
    simp only [Prod.map_fst, Prod.map_snd] at hz'
    rw [← hs] at hz'
    rw [← him] at hz
    obtain ⟨y, hy, rfl⟩ := hz
    obtain ⟨y', hy', e'⟩ := hz'
    obtain rfl := hi e'
    rcases h.clean e he _ hy hy' with rfl | rfl | rfl | rfl <;> simp
  · rw [hP, h.pass]; simp [image_insert_eq]
  · rw [hN, h.other]; simp [image_insert_eq]
  · rw [hO, h.smooth]; simp [image_insert_eq]

end QOU.MathlibExt.PL
