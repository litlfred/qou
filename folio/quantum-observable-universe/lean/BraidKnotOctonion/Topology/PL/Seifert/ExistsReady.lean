/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.BandOf
import BraidKnotOctonion.Topology.PL.Seifert.Unfold

set_option autoImplicit false

/-!
# A surface with a flat triangle on the boundary has a subdivision with good corners

* `SeifertSurface.OffAt` : the triangle of a surface that begins a side touches a plane at the corner only,
* `SeifertSurface.exists_off` : one more plane is enough for this,
* `SeifertSurface.exists_ready` : **a subdivision that satisfies all conditions of `SeifertSurface.Ready`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Shelling

namespace SeifertSurface

variable {K K' : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface K} {S' : SeifertSurface K'}

/-- The two directions at a vertex of a triangle are independent. -/
lemma indep {t : S.T} {v x y : S.V} (hv : ∃ k, S.tri t k = v) (hx : ∃ k, S.tri t k = x) (hy : ∃ k, S.tri t k = y) (h1 : x ≠ v) (h2 : x ≠ y)
    {α β : ℝ} (h : α • (S.pos x - S.pos v) + β • (S.pos y - S.pos v) = 0) : α = 0 := by
  have key : ∀ {α β : ℝ}, 0 ≤ α → α • (S.pos x - S.pos v) + β • (S.pos y - S.pos v) = 0 → α = 0 := by
    intro α β hα h
    rcases le_total 0 β with hβ | hβ
    · exact cone hv hx hy hv hy h1 h2 h2 hα hβ le_rfl (γ := 0) (by rw [h, zero_smul])
    · refine cone hv hx hy hv hy h1 h2 h2 hα le_rfl (neg_nonneg.2 hβ) ?_
      rw [zero_smul, add_zero, neg_smul]; exact eq_neg_of_add_eq_zero_left h
  rcases le_total 0 α with hα | hα
  · exact key hα h
  · refine neg_eq_zero.1 (key (α := -α) (β := -β) (neg_nonneg.2 hα) ?_)
    rw [neg_smul, neg_smul, ← neg_add, h, neg_zero]

/-- The points of a triangle. -/
lemma exists_weights {t : S.T} (k : Fin 3) {x : Fin 3 → ℝ} (h : x ∈ S.hl t) : ∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧ α + β + γ = 1 ∧
    x = α • S.pos (S.tri t k) + β • S.pos (S.tri t (k + 1)) + γ • S.pos (S.tri t (k + 2)) := by
  have hc : ∀ k k' : Fin 3, k' = k ∨ k' = k + 1 ∨ k' = k + 2 := by decide
  refine convexHull_min (t := {x | ∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧ α + β + γ = 1 ∧
    x = α • S.pos (S.tri t k) + β • S.pos (S.tri t (k + 1)) + γ • S.pos (S.tri t (k + 2))}) ?_ ?_ h
  · rintro _ ⟨k', rfl⟩
    rcases hc k k' with rfl | rfl | rfl
    · exact ⟨1, 0, 0, by norm_num, by norm_num, by norm_num, by norm_num, by simp⟩
    · exact ⟨0, 1, 0, by norm_num, by norm_num, by norm_num, by norm_num, by simp⟩
    · exact ⟨0, 0, 1, by norm_num, by norm_num, by norm_num, by norm_num, by simp⟩
  · rintro _ ⟨α, β, γ, a0, b0, c0, h1, rfl⟩ _ ⟨α', β', γ', a0', b0', c0', h1', rfl⟩ u v u0 v0 huv
    refine ⟨u * α + v * α', u * β + v * β', u * γ + v * γ', by positivity, by positivity, by positivity, ?_, by module⟩
    linear_combination u * h1 + v * h1' + huv

lemma OneSide.hull {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} (h : S.OneSide φ c) (t : S.T) : (∀ x ∈ S.hl t, φ x ≤ c) ∨ ∀ x ∈ S.hl t, c ≤ φ x := by
  rcases h t with h | h
  · exact .inl fun x hx => convexHull_min (by rintro _ ⟨k, rfl⟩; exact h k) (convex_halfSpace_le φ.isLinear c) hx
  · exact .inr fun x hx => convexHull_min (by rintro _ ⟨k, rfl⟩; exact h k) (convex_halfSpace_ge φ.isLinear c) hx

/-- Each triangle that begins the side from `a` to `b` is above the plane of `φ` at `a`, and touches it in `a` only. -/
def OffAt (S : SeifertSurface K) (a b : Fin 3 → ℝ) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) : Prop :=
  ∀ t, a ∈ S.hl t → ∀ τ : ℝ, 0 < τ → τ ≤ 1 → pt a b τ ∈ S.hl t → ∀ x ∈ S.hl t, x ≠ a → φ a < φ x

