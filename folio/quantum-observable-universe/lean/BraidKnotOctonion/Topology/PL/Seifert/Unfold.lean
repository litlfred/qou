/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.CarryPart
import BraidKnotOctonion.Topology.PL.Seifert.PlaneSection
import BraidKnotOctonion.Topology.PL.Seifert.Refine

set_option autoImplicit false

/-!
# Corners of the boundary at which a plane cuts the surface in one ray

When a triangle is a component of the boundary of a surface, the surface can approach a corner of the triangle in a complicated way. At a
point inside a boundary edge it does not: a plane through this point that crosses the edge meets the surface near the point in one ray.
This file moves the surface so that the corners are such points.

* `SeifertSurface.Wall S m g` : near `m`, the plane `g = g m` meets the surface in one ray,
* `wall_of_edge` : this holds for a point inside a boundary edge that crosses the plane,
* `fold` : the map that is the identity on one side of a plane and linear on the other,
* `exists_unfold` : **a fold makes the triangle straight at one corner and gives a new corner at a point inside the opposite side,**
* `exists_walls` : hence all corners can be made such points.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

namespace SeifertSurface

variable {L K K' : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface K} {S' : SeifertSurface K'}

/-- The closed triangle with number `t`. -/
def hl (S : SeifertSurface K) (t : S.T) : Set (Fin 3 → ℝ) := convexHull ℝ (Set.range fun k => S.pos (S.tri t k))

/-- **Near `m`, the plane `g = g m` meets the surface in one ray.** -/
def Wall (S : SeifertSurface K) (m : Fin 3 → ℝ) (g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) : Prop :=
  ∃ u : Fin 3 → ℝ, ∀ t, m ∈ S.hl t → ∀ x ∈ S.hl t, g x = g m → ∃ s : ℝ, 0 ≤ s ∧ x = m + s • u

/-- A plane with one ray separates `a` from `b`. -/
def WallAt (S : SeifertSurface K) (a m b : Fin 3 → ℝ) : Prop := ∃ g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, g a < g m ∧ g m < g b ∧ S.Wall m g

lemma Refined.hl_subset (r : Refined S S') (i : S'.T) : ∃ j, S'.hl i ⊆ S.hl j := by
  obtain ⟨j, h⟩ := r.hull i
  exact ⟨j, convexHull_min (by rintro _ ⟨k, rfl⟩; exact h k) (convex_convexHull ℝ _)⟩

lemma Wall.refined {m : Fin 3 → ℝ} {g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (h : S.Wall m g) (r : Refined S S') : S'.Wall m g := by
  obtain ⟨u, h⟩ := h
  refine ⟨u, fun t ht x hx => ?_⟩
  obtain ⟨j, hj⟩ := r.hl_subset t
  exact h j (hj ht) x (hj hx)

lemma mem_hl_iff {t : S.T} {x : Fin 3 → ℝ} : x ∈ S.hl t ↔ ∃ w, IsBaryOn (Finset.univ.image (S.tri t)) w ∧ realize S.pos w = x := by
  rw [← mem_hull_iff]
  have : (Set.range fun k => S.pos (S.tri t k)) = S.pos '' (Finset.univ.image (S.tri t) : Finset S.V) := by
    ext y; simp
  rw [hl, this]

lemma fin3_cases : ∀ {i j : Fin 3}, i ≠ j → j = i + 1 ∨ i = j + 1 := by decide

/-- The triangle at a point inside a boundary edge is the only one. -/
lemma eq_of_mem_edge {T : S.T} {k : Fin 3} (hT : S.Bd T k) {n : Fin 3 → ℝ}
    (hn : n ∈ openSegment ℝ (S.pos (S.tri T k)) (S.pos (S.tri T (k + 1)))) {t : S.T} (ht : n ∈ S.hl t) : t = T := by
  obtain ⟨α, β, a0, b0, hab, e⟩ := hn
  obtain ⟨w, hw, hw'⟩ := mem_hl_iff.1 ht
  have hne : S.tri T k ≠ S.tri T (k + 1) := fun h => by
    have := S.tri_injective T h; revert this; fin_cases k <;> decide
  obtain ⟨h1, h2⟩ := isBaryOn_pair (pos := S.pos) (A := Finset.univ.image (S.tri T)) (x := S.tri T k) (y := S.tri T (k + 1))
    (Finset.mem_image_of_mem _ (Finset.mem_univ _)) (Finset.mem_image_of_mem _ (Finset.mem_univ _)) a0.le b0.le hab
  have h3 := S.meets t T w _ hw h1 (hw'.trans (e.symm.trans h2.symm))
  have m1 : S.tri T k ∈ Finset.univ.image (S.tri t) := by
    by_contra hc
    have := hw.2.2 _ hc
    rw [h3] at this; simp [hne] at this; exact a0.ne' this
  have m2 : S.tri T (k + 1) ∈ Finset.univ.image (S.tri t) := by
    by_contra hc
    have := hw.2.2 _ hc
    rw [h3] at this; simp [hne.symm] at this; exact b0.ne' this
  obtain ⟨i, -, hi⟩ := Finset.mem_image.1 m1
  obtain ⟨j, -, hj⟩ := Finset.mem_image.1 m2
  have hij : i ≠ j := fun h => hne (hi.symm.trans ((congrArg _ h).trans hj))
  have : j = i + 1 ∨ i = j + 1 := fin3_cases hij
  rcases this with rfl | rfl
  · exact congrArg Prod.fst (S.coherent (a₁ := (t, i)) (a₂ := (T, k)) (Prod.ext hi hj))
  · exact (hT t j ⟨hj, hi⟩).elim

/-- **A plane that crosses a boundary edge in an inner point** meets the surface near this point in one ray. -/
theorem wall_of_edge {T : S.T} {k : Fin 3} (hT : S.Bd T k) {n : Fin 3 → ℝ}
    (hn : n ∈ openSegment ℝ (S.pos (S.tri T k)) (S.pos (S.tri T (k + 1)))) {g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ}
    (hg : g (S.pos (S.tri T k)) ≠ g (S.pos (S.tri T (k + 1)))) : S.Wall n g := by
  have h0 := hn
  obtain ⟨a, b, -, -, hab, e⟩ := h0
  set Y := S.pos (S.tri T k)
  set Z := S.pos (S.tri T (k + 1))
  set X := S.pos (S.tri T (k + 2))
  refine ⟨(X - Y) - (g (X - Y) / g (Z - Y)) • (Z - Y), fun t ht x hx hgx => ?_⟩
  obtain rfl := eq_of_mem_edge hT hn ht
  obtain ⟨α, β, γ, c0, hs, rfl⟩ : ∃ α β γ : ℝ, 0 ≤ γ ∧ α + β + γ = 1 ∧ x = α • Y + β • Z + γ • X := by
    obtain ⟨w, hw, rfl⟩ := mem_range_hull.1 hx
    refine ⟨w k, w (k + 1), w (k + 2), hw.1 _, ?_, ?_⟩
    · rw [← hw.2.1, Fin.sum_univ_three]; fin_cases k
      · rfl
      · change w 1 + w 2 + w 0 = _; ring
      · change w 2 + w 0 + w 1 = _; ring
    · unfold realize; rw [Fin.sum_univ_three]; fin_cases k
      · rfl
      · change _ = w 1 • S.pos (S.tri t 1) + w 2 • S.pos (S.tri t 2) + w 0 • S.pos (S.tri t 0); module
      · change _ = w 2 • S.pos (S.tri t 2) + w 0 • S.pos (S.tri t 0) + w 1 • S.pos (S.tri t 1); module
  refine ⟨γ, c0, ?_⟩
  have hz : g (Z - Y) ≠ 0 := by rw [map_sub]; exact sub_ne_zero.2 hg.symm
  have h1 : (β - b) * g (Z - Y) + γ * g (X - Y) = 0 := by
    rw [← e] at hgx
    simp only [map_add, map_smul, map_sub, smul_eq_mul] at hgx ⊢
    linear_combination hgx + (g Y) * (hab - hs)
  have h2 : β - b = -(γ * (g (X - Y) / g (Z - Y))) := by
    rw [← mul_div_assoc, ← neg_div, eq_div_iff hz]; linarith
  have h3 : α = 1 - β - γ := by linarith
  have h4 : a = 1 - b := by linarith
  have h5 : β = b - γ * (g (X - Y) / g (Z - Y)) := by linarith
  rw [← e, h3, h4, h5]; module

section fold

/-- **The fold:** the identity where `f + c ≤ 0`, and `x ↦ x + (f x + c) e` on the other side. -/
def fold (f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (e x : Fin 3 → ℝ) : Fin 3 → ℝ := x + max 0 (f x + c) • e

variable {f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {e x y : Fin 3 → ℝ}

lemma push_eq_fold : tentPush (fun _ : Unit => f) (fun _ => c) e = fold f c e := by
  funext x; simp [tentPush, tent, fold]

lemma fold_low (h : f x + c ≤ 0) : fold f c e x = x := by rw [fold, max_eq_left h, zero_smul, add_zero]

lemma fold_high (h : 0 ≤ f x + c) : fold f c e x = x + (f x + c) • e := by rw [fold, max_eq_right h]

lemma fold_injective (he : -1 < f e) : Function.Injective (fold f c e) := by
  rw [← push_eq_fold]; exact push_injective fun _ => he

/-- `S'` is the image of `S` under a fold, and no triangle crosses the plane. -/
structure Folded (S : SeifertSurface K) (S' : SeifertSurface K') (f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (e : Fin 3 → ℝ) : Prop where
  slope : -1 < f e
  one : ∀ t, (∀ x ∈ S.hl t, f x + c ≤ 0) ∨ ∀ x ∈ S.hl t, 0 ≤ f x + c
  image : ∀ t, ∃ t', S'.hl t = fold f c e '' S.hl t'

/-- A plane at a point that the fold does not move. -/
lemma Folded.wall_low (h : Folded S S' f c e) {m : Fin 3 → ℝ} {g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (hg : S.Wall m g) (hm : f m + c < 0) : S'.Wall m g := by
  obtain ⟨u, hu⟩ := hg
  refine ⟨u, fun t ht x hx hgx => ?_⟩
  obtain ⟨t', ht'⟩ := h.image t
  rw [ht'] at ht hx
  obtain ⟨y, hy, e1⟩ := ht
  obtain ⟨x, hx, rfl⟩ := hx
  obtain rfl : y = m := fold_injective h.slope (e1.trans (fold_low hm.le).symm)
  have h1 : f x + c ≤ 0 := (h.one t').elim (fun h => h x hx) fun h => absurd (h _ hy) (not_le.2 hm)
  rw [fold_low h1] at hgx ⊢
  exact hu t' hy x hx hgx

/-- The functional after the fold. -/
noncomputable def foldDual (f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (e : Fin 3 → ℝ) (g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := g - (g e / (1 + f e)) • f

lemma foldDual_fold (he : -1 < f e) (g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (h : 0 ≤ f x + c) :
    foldDual f e g (fold f c e x) = g x + c * (g e / (1 + f e)) := by
  have h1 : g e / (1 + f e) * (1 + f e) = g e := div_mul_cancel₀ _ (by linarith)
  rw [fold_high h, foldDual]
  simp only [LinearMap.sub_apply, LinearMap.smul_apply, map_add, map_smul, smul_eq_mul]
  linear_combination -(f x + c) * h1

/-- A plane at a point that the fold moves. -/
lemma Folded.wall_high (h : Folded S S' f c e) {m : Fin 3 → ℝ} {g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (hg : S.Wall m g) (hm : 0 < f m + c) :
    S'.Wall (fold f c e m) (foldDual f e g) := by
  obtain ⟨u, hu⟩ := hg
  refine ⟨u + f u • e, fun t ht x hx hgx => ?_⟩
  obtain ⟨t', ht'⟩ := h.image t
  rw [ht'] at ht hx
  obtain ⟨y, hy, e1⟩ := ht
  obtain ⟨x, hx, rfl⟩ := hx
  obtain rfl : y = m := fold_injective h.slope e1
  have h1 : 0 ≤ f x + c := (h.one t').elim (fun h => absurd (h _ hy) (not_le.2 hm)) fun h => h x hx
  rw [foldDual_fold h.slope g h1, foldDual_fold h.slope g hm.le, add_left_inj] at hgx
  obtain ⟨s, hs, e2⟩ := hu t' hy x hx hgx
  refine ⟨s, hs, ?_⟩
  rw [fold_high h1, fold_high hm.le, e2, map_add, map_smul, smul_eq_mul]; module

/-- The plane of the fold. -/
lemma Folded.wall_plane (h : Folded S S' f c e) {m : Fin 3 → ℝ} (hg : S.Wall m f) (hm : f m + c = 0) : S'.Wall m (-f) := by
  obtain ⟨u, hu⟩ := hg
  refine ⟨u, fun t ht x hx hgx => ?_⟩
  obtain ⟨t', ht'⟩ := h.image t
  rw [ht'] at ht hx
  obtain ⟨y, hy, e1⟩ := ht
  obtain ⟨x, hx, rfl⟩ := hx
  obtain rfl : y = m := fold_injective h.slope (e1.trans (fold_low hm.le).symm)
  have h1 : f (fold f c e x) = f y := by simpa using hgx
  have h2 : f x + c = 0 := by
    rcases le_total (f x + c) 0 with h3 | h3
    · rw [fold_low h3] at h1; linarith
    · rw [fold_high h3, map_add, map_smul, smul_eq_mul] at h1
      have h4 : (f x + c) * (1 + f e) = 0 := by linarith
      exact (mul_eq_zero.1 h4).resolve_right (by linarith [h.slope])
  rw [fold_low h2.le]
  exact hu t' hy x hx (by linarith)

end fold

section triangle

/-- **The three sides of a triangle are the edges of a link.** -/
theorem exists_triangle {p q r : Fin 3 → ℝ} (F : Frame ℝ p q r) : ∃ M : PolygonalLink ℝ (Fin 3 → ℝ), M.dedges = {(p, q), (q, r), (r, p)} := by
  have key : ∀ α β γ α' β' γ' : ℝ, α + β + γ = 1 → α' + β' + γ' = 1 → α • p + β • q + γ • r = α' • p + β' • q + γ' • r →
      α = α' ∧ β = β' ∧ γ = γ' := fun α β γ α' β' γ' h h' e => by
    obtain ⟨h1, h2⟩ := F (β - β') (γ - γ') (by
      have : (β - β') • (q - p) + (γ - γ') • (r - p) = (α • p + β • q + γ • r) - (α' • p + β' • q + γ' • r) := by
        rw [show α = 1 - β - γ by linarith, show α' = 1 - β' - γ' by linarith]; module
      rw [this, e, sub_self])
    exact ⟨by linarith, by linarith, by linarith⟩
  have h : EdgeSystem ℝ ![p, q, r] ![q, r, p] := by
    have c0 : ∀ u : ℝ, (1 - u) • p + u • q = (1 - u) • p + u • q + (0 : ℝ) • r := fun u => by module
    have c1 : ∀ u : ℝ, (1 - u) • q + u • r = (0 : ℝ) • p + (1 - u) • q + u • r := fun u => by module
    have c2 : ∀ u : ℝ, (1 - u) • r + u • p = u • p + (0 : ℝ) • q + (1 - u) • r := fun u => by module
    refine ⟨fun i j u u' hu hu' e => ?_, fun i => ⟨i + 1, by fin_cases i <;> rfl⟩, fun i => ⟨i + 2, by fin_cases i <;> rfl⟩⟩
    have s0 : ∀ u : ℝ, 1 - u + u + 0 = 1 := fun u => by ring
    have s1 : ∀ u : ℝ, 0 + (1 - u) + u = 1 := fun u => by ring
    have s2 : ∀ u : ℝ, u + 0 + (1 - u) = 1 := fun u => by ring
    obtain ⟨u0, u1⟩ := hu
    obtain ⟨v0, v1⟩ := hu'
    fin_cases i <;> fin_cases j
    · change (1 - u) • p + u • q = (1 - u') • p + u' • q at e
      rw [c0 u, c0 u'] at e; exact ⟨rfl, (key _ _ _ _ _ _ (s0 u) (s0 u') e).2.1⟩
    · change (1 - u) • p + u • q = (1 - u') • q + u' • r at e
      rw [c0 u, c1 u'] at e; have := key _ _ _ _ _ _ (s0 u) (s1 u') e; exact absurd this.1 (by linarith)
    · change (1 - u) • p + u • q = (1 - u') • r + u' • p at e
      rw [c0 u, c2 u'] at e; have := key _ _ _ _ _ _ (s0 u) (s2 u') e; exact absurd this.2.2 (by linarith)
    · change (1 - u) • q + u • r = (1 - u') • p + u' • q at e
      rw [c1 u, c0 u'] at e; have := key _ _ _ _ _ _ (s1 u) (s0 u') e; exact absurd this.1 (by linarith)
    · change (1 - u) • q + u • r = (1 - u') • q + u' • r at e
      rw [c1 u, c1 u'] at e; exact ⟨rfl, (key _ _ _ _ _ _ (s1 u) (s1 u') e).2.2⟩
    · change (1 - u) • q + u • r = (1 - u') • r + u' • p at e
      rw [c1 u, c2 u'] at e; have := key _ _ _ _ _ _ (s1 u) (s2 u') e; exact absurd this.2.1 (by linarith)
    · change (1 - u) • r + u • p = (1 - u') • p + u' • q at e
      rw [c2 u, c0 u'] at e; have := key _ _ _ _ _ _ (s2 u) (s0 u') e; exact absurd this.2.2 (by linarith)
    · change (1 - u) • r + u • p = (1 - u') • q + u' • r at e
      rw [c2 u, c1 u'] at e; have := key _ _ _ _ _ _ (s2 u) (s1 u') e; exact absurd this.2.1 (by linarith)
    · change (1 - u) • r + u • p = (1 - u') • r + u' • p at e
      rw [c2 u, c2 u'] at e; exact ⟨rfl, (key _ _ _ _ _ _ (s2 u) (s2 u') e).1⟩
  obtain ⟨M, hM⟩ := h.exists_link
  refine ⟨M, hM.trans ?_⟩
  ext x
  constructor
  · rintro ⟨i, rfl⟩
    fin_cases i
    exacts [Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)]
  · rintro (rfl | rfl | rfl)
    exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩]

/-- The part `M` of the boundary runs around the triangle `p, q, r`. -/
def Around (M : PolygonalLink ℝ (Fin 3 → ℝ)) (p q r : Fin 3 → ℝ) : Prop :=
  ∃ N : PolygonalLink ℝ (Fin 3 → ℝ), N.dedges = {(p, q), (q, r), (r, p)} ∧ SubdividedBy N M

/-- **The fold makes the triangle straight at `q`.** Its new corners are `p`, the image `r'` of `r`, and a point `n` inside the opposite side;
at `n` a plane cuts the surface in one ray, and such planes at `p` and `r` are carried along. -/
theorem exists_unfold (S : SeifertSurface K) (hs : S.Simple) {M : PolygonalLink ℝ (Fin 3 → ℝ)} (hM : M.dedges ⊆ K.dedges) {p q r : Fin 3 → ℝ}
    (hA : Around M p q r) (F : Frame ℝ p q r) :
    ∃ (K' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface K') (M' : PolygonalLink ℝ (Fin 3 → ℝ)) (r' n : Fin 3 → ℝ),
      DeltaEquiv K K' ∧ S'.Simple ∧ (S.Connected → S'.Connected) ∧ S'.euler = S.euler ∧ M'.dedges ⊆ K'.dedges ∧ Around M' p r' n ∧
      Frame ℝ p r' n ∧ S'.WallAt r' n p ∧ (S.WallAt r p q → S'.WallAt n p r') ∧ (S.WallAt q r p → S'.WallAt p r' n) := by
  obtain ⟨N, hN, hNM⟩ := hA
  have hpq : (p, q) ∈ N.dedges := hN ▸ Or.inl rfl
  have hqr : (q, r) ∈ N.dedges := hN ▸ Or.inr (Or.inl rfl)
  have hrp : (r, p) ∈ N.dedges := hN ▸ Or.inr (Or.inr rfl)
  have hrp' : r ≠ p := dedges_ne hrp
  -- a point on the third side that is not a vertex
  obtain ⟨k, ⟨k0, k1⟩, hk⟩ : ∃ k ∈ Ioo (0 : ℝ) 1, pt r p k ∉ Set.range S.pos := by
    by_contra hcon
    push_neg at hcon
    have h1 : (Ioo (0 : ℝ) 1).Finite := Set.Finite.of_finite_image ((Set.finite_range S.pos).subset (by rintro _ ⟨k, hk, rfl⟩; exact hcon k hk))
      fun a _ b _ h => pt_injective hrp' h
    exact Set.Ioo_infinite one_pos h1
  set n := pt r p k with hn
  obtain ⟨C⟩ := exists_coords (a := q) (b := p) (c := r) (by
    intro s t e
    obtain ⟨h1, h2⟩ := F (-s - t) t (by rw [← e]; module)
    exact ⟨by linarith, h2⟩)
  set κ := (1 - k) / k with hκ
  have hκ0 : 0 < κ := div_pos (by linarith) k0
  have hκk : κ * k = 1 - k := div_mul_cancel₀ _ k0.ne'
  set f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := C.V - κ • C.U with hf
  set c : ℝ := -f q with hc
  set e : Fin 3 → ℝ := 2 • q - p - r with he
  have fp : f p + c = -κ := by
    have h1 := C.Ub; have h2 := C.Vb
    rw [map_sub] at h1 h2
    simp only [hc, hf, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul]; linear_combination h2 - κ * h1
  have fr : f r + c = 1 := by
    have h1 := C.Uc; have h2 := C.Vc
    rw [map_sub] at h1 h2
    simp only [hc, hf, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul]; linear_combination h2 - κ * h1
  have fq : f q + c = 0 := by rw [hc]; ring
  have fpt : ∀ a b τ, f (pt a b τ) + c = (1 - τ) * (f a + c) + τ * (f b + c) := fun a b τ => by
    unfold pt; rw [map_add, map_smul, map_sub, smul_eq_mul]; ring
  have fn : f n + c = 0 := by rw [hn, fpt, fr, fp]; linear_combination -hκk
  have fe : f e = -1 + κ := by
    have : f e = 2 * f q - f p - f r := by rw [he, map_sub, map_sub, map_nsmul]; simp
    rw [this]; linear_combination 2 * fq - fp - fr
  have he1 : -1 < f e := by rw [fe]; linarith
  obtain ⟨K₁, S₁, K₂, S₂, r₁, h1, h2, h3, h4, h5, h6, h7, h8⟩ :=
    S.exists_push_image (φ := fun _ : Unit => f) (d := fun _ => c) (e := e) (fun _ => he1) hs (Set.finite_singleton n)
  rw [push_eq_fold] at h2
  simp only [push_eq_fold] at h8
  have hF : Folded S₁ S₂ f c e := by
    refine ⟨he1, fun t => ?_, h8⟩
    rcases h7 () t with h | h
    · refine Or.inl fun x hx => ?_
      have := convexHull_min (t := {x | f x ≤ -c}) (by rintro _ ⟨k, rfl⟩; exact h k) (convex_halfSpace_le f.isLinear _) hx
      have : f x ≤ -c := this
      linarith
    · refine Or.inr fun x hx => ?_
      have := convexHull_min (t := {x | -c ≤ f x}) (by rintro _ ⟨k, rfl⟩; exact h k) (convex_halfSpace_ge f.isLinear _) hx
      have : -c ≤ f x := this
      linarith
  obtain ⟨M₂, hsub₂, hM₂⟩ := r₁.sub.exists_part hM
  obtain ⟨M₃, hsub₃, hM₃⟩ := exists_part_image h2 hsub₂
  set g := fold f c e with hg
  have gp : g p = p := fold_low (by rw [fp]; linarith)
  have gn : g n = n := fold_low fn.le
  have gq : g q = q := fold_low fq.le
  obtain ⟨r', hr'⟩ : ∃ r', r' = 2 • q - p := ⟨_, rfl⟩
  have gr : g r = r' := by rw [hg, fold_high (by rw [fr]; exact zero_le_one), fr, one_smul, hr', he]; module
  have F' : Frame ℝ p r' n := fun s t h => by
    obtain ⟨h1, h2⟩ := F (2 * s) (t * (1 - k)) (by rw [← h, hr', hn]; unfold pt; module)
    exact ⟨by linarith, (mul_eq_zero.1 h2).resolve_right (by linarith)⟩
  refine ⟨K₂, S₂, M₃, r', n, r₁.delta.trans _ _ _ h6, h3, fun hc => h4 (r₁.conn hc), h5.trans r₁.euler, hsub₃, ?_, F', ?_, ?_, ?_⟩
  · -- the boundary runs around the new triangle
    obtain ⟨N', hN'⟩ := exists_triangle F'
    refine ⟨N', hN', ?_⟩
    have hNM₂ := hNM.trans hM₂
    have vn : n ∈ vset M₂ := vertex_of_not_inside hNM₂ hrp k0 k1 fun f hf => h1 f (S₁.dedges_subset_pdir (hsub₂ hf)) _ rfl
    have im : ∀ x, x ∈ vset M₂ → ∃ y, (g x, y) ∈ M₃.dedges := by
      rintro _ ⟨e, he, rfl⟩; rw [hM₃]; exact ⟨g e.2, e, he, rfl⟩
    have vx : ∀ e ∈ N.dedges, e.1 ∈ vset M₂ := fun e he => by obtain ⟨q, hq⟩ := hNM₂.vtx e he; exact ⟨_, hq, rfl⟩
    constructor
    · intro e he
      rw [hN'] at he
      rcases he with rfl | rfl | rfl
      · have := im p (vx _ hpq); rwa [gp] at this
      · have := im r (vx _ hrp); rwa [gr] at this
      · have := im n vn; rwa [gn] at this
    · intro e₀ he₀
      rw [hM₃] at he₀
      obtain ⟨⟨x, y⟩, hxy, rfl⟩ := he₀
      obtain ⟨a, b, hab, τ, τ', t0, t1, t2, e1, e2⟩ := hNM₂.edge _ hxy
      change x = _ at e1; change y = _ at e2
      change ∃ a b, (a, b) ∈ N'.dedges ∧ ∃ τ τ', 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧ g x = pt a b τ ∧ g y = pt a b τ'
      rw [hN]  at hab
      rw [hN']
      rcases hab with hab | hab | hab <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj hab
      · have key : ∀ s : ℝ, 0 ≤ s → s ≤ 1 → g (pt a b s) = pt a r' (s / 2) := fun s s0 s1 => by
          rw [hg, fold_low (by rw [fpt, fp, fq]; nlinarith), hr']; unfold pt; module
        exact ⟨_, _, Or.inl rfl, τ / 2, τ' / 2, by linarith, by linarith, by linarith, by rw [e1, key _ t0 (by linarith)],
          by rw [e2, key _ (by linarith) t2]⟩
      · have key : ∀ s : ℝ, 0 ≤ s → s ≤ 1 → g (pt a b s) = pt p r' ((1 + s) / 2) := fun s s0 s1 => by
          have : f (pt a b s) + c = s := by rw [fpt, fr, fq]; ring
          rw [hg, fold_high (by rw [this]; exact s0), this, hr', he]; unfold pt; module
        exact ⟨_, _, Or.inl rfl, (1 + τ) / 2, (1 + τ') / 2, by linarith, by linarith, by linarith, by rw [e1, key _ t0 (by linarith)],
          by rw [e2, key _ (by linarith) t2]⟩
      · have hval : ∀ s, f (pt a b s) + c = 1 - s / k := fun s => by
          rw [fpt, fr, fp, div_eq_mul_inv]; linear_combination -s * k⁻¹ * hκk + (s * κ + s) * mul_inv_cancel₀ k0.ne'
        have out : τ' ≤ k ∨ k ≤ τ := by
          by_contra hcon
          push_neg at hcon
          have := h1 _ (S₁.dedges_subset_pdir (hsub₂ hxy)) n rfl
          rw [e1, e2] at this
          exact this (pt_mem_openSegment hcon.2 hcon.1)
        rcases out with out | out
        · have key : ∀ s : ℝ, s ≤ k → g (pt a b s) = pt r' n (s / k) := fun s s1 => by
            have h9 : s / k ≤ 1 := (div_le_one k0).2 s1
            rw [hg, fold_high (by rw [hval]; linarith), hval, hr', he, hn]
            have : s = s / k * k := (div_mul_cancel₀ _ k0.ne').symm
            generalize s / k = σ at *
            rw [this]; unfold pt; module
          exact ⟨_, _, Or.inr (Or.inl rfl), τ / k, τ' / k, div_nonneg t0 k0.le, div_lt_div_of_pos_right t1 k0, (div_le_one k0).2 out,
            by rw [e1, key _ (by linarith)], by rw [e2, key _ out]⟩
        · have k2 : 0 < 1 - k := by linarith
          have key : ∀ s : ℝ, k ≤ s → g (pt a b s) = pt n b ((s - k) / (1 - k)) := fun s s1 => by
            have h9 : 1 ≤ s / k := (one_le_div k0).2 s1
            rw [hg, fold_low (by rw [hval]; linarith), hn]
            have : s = (s - k) / (1 - k) * (1 - k) + k := by rw [div_mul_cancel₀ _ k2.ne']; ring
            generalize (s - k) / (1 - k) = σ at *
            rw [this]; unfold pt; module
          exact ⟨_, _, Or.inr (Or.inr rfl), (τ - k) / (1 - k), (τ' - k) / (1 - k), div_nonneg (by linarith) k2.le,
            div_lt_div_of_pos_right (by linarith) k2, (div_le_one k2).2 (by linarith), by rw [e1, key _ out], by rw [e2, key _ (by linarith)]⟩
  · -- the plane at the new corner
    refine ⟨-f, ?_, ?_, hF.wall_plane (Wall.refined ?_ r₁) fn⟩
    · have h1 : f r' = 2 * f q - f p := by rw [hr', map_sub, map_nsmul]; simp
      simp only [LinearMap.neg_apply]; linarith
    · simp only [LinearMap.neg_apply]; linarith
    · obtain ⟨τ, τ', t0, t1, t2, t3, h9⟩ := hNM.exists_piece hrp k0.le k1
      have h10 := hM h9
      rw [S.boundary] at h10
      obtain ⟨T, i, h10, h11⟩ := h10
      obtain ⟨e1, e2⟩ := Prod.mk.inj h10
      have t1 : τ < k := t1.lt_of_ne fun h => hk ⟨S.tri T i, by rw [← e1, h]⟩
      refine wall_of_edge (T := T) (k := i) (fun T' l h => h11 T' l (Prod.ext h.1 h.2)) ?_ ?_
      · rw [← e1, ← e2]; exact pt_mem_openSegment t1 t2
      · rw [← e1, ← e2]
        intro h
        have h1 := fpt r p τ
        have h2 := fpt r p τ'
        rw [h, h2, fr, fp] at h1
        have : (τ' - τ) * (1 + κ) = 0 := by linarith
        rcases mul_eq_zero.1 this with h | h <;> linarith
  · rintro ⟨g', g1, g2, g3⟩
    refine ⟨g', ?_, ?_, hF.wall_low (g3.refined r₁) (by rw [fp]; linarith)⟩
    · have : g' n = g' r + k * (g' p - g' r) := by rw [hn]; unfold pt; rw [map_add, map_smul, map_sub, smul_eq_mul]
      rw [this]; nlinarith
    · have : g' r' = 2 * g' q - g' p := by rw [hr', map_sub, map_nsmul]; simp
      linarith
  · rintro ⟨g', g1, g2, g3⟩
    have hw := hF.wall_high (g3.refined r₁) (by rw [fr]; exact one_pos)
    have v0 : ∀ x, 0 ≤ f x + c → foldDual f e g' (g x) = g' x + c * (g' e / (1 + f e)) := fun x hx => foldDual_fold he1 g' hx
    have vr := v0 r (by rw [fr]; exact zero_le_one)
    have vq := v0 q fq.ge
    have vn := v0 n fn.ge
    rw [← hg, gr] at hw
    rw [gr] at vr; rw [gq] at vq; rw [gn] at vn
    refine ⟨_, ?_, ?_, hw⟩
    · have : foldDual f e g' p = 2 * foldDual f e g' q - foldDual f e g' r' := by rw [hr', map_sub, map_nsmul]; simp
      rw [this, vr, vq]; linarith
    · have : g' n = g' r + k * (g' p - g' r) := by rw [hn]; unfold pt; rw [map_add, map_smul, map_sub, smul_eq_mul]
      rw [vr, vn, this]; nlinarith

/-- **All corners of a triangle on the boundary can be made points at which a plane cuts the surface in one ray.** -/
theorem exists_walls (S : SeifertSurface K) (hs : S.Simple) {M : PolygonalLink ℝ (Fin 3 → ℝ)} (hM : M.dedges ⊆ K.dedges) {p q r : Fin 3 → ℝ}
    (hA : Around M p q r) (F : Frame ℝ p q r) :
    ∃ (K' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface K') (M' : PolygonalLink ℝ (Fin 3 → ℝ)) (a b c : Fin 3 → ℝ),
      DeltaEquiv K K' ∧ S'.Simple ∧ (S.Connected → S'.Connected) ∧ S'.euler = S.euler ∧ M'.dedges ⊆ K'.dedges ∧ Around M' a b c ∧
      Frame ℝ a b c ∧ S'.WallAt c a b ∧ S'.WallAt a b c ∧ S'.WallAt b c a := by
  have rot : ∀ {M : PolygonalLink ℝ (Fin 3 → ℝ)} {p q r : Fin 3 → ℝ}, Around M p q r → Frame ℝ p q r → Around M r p q ∧ Frame ℝ r p q := by
    rintro M p q r ⟨N, h, h'⟩ F
    refine ⟨⟨N, h.trans ?_, h'⟩, fun s t e => ?_⟩
    · ext x; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto
    · obtain ⟨h1, h2⟩ := F t (-s - t) (by rw [← e]; module)
      exact ⟨by linarith, h1⟩
  obtain ⟨K₁, S₁, M₁, r₁, n₁, d1, s1, c1, e1, b1, a1, f1, w1, -, -⟩ := S.exists_unfold hs hM hA F
  obtain ⟨a1, f1⟩ := rot a1 f1
  obtain ⟨K₂, S₂, M₂, r₂, n₂, d2, s2, c2, e2, b2, a2, f2, w2, v2, -⟩ := S₁.exists_unfold s1 b1 a1 f1
  obtain ⟨K₃, S₃, M₃, r₃, n₃, d3, s3, c3, e3, b3, a3, f3, w3, v3, u3⟩ := S₂.exists_unfold s2 b2 a2 f2
  exact ⟨K₃, S₃, M₃, n₁, r₃, n₃, (d1.trans _ _ _ d2).trans _ _ _ d3, s3, fun h => c3 (c2 (c1 h)), e3.trans (e2.trans e1), b3, a3, f3,
    v3 (v2 w1), u3 w2, w3⟩

end triangle

end SeifertSurface

end QOU.MathlibExt.PL