lemma OffAt.refined {a b : Fin 3 → ℝ} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (h : S.OffAt a b φ) (r : Refined S S') : S'.OffAt a b φ := by
  intro t ha τ t0 t1 hb x hx
  obtain ⟨j, hj⟩ := r.hl_subset t
  exact h j (hj ha) τ t0 t1 (hj hb) x (hj hx)

lemma pt_mem_convex {A : Set (Fin 3 → ℝ)} (hA : Convex ℝ A) {a b : Fin 3 → ℝ} (ha : a ∈ A) {τ σ : ℝ} (hb : pt a b τ ∈ A) (s0 : 0 ≤ σ) (h : σ ≤ τ)
    (t0 : 0 < τ) : pt a b σ ∈ A := by
  have h1 : σ / τ * τ = σ := div_mul_cancel₀ _ t0.ne'
  have h2 := hA ha hb (a := 1 - σ / τ) (b := σ / τ) (sub_nonneg.2 ((div_le_one t0).2 h)) (div_nonneg s0 t0.le) (by ring)
  convert h2 using 1
  unfold pt
  rw [smul_add, smul_smul, h1]; module

/-- **One more plane makes the triangle at the beginning of a side touch the plane of `φ` in the corner only.** -/
theorem exists_off {t : S.T} {k : Fin 3} (hT : S.Bd t k) {a b : Fin 3 → ℝ} {τ : ℝ} (t0 : 0 < τ)
    (hab : (S.pos (S.tri t k) = a ∧ S.pos (S.tri t (k + 1)) = pt a b τ) ∨ (S.pos (S.tri t (k + 1)) = a ∧ S.pos (S.tri t k) = pt a b τ))
    {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (h1 : S.OneSide φ (φ a)) (hφ : φ a < φ b) :
    ∃ ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, ∀ {K' : PolygonalLink ℝ (Fin 3 → ℝ)} {S' : SeifertSurface K'}, Refined S S' → S'.OneSide ψ (ψ a) → S'.OffAt a b φ := by
  have ne : S.tri t k ≠ S.tri t (k + 1) ∧ S.tri t (k + 1) ≠ S.tri t (k + 2) ∧ S.tri t (k + 2) ≠ S.tri t k :=
    ⟨fun e => (by decide : ∀ k : Fin 3, k ≠ k + 1) k (S.tri_injective t e), fun e => (by decide : ∀ k : Fin 3, k + 1 ≠ k + 2) k (S.tri_injective t e),
      fun e => (by decide : ∀ k : Fin 3, k + 2 ≠ k) k (S.tri_injective t e)⟩
  -- the vertices `a`, `v`, `x` of the triangle
  obtain ⟨p, v, hp, hv, hpv, hvx, hxp, ea, ev, hop, hw⟩ : ∃ p v, (∃ l, S.tri t l = p) ∧ (∃ l, S.tri t l = v) ∧ v ≠ p ∧ v ≠ S.tri t (k + 2) ∧
      S.tri t (k + 2) ≠ p ∧ S.pos p = a ∧ S.pos v = pt a b τ ∧
      (openSegment ℝ (S.pos p) (S.pos v) = openSegment ℝ (S.pos (S.tri t k)) (S.pos (S.tri t (k + 1)))) ∧
      ∀ x ∈ S.hl t, ∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧ α + β + γ = 1 ∧ x = α • S.pos p + β • S.pos v + γ • S.pos (S.tri t (k + 2)) := by
    rcases hab with ⟨h2, h3⟩ | ⟨h2, h3⟩
    · exact ⟨_, _, ⟨k, rfl⟩, ⟨k + 1, rfl⟩, ne.1.symm, ne.2.1, ne.2.2, h2, h3, rfl, fun x hx => exists_weights k hx⟩
    · refine ⟨_, _, ⟨k + 1, rfl⟩, ⟨k, rfl⟩, ne.1, ne.2.2.symm, ne.2.1.symm, h2, h3, openSegment_symm _ _ _, fun x hx => ?_⟩
      obtain ⟨α, β, γ, a0, b0, c0, h4, h5⟩ := exists_weights k hx
      exact ⟨β, α, γ, b0, a0, c0, by linarith, h5.trans (by module)⟩
  have hx : ∃ l, S.tri t l = S.tri t (k + 2) := ⟨_, rfl⟩
  have im : ∀ {v}, (∃ k, S.tri t k = v) → S.pos v ∈ S.hl t := by rintro v ⟨k, rfl⟩; exact subset_convexHull ℝ _ ⟨k, rfl⟩
  set x := S.tri t (k + 2)
  have eb : S.pos v - S.pos p = τ • (b - a) := by rw [ev, ea]; unfold pt; module
  have pv : φ a < φ (S.pos v) := by
    have := congrArg φ eb
    rw [map_sub, map_smul, map_sub, ea, smul_eq_mul] at this
    nlinarith [mul_pos t0 (sub_pos.2 hφ)]
  have px : φ a ≤ φ (S.pos x) := by
    rcases h1.hull t with h2 | h2
    · exact absurd (h2 _ (im hv)) (not_le.2 pv)
    · exact h2 _ (im hx)
  obtain ⟨ψ, p1, p2, -⟩ := exists_functional (e := (S.pos v - S.pos p) + (S.pos x - S.pos p)) (q := S.pos v - S.pos p) (q' := S.pos v - S.pos p)
    (fun α β γ hα hβ h2 => by
      have h3 : (-γ) • (S.pos x - S.pos p) + (α + β - γ) • (S.pos v - S.pos p) = 0 := by
        rw [← add_smul, smul_add] at h2
        rw [sub_smul, h2]; module
      have h4 := indep hp hx hv hxp hvx.symm h3
      have h5 := indep hp hv hx hpv hvx (by rw [add_comm]; exact h3)
      constructor <;> linarith)
  refine ⟨ψ, fun {K' S'} r h2 t' ha σ s0 s1 hs y hy hya => ?_⟩
  obtain ⟨j, hj⟩ := r.hl_subset t'
  have cj : Convex ℝ (S.hl j) := convex_convexHull ℝ _
  obtain rfl : j = t := by
    refine eq_of_mem_edge hT (n := pt a b (min σ τ / 2)) ?_ (pt_mem_convex cj (hj ha) (hj hs) (by positivity) (by linarith [min_le_left σ τ]) s0)
    rw [← hop, ea, ev]
    have h3 : min σ τ / 2 / τ * τ = min σ τ / 2 := div_mul_cancel₀ _ t0.ne'
    refine ⟨1 - min σ τ / 2 / τ, min σ τ / 2 / τ, ?_, by positivity, by ring, ?_⟩
    · rw [sub_pos, div_lt_one t0]; linarith [min_le_right σ τ]
    · unfold pt; rw [smul_add, smul_smul, h3]; module
  obtain ⟨α, β, γ, a0, b0, c0, h3, h4⟩ := hw y (hj hy)
  have h5 : y - a = β • (S.pos v - S.pos p) + γ • (S.pos x - S.pos p) := by
    rw [h4, ← ea, show α = 1 - β - γ by linarith]; module
  have h6 : ψ a ≤ ψ y := by
    rcases h2.hull t' with h7 | h7
    · have h8 := h7 _ hs
      have h9 : ψ (pt a b σ) - ψ a = σ * ψ (b - a) := by rw [← map_sub, ← smul_eq_mul, ← map_smul]; congr 1; unfold pt; module
      rw [eb, map_smul, smul_eq_mul] at p2
      have := mul_pos s0 (pos_of_mul_pos_right p2 t0.le)
      linarith
    · exact h7 _ hy
  have h7 : ψ y - ψ a = (β - γ) * ψ (S.pos v - S.pos p) := by
    rw [← map_sub, h5, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    rw [map_add] at p1
    linear_combination γ * p1
  have h8 : γ ≤ β := by
    by_contra h8
    nlinarith [mul_pos (sub_pos.2 (not_le.1 h8)) p2]
  have h9 : 0 < β := lt_of_le_of_ne b0 fun h9 => hya (by
    have : γ = 0 := by linarith
    rw [← h9, this, zero_smul, zero_smul, add_zero] at h5; exact sub_eq_zero.1 h5)
  have h10 : φ y - φ a = β * (φ (S.pos v) - φ a) + γ * (φ (S.pos x) - φ a) := by
    rw [← map_sub, h5, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, map_sub, map_sub, ea]
  nlinarith [mul_pos h9 (sub_pos.2 pv), mul_nonneg c0 (sub_nonneg.2 px)]

/-- The link `M` runs around the triangle with the corners `c i`. -/
structure Runs (M : PolygonalLink ℝ (Fin 3 → ℝ)) (c : Fin 3 → Fin 3 → ℝ) : Prop where
  uniq : ∀ {i j : Fin 3} {τ τ' : ℝ}, 0 ≤ τ → τ < 1 → 0 ≤ τ' → τ' < 1 → pt (c i) (c (i + 1)) τ = pt (c j) (c (j + 1)) τ' → i = j ∧ τ = τ'
  edge : ∀ e ∈ M.dedges, ∃ (i : Fin 3) (τ τ' : ℝ), 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧ e.1 = pt (c i) (c (i + 1)) τ ∧ e.2 = pt (c i) (c (i + 1)) τ'
  corner : ∀ i, c i ∈ vset M

lemma Runs.of_around {M : PolygonalLink ℝ (Fin 3 → ℝ)} {c : Fin 3 → Fin 3 → ℝ} (h : Around M (c 0) (c 1) (c 2)) (F : Frame ℝ (c 0) (c 1) (c 2)) :
    Runs M c := by
  obtain ⟨N, h1, h2⟩ := h
  have all : ∀ p : Fin 3 → Prop, p 0 → p 1 → p 2 → ∀ i, p i := by
    intro p p0 p1 p2 i; fin_cases i; exacts [p0, p1, p2]
  have hN : ∀ i, (c i, c (i + 1)) ∈ N.dedges := by
    refine all _ ?_ ?_ ?_ <;> rw [h1]
    exacts [.inl rfl, .inr (.inl rfl), .inr (.inr rfl)]
  have hN' : ∀ e ∈ N.dedges, ∃ i, e = (c i, c (i + 1)) := by
    intro e he; rw [h1] at he
    rcases he with rfl | rfl | rfl
    exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩]
  have c01 : c 0 ≠ c 1 := fun e => one_ne_zero (F 1 0 (by rw [e]; simp)).1
  have c02 : c 0 ≠ c 2 := fun e => one_ne_zero (F 0 1 (by rw [e]; simp)).2
  have c12 : c 1 ≠ c 2 := fun e => one_ne_zero (F 1 (-1) (by rw [e]; module)).1
  have ci : Function.Injective c := by
    have : ∀ i j, c i = c j → i = j := by
      refine all _ ?_ ?_ ?_ <;> refine all _ ?_ ?_ ?_ <;> intro e
      exacts [rfl, absurd e c01, absurd e c02, absurd e.symm c01, rfl, absurd e c12, absurd e.symm c02, absurd e.symm c12, rfl]
    exact fun i j => this i j
  refine ⟨fun {i j τ τ'} t0 t1 t0' t1' e => ?_, fun e he => ?_, fun i => ?_⟩
  · obtain rfl := ci (Prod.mk.inj (dedge_unique (hN i) (hN j) t0 t1 t0' t1' e)).1
    refine ⟨rfl, ?_⟩
    have h3 : (τ - τ') • (c (i + 1) - c i) = 0 := by
      have := sub_eq_zero.2 e
      rw [← this]; unfold pt; module
    rcases smul_eq_zero.1 h3 with h3 | h3
    · linarith
    · exact absurd (ci (sub_eq_zero.1 h3)) ((by decide : ∀ i : Fin 3, i + 1 ≠ i) i)
  · obtain ⟨a, b, hab, τ, τ', t0, t1, t2, e1, e2⟩ := h2.edge e he
    obtain ⟨i, hi⟩ := hN' _ hab
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hi
    exact ⟨i, τ, τ', t0, t1, t2, e1, e2⟩
  · obtain ⟨q, hq⟩ := h2.vtx _ (hN i)
    exact ⟨_, hq, rfl⟩

/-- A vertex that is not on a part stays off this part in a subdivision. -/
lemma not_mem_part {K K' M M' : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SubdividedBy K K') (hM : M.dedges ⊆ K.dedges) (h' : SubdividedBy M M')
    (hb : ∃ z ∈ vset K, z ∉ vset M) : ∃ z ∈ vset K', z ∉ vset M' := by
  obtain ⟨_, ⟨⟨z, z'⟩, he, rfl⟩, hz⟩ := hb
  obtain ⟨q, hq⟩ := h.vtx _ he
  refine ⟨z, ⟨_, hq, rfl⟩, ?_⟩
  rintro ⟨e, he', e1⟩
  obtain ⟨a, b, hab, τ, τ', t0, t1, t2, e2, -⟩ := h'.edge e he'
  have := dedge_unique he (hM hab) le_rfl one_pos t0 (t1.trans_le t2) (by rw [pt_zero]; exact e1.symm.trans e2)
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj this
  exact hz ⟨_, hab, rfl⟩

/-- An edge of the boundary belongs to a triangle. -/
lemma exists_bd {p p' : Fin 3 → ℝ} (h : (p, p') ∈ K.dedges) : ∃ t k, S.Bd t k ∧ S.pos (S.tri t k) = p ∧ S.pos (S.tri t (k + 1)) = p' := by
  rw [S.boundary] at h
  obtain ⟨t, k, e, h1⟩ := h
  exact ⟨t, k, fun u l h2 => h1 u l (Prod.ext h2.1 h2.2), (Prod.mk.inj e).1.symm, (Prod.mk.inj e).2.symm⟩

/-- **A subdivision with good corners.** -/
theorem exists_ready (S : SeifertSurface K) (hs : S.Simple) (hc : S.Connected) {M : PolygonalLink ℝ (Fin 3 → ℝ)} (hM : M.dedges ⊆ K.dedges)
    {c : Fin 3 → Fin 3 → ℝ} (hA : Around M (c 0) (c 1) (c 2)) (F : Frame ℝ (c 0) (c 1) (c 2)) (hg : ∀ i, S.WallAt (c (i + 2)) (c i) (c (i + 1)))
    (hb : ∃ z ∈ vset K, z ∉ vset M) :
    ∃ (K' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface K') (M' : PolygonalLink ℝ (Fin 3 → ℝ)) (g : Fin 3 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ),
      Refined S S' ∧ S'.Ready M' c g ∧ SubdividedBy M M' ∧ ∃ z ∈ vset K', z ∉ vset M' := by
  have ar : ∀ {M'}, SubdividedBy M M' → Around M' (c 0) (c 1) (c 2) := fun h => by
    obtain ⟨N, h1, h2⟩ := hA; exact ⟨N, h1, h2.trans h⟩
  have e3 : ∀ i : Fin 3, i + 2 + 1 = i := by decide
  have mem3 : ∀ {α : Type} (f : Fin 3 → α) (i : Fin 3), f i ∈ List.ofFn f := fun f i => List.mem_ofFn.2 ⟨i, rfl⟩
  choose g g1 g2 g3 using hg
  obtain ⟨K₁, S₁, r₁, h1⟩ := exists_oneSides (List.ofFn fun i => (g i, g i (c i))) S hs
  replace h1 : ∀ i, S₁.OneSide (g i) (g i (c i)) := fun i => h1 _ (mem3 (fun i => (g i, g i (c i))) i)
  obtain ⟨M₁, hM₁, s₁⟩ := r₁.sub.exists_part hM
  have R₁ := Runs.of_around (ar s₁) F
  -- the planes for the first and the last triangle at each corner
  have outs : ∀ i, ∃ ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, ∀ {K' : PolygonalLink ℝ (Fin 3 → ℝ)} {S' : SeifertSurface K'}, Refined S₁ S' →
      S'.OneSide ψ (ψ (c i)) → S'.OffAt (c i) (c (i + 1)) (g i) := by
    intro i
    obtain ⟨⟨p, p'⟩, he, e⟩ := R₁.corner i
    simp only at e
    subst e
    obtain ⟨j, σ, σ', s0, s1, s2, e1, e2⟩ := R₁.edge _ he
    obtain ⟨rfl, rfl⟩ := R₁.uniq le_rfl one_pos s0 (s1.trans_le s2) (pt_zero.trans e1)
    obtain ⟨t, k, ht, e4, e5⟩ := S₁.exists_bd (hM₁ he)
    exact exists_off ht s1 (.inl ⟨e4, e5.trans e2⟩) (h1 i) (g2 i)
  have ins : ∀ i, ∃ ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, ∀ {K' : PolygonalLink ℝ (Fin 3 → ℝ)} {S' : SeifertSurface K'}, Refined S₁ S' →
      S'.OneSide ψ (ψ (c i)) → S'.OffAt (c i) (c (i + 2)) (-g i) := by
    intro i
    obtain ⟨p, he⟩ := exists_prev_edge (R₁.corner i)
    obtain ⟨j, σ, σ', s0, s1, s2, e1, e2⟩ := R₁.edge _ he
    simp only at e1 e2
    obtain ⟨rfl, rfl⟩ : j = i + 2 ∧ σ' = 1 := by
      rcases s2.lt_or_eq with s2 | rfl
      · have := (R₁.uniq le_rfl one_pos (s0.trans s1.le) s2 (pt_zero.trans e2)).2; linarith
      · rw [pt_one] at e2
        have := (R₁.uniq le_rfl one_pos le_rfl one_pos (pt_zero.trans (e2.trans pt_zero.symm))).1
        exact ⟨(by decide : ∀ i j : Fin 3, i = j + 1 → j = i + 2) i j this, rfl⟩
    obtain ⟨t, k, ht, e4, e5⟩ := S₁.exists_bd (hM₁ he)
    refine exists_off ht (τ := 1 - σ) (by linarith) (.inr ⟨e5, e4.trans (e1.trans ?_)⟩) (fun t => ?_) ?_
    · rw [e3]; unfold pt; module
    · rcases h1 i t with h | h
      · exact .inr fun k => neg_le_neg (h k)
      · exact .inl fun k => neg_le_neg (h k)
    · exact neg_lt_neg (g1 i)
  choose ψ hψ using outs
  choose χ hχ using ins
  obtain ⟨K₂, S₂, r₂, h2⟩ := exists_oneSides ((List.ofFn fun i => (ψ i, ψ i (c i))) ++ List.ofFn fun i => (χ i, χ i (c i))) S₁ r₁.simple
  have o₂ : ∀ i, S₂.OffAt (c i) (c (i + 1)) (g i) := fun i =>
    hψ i r₂ (h2 _ (List.mem_append_left _ (mem3 (fun i => (ψ i, ψ i (c i))) i)))
  have i₂ : ∀ i, S₂.OffAt (c i) (c (i + 2)) (-g i) := fun i =>
    hχ i r₂ (h2 _ (List.mem_append_right _ (mem3 (fun i => (χ i, χ i (c i))) i)))
  obtain ⟨M₂, hM₂, s₂⟩ := r₂.sub.exists_part hM₁
  have b₁ := not_mem_part r₁.sub hM s₁ hb
  have b₂ := not_mem_part r₂.sub hM₁ s₂ b₁
  obtain ⟨K₃, S₃, M₃, r₃, hM₃, s₃, b₃, hR⟩ := S₂.exists_rim r₂.simple (r₂.conn (r₁.conn hc)) hM₂ ((ar (s₁.trans s₂)).knot F) b₂
  have s := (s₁.trans s₂).trans s₃
  have R₃ := Runs.of_around (ar s) F
  have fl : S₃.Flat M₃ c := ⟨hM₃, hR, R₃.uniq, R₃.edge, R₃.corner⟩
  have r := (r₁.trans r₂).trans r₃
  have im : ∀ {t v}, (∃ k, S₃.tri t k = v) → S₃.pos v ∈ S₃.hl t := by rintro t v ⟨k, rfl⟩; exact subset_convexHull ℝ _ ⟨k, rfl⟩
  refine ⟨K₃, S₃, M₃, g, r, ⟨fl, fun i => ⟨g2 i, ?_⟩, fun i => (g3 i).refined r, fun i t => ((h1 i).refined (r₂.trans r₃)).hull t,
    fun {i t a v x} ht hv ha => ?_, fun {i t a v x} ht hv ha => ?_⟩, s, b₃⟩
  · have := g1 (i + 1)
    rwa [(by decide : ∀ i : Fin 3, i + 1 + 2 = i) i] at this
  · have ha' : a ∈ S₃.on M₃ := mem_on.2 (ha ▸ R₃.corner i)
    obtain ⟨j, σ, σ', s0, s1, s2, e1, e2⟩ := R₃.edge _ (fl.mem_of_is ht ha' hv)
    simp only at e1 e2
    obtain ⟨rfl, rfl⟩ := R₃.uniq le_rfl one_pos s0 (s1.trans_le s2) (pt_zero.trans (ha.symm.trans e1))
    obtain ⟨m1, m2, m3⟩ := ht.at
    exact (o₂ i).refined r₃ t (ha ▸ im m1) σ' s1 s2 (e2 ▸ im m2) _ (im m3) fun e =>
      ht.rot.rot.ne S₃.tri_injective (S₃.pos_injective (e.trans ha.symm))
  · have ha' : a ∈ S₃.on M₃ := mem_on.2 (ha ▸ R₃.corner i)
    obtain ⟨j, σ, σ', s0, s1, s2, e1, e2⟩ := R₃.edge _ (fl.mem_of_is ht hv ha')
    simp only at e1 e2
    rw [ha] at e2
    obtain ⟨rfl, rfl⟩ : j = i + 2 ∧ σ' = 1 := by
      rcases s2.lt_or_eq with s2 | rfl
      · have := (R₃.uniq le_rfl one_pos (s0.trans s1.le) s2 (pt_zero.trans e2)).2; linarith
      · rw [pt_one] at e2
        have := (R₃.uniq le_rfl one_pos le_rfl one_pos (pt_zero.trans (e2.trans pt_zero.symm))).1
        exact ⟨(by decide : ∀ i j : Fin 3, i = j + 1 → j = i + 2) i j this, rfl⟩
    obtain ⟨m1, m2, m3⟩ := ht.at
    have e4 : S₃.pos v = pt (c i) (c (i + 2)) (1 - σ) := by rw [e1, e3]; unfold pt; module
    exact neg_lt_neg_iff.1 ((i₂ i).refined r₃ t (ha ▸ im m2) (1 - σ) (by linarith) (by linarith) (e4 ▸ im m1) _ (im m3) fun e =>
      ht.rot.ne S₃.tri_injective (S₃.pos_injective (e.trans ha.symm)).symm)

end SeifertSurface

end QOU.MathlibExt.PL
