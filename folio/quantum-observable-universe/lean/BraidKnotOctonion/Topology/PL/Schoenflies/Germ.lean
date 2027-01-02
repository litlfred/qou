/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.LevelNest

set_option autoImplicit false

/-!
# A surface just above a level

Let `x` be a point of a triangulated surface `A` at the level `c`. A **germ** at `x` says that just above the level the surface
is, near `x`, the union of two half-strips `x + α u + s d` and `x + α u' + s d` with `α ≥ 0` and the height `s > 0`.

The triangles of `Q` do not cross the level `c`. Let `up` be the set of the triangles that go above the level, and `rim` its
boundary edges. They are at the level `c`.

* `Germ.triangle` : the triangles above the level at `x` are in the planes of the half-strips.
* `Germ.exists_rim` : in the directions `u` and `u'` there are edges of the rim at `x`.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {A : Set (Fin 3 → ℝ)} {x d u u' : Fin 3 → ℝ}

/-- **The surface `A` above the level of `x`, near `x`.** -/
structure Germ (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (A : Set (Fin 3 → ℝ)) (x d u u' : Fin 3 → ℝ) : Prop where
  d1 : φ d = 1
  u0 : φ u = 0
  u0' : φ u' = 0
  ne : u ≠ 0
  ne' : u' ≠ 0
  npos : ∀ k : ℝ, 0 < k → u' ≠ k • u
  near : ∀ᶠ y in 𝓝 x, φ x < φ y →
    (y ∈ A ↔ ∃ α : ℝ, 0 ≤ α ∧ (y = x + α • u + (φ y - φ x) • d ∨ y = x + α • u' + (φ y - φ x) • d))

lemma Germ.symm (h : Germ φ A x d u u') : Germ φ A x d u' u where
  d1 := h.d1
  u0 := h.u0'
  u0' := h.u0
  ne := h.ne'
  ne' := h.ne
  npos k hk e := h.npos k⁻¹ (inv_pos.2 hk) (by rw [e, smul_smul, inv_mul_cancel₀ hk.ne', one_smul])
  near := h.near.mono fun y hy hl => (hy hl).trans ⟨fun ⟨α, h0, h1⟩ => ⟨α, h0, h1.symm⟩, fun ⟨α, h0, h1⟩ => ⟨α, h0, h1.symm⟩⟩

/-- A property that holds near `x` holds at `x + s v + t w` for all small `s` and `t`. -/
lemma exists_small_comb {p : (Fin 3 → ℝ) → Prop} (h : ∀ᶠ y in 𝓝 x, p y) (v w : Fin 3 → ℝ) :
    ∃ ε > 0, ∀ s t : ℝ, |s| < ε → |t| < ε → p (x + s • v + t • w) := by
  have hf : ContinuousAt (fun q : ℝ × ℝ => x + q.1 • v + q.2 • w) (0, 0) := by fun_prop
  have h' : ∀ᶠ y in 𝓝 ((fun q : ℝ × ℝ => x + q.1 • v + q.2 • w) (0, 0)), p y := by simpa using h
  obtain ⟨ε, h0, h1⟩ := Metric.eventually_nhds_iff.1 (hf.eventually h')
  refine ⟨ε, h0, fun s t hs ht => h1 (y := (s, t)) ?_⟩
  rw [Prod.dist_eq, max_lt_iff]
  exact ⟨by simpa using hs, by simpa using ht⟩

/-- **A triangle above the level at `x`** is in the plane of one of the half-strips. -/
theorem Germ.triangle (hG : Germ φ A x d u u') {w z : Fin 3 → ℝ} (hA : convexHull ℝ {x, w, z} ⊆ A) (hw : φ w = φ x)
    (hz : φ x < φ z) (hwx : w ≠ x) :
    (∃ κ : ℝ, 0 < κ ∧ (w - x = κ • u ∨ w - x = κ • u')) ∧ ∃ μ : ℝ, z - x = (φ z - φ x) • d + μ • (w - x) := by
  set ζ := φ z - φ x with hζ
  have hζ0 : 0 < ζ := sub_pos.2 hz
  set m := z - x - ζ • d with hm
  obtain ⟨ε, h0, hε⟩ := exists_small_comb hG.near (w - x) (z - x)
  set η := min (ε / 2) (1 / 2) with hη
  have η0 : 0 < η := lt_min (by linarith) (by norm_num)
  have ηε : η < ε := (min_le_left _ _).trans_lt (by linarith)
  have ηh : η ≤ 1 / 2 := min_le_right _ _
  have key : ∀ s t : ℝ, 0 ≤ s → s ≤ η → 0 < t → t ≤ η →
      ∃ α : ℝ, 0 ≤ α ∧ (s • (w - x) + t • m = α • u ∨ s • (w - x) + t • m = α • u') := by
    intro s t hs hs' ht ht'
    have hl : φ (x + s • (w - x) + t • (z - x)) = φ x + t * ζ := by
      simp only [map_add, map_smul, map_sub, hw, smul_eq_mul, sub_self, mul_zero, add_zero, hζ]
    have h1 := hε s t (by rw [abs_of_nonneg hs]; linarith) (by rw [abs_of_pos ht]; linarith)
    rw [hl] at h1
    obtain ⟨α, h2, h3⟩ := (h1 (by nlinarith)).1 (hA (by
      have := mem_hull_three (a := x) (b := w) (c := z) (i := 1 - s - t) (j := s) (k := t) (by linarith) hs ht.le (by ring)
      rwa [show (1 - s - t) • x + s • w + t • z = x + s • (w - x) + t • (z - x) by module] at this))
    refine ⟨α, h2, h3.imp (fun h3 => ?_) fun h3 => ?_⟩
    · have : s • (w - x) + t • m = (x + s • (w - x) + t • (z - x)) - x - (t * ζ) • d := by rw [hm]; module
      rw [this, h3]; module
    · have : s • (w - x) + t • m = (x + s • (w - x) + t • (z - x)) - x - (t * ζ) • d := by rw [hm]; module
      rw [this, h3]; module
  -- the direction of the edge is on the line of one of the rays, and so is `m`
  suffices H : ∀ {u u' : Fin 3 → ℝ}, u ≠ 0 → u' ≠ 0 → (∀ s t : ℝ, 0 ≤ s → s ≤ η → 0 < t → t ≤ η →
      ∃ α : ℝ, 0 ≤ α ∧ (s • (w - x) + t • m = α • u ∨ s • (w - x) + t • m = α • u')) → ∀ t₁ t₂ α₁ α₂ : ℝ, t₁ ≠ t₂ →
        η • (w - x) + t₁ • m = α₁ • u → η • (w - x) + t₂ • m = α₂ • u →
          (∃ κ : ℝ, 0 < κ ∧ (w - x = κ • u ∨ w - x = κ • u')) ∧ ∃ μ : ℝ, m = μ • (w - x) by
    have fin : (∃ κ : ℝ, 0 < κ ∧ (w - x = κ • u ∨ w - x = κ • u')) ∧ ∃ μ : ℝ, m = μ • (w - x) := by
      obtain ⟨α₁, -, h1⟩ := key η η η0.le le_rfl η0 le_rfl
      obtain ⟨α₂, -, h2⟩ := key η (η / 2) η0.le le_rfl (by linarith) (by linarith)
      obtain ⟨α₃, -, h3⟩ := key η (η / 4) η0.le le_rfl (by linarith) (by linarith)
      have key' : ∀ s t : ℝ, 0 ≤ s → s ≤ η → 0 < t → t ≤ η →
          ∃ α : ℝ, 0 ≤ α ∧ (s • (w - x) + t • m = α • u' ∨ s • (w - x) + t • m = α • u) := fun s t a b c d =>
        let ⟨α, h, h'⟩ := key s t a b c d; ⟨α, h, h'.symm⟩
      have sw : ∀ {P : Prop}, (∃ κ : ℝ, 0 < κ ∧ (w - x = κ • u' ∨ w - x = κ • u)) ∧ P →
          (∃ κ : ℝ, 0 < κ ∧ (w - x = κ • u ∨ w - x = κ • u')) ∧ P := fun ⟨⟨κ, h, h'⟩, h''⟩ => ⟨⟨κ, h, h'.symm⟩, h''⟩
      have n12 : η ≠ η / 2 := by linarith
      have n13 : η ≠ η / 4 := by linarith
      have n23 : η / 2 ≠ η / 4 := by linarith
      rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3
      exacts [H hG.ne hG.ne' key _ _ _ _ n12 h1 h2, H hG.ne hG.ne' key _ _ _ _ n12 h1 h2, H hG.ne hG.ne' key _ _ _ _ n13 h1 h3,
        sw (H hG.ne' hG.ne key' _ _ _ _ n23 h2 h3), H hG.ne hG.ne' key _ _ _ _ n23 h2 h3, sw (H hG.ne' hG.ne key' _ _ _ _ n13 h1 h3),
        sw (H hG.ne' hG.ne key' _ _ _ _ n12 h1 h2), sw (H hG.ne' hG.ne key' _ _ _ _ n12 h1 h2)]
    obtain ⟨h1, μ, h2⟩ := fin
    exact ⟨h1, μ, by rw [← h2, hm]; module⟩
  intro u u' hu hu' key t₁ t₂ α₁ α₂ hne h1 h2
  have hne' : t₁ - t₂ ≠ 0 := sub_ne_zero.2 hne
  have hm' : m = ((α₁ - α₂) / (t₁ - t₂)) • u := by
    have : (t₁ - t₂) • m = (α₁ - α₂) • u := by rw [sub_smul, sub_smul, ← h1, ← h2]; abel
    rw [div_eq_inv_mul, mul_smul, ← this, smul_smul, inv_mul_cancel₀ hne', one_smul]
  set ν := (α₁ - α₂) / (t₁ - t₂)
  have hw' : w - x = ((α₁ - t₁ * ν) / η) • u := by
    have : η • (w - x) = (α₁ - t₁ * ν) • u := by rw [sub_smul, ← h1, mul_smul, ← hm']; abel
    rw [div_eq_inv_mul, mul_smul, ← this, smul_smul, inv_mul_cancel₀ η0.ne', one_smul]
  set κ := (α₁ - t₁ * ν) / η
  have hκ : κ ≠ 0 := fun h => hwx (sub_eq_zero.1 (by rw [hw', h, zero_smul]))
  refine ⟨?_, ν / κ, by rw [hw', smul_smul, div_mul_cancel₀ _ hκ]; exact hm'⟩
  rcases lt_or_gt_of_ne hκ with hκ | hκ
  · -- the edge goes against `u`
    have hp : 0 < |ν| + 1 := by positivity
    set t := min η (η * (-κ) / (2 * (|ν| + 1))) with ht
    have t0 : 0 < t := lt_min η0 (div_pos (mul_pos η0 (neg_pos.2 hκ)) (by linarith))
    obtain ⟨α, hα, h⟩ := key η t η0.le le_rfl t0 (min_le_left _ _)
    have e : η • (w - x) + t • m = (η * κ + t * ν) • u := by rw [hw', hm']; module
    have hlt : η * κ + t * ν < 0 := by
      have h3 : t * (2 * (|ν| + 1)) ≤ η * (-κ) := (le_div_iff₀ (by linarith)).1 (min_le_right _ _)
      nlinarith [le_abs_self ν, abs_nonneg ν, mul_pos η0 (neg_pos.2 hκ), mul_nonneg t0.le (sub_nonneg.2 (le_abs_self ν))]
    rw [e] at h
    rcases h with h | h
    · have : (η * κ + t * ν - α) • u = 0 := by rw [sub_smul, h, sub_self]
      exact absurd ((smul_eq_zero.1 this).resolve_right hu) (by linarith)
    · have hα' : 0 < α := lt_of_le_of_ne hα fun h' => by
        rw [← h', zero_smul] at h
        exact hlt.ne ((smul_eq_zero.1 h).resolve_right hu)
      refine ⟨κ / (η * κ + t * ν) * α, mul_pos (div_pos_of_neg_of_neg hκ hlt) hα', Or.inr ?_⟩
      rw [mul_smul, ← h, smul_smul, div_mul_cancel₀ _ hlt.ne]
      exact hw'
  · exact ⟨κ, hκ, Or.inl hw'⟩

/-! ## The triangles above the level -/

variable {S : Type} [Fintype S] [DecidableEq S] {Q : Triangles S}

/-- The triangles that go above the level. -/
noncomputable def Triangles.up (Q : Triangles S) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) : Finset S :=
  (Set.toFinite {t | ∃ k, c < φ (Q.P t k)}).toFinset

omit [DecidableEq S] in
lemma Triangles.mem_up {t : S} : t ∈ Q.up φ c ↔ ∃ k, c < φ (Q.P t k) := Set.Finite.mem_toFinset _

/-- No triangle crosses the level. -/
def Triangles.OneSided (Q : Triangles S) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) : Prop :=
  ∀ t, (∀ k, φ (Q.P t k) ≤ c) ∨ ∀ k, c ≤ φ (Q.P t k)

omit [DecidableEq S] in
lemma Triangles.OneSided.le (h : Q.OneSided φ c) {t : S} (ht : t ∈ Q.up φ c) : ∀ k, c ≤ φ (Q.P t k) := by
  obtain ⟨k, hk⟩ := Triangles.mem_up.1 ht
  exact (h t).resolve_left fun h => absurd (h k) (not_le.2 hk)

omit [DecidableEq S] in
/-- A point of the surface above the level is in a triangle above the level. -/
lemma Triangles.mem_area_up {y : Fin 3 → ℝ} (hy : y ∈ area ℝ Q.P univ) (hc : c < φ y) : y ∈ area ℝ Q.P (Q.up φ c) := by
  obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hy
  refine Set.mem_iUnion₂.2 ⟨t, Triangles.mem_up.2 ?_, ht⟩
  by_contra hcon
  push_neg at hcon
  exact absurd (convexHull_min (t := {y | φ y ≤ c}) (by rintro _ ⟨k, rfl⟩; exact hcon k) (convex_halfSpace_le φ.isLinear c) ht)
    (not_le.2 hc)

omit [DecidableEq S] in
/-- Two points of a triangle above the level that are at the level are on an edge at the level. -/
lemma Triangles.OneSided.exists_edge (h : Q.OneSided φ c) {t : S} (ht : t ∈ Q.up φ c) {x y : Fin 3 → ℝ} (hxy : x ≠ y)
    (hx : x ∈ convexHull ℝ (Set.range (Q.P t))) (hy : y ∈ convexHull ℝ (Set.range (Q.P t))) (hxc : φ x = c) (hyc : φ y = c) :
    ∃ k, φ (Q.P t k) = c ∧ φ (Q.P t (k + 1)) = c ∧ c < φ (Q.P t (k + 1 + 1)) ∧ x ∈ segment ℝ (Q.P t k) (Q.P t (k + 1)) ∧
      y ∈ segment ℝ (Q.P t k) (Q.P t (k + 1)) := by
  have hA : ∀ a ∈ Set.range (Q.P t), c ≤ φ a := by rintro _ ⟨k, rfl⟩; exact h.le ht k
  have h1 := mem_hull_side (Or.inr hA) hx hxc
  have h2 := mem_hull_side (Or.inr hA) hy hyc
  obtain ⟨n, hn⟩ := Triangles.mem_up.1 ht
  have cases3 : ∀ l, l = n ∨ l = n + 1 ∨ l = n + 1 + 1 := fun l => (by decide : ∀ n k : Fin 3, k = n ∨ k = n + 1 ∨ k = n + 1 + 1) n l
  have sub : ∀ a ∈ {a ∈ Set.range (Q.P t) | φ a = c}, a = Q.P t (n + 1) ∨ a = Q.P t (n + 1 + 1) := by
    rintro _ ⟨⟨l, rfl⟩, hl⟩
    rcases cases3 l with rfl | rfl | rfl
    exacts [absurd hl hn.ne', Or.inl rfl, Or.inr rfl]
  have single : ∀ q : Fin 3 → ℝ, ¬ {a ∈ Set.range (Q.P t) | φ a = c} ⊆ {q} := fun q hq => by
    have h1 := convexHull_mono hq h1
    have h2 := convexHull_mono hq h2
    rw [convexHull_singleton] at h1 h2
    exact hxy (h1.trans h2.symm)
  refine ⟨n + 1, ?_, ?_, ?_, ?_, ?_⟩
  · by_contra hcon
    exact single (Q.P t (n + 1 + 1)) fun a ha => (sub a ha).resolve_left fun e => hcon (e ▸ ha.2)
  · by_contra hcon
    exact single (Q.P t (n + 1)) fun a ha => (sub a ha).resolve_right fun e => hcon (e ▸ ha.2)
  · rw [show n + 1 + 1 + 1 = n from (by decide : ∀ n : Fin 3, n + 1 + 1 + 1 = n) n]; exact hn
  · rw [← convexHull_pair]
    exact convexHull_mono (fun a ha => sub a ha) h1
  · rw [← convexHull_pair]
    exact convexHull_mono (fun a ha => sub a ha) h2

/-- An end of a segment in a given direction. -/
lemma exists_end {a b x u : Fin 3 → ℝ} {α : ℝ} (hα : 0 < α) (hu : u ≠ 0) (h1 : x ∈ segment ℝ a b) (h2 : x + α • u ∈ segment ℝ a b) :
    ∃ w, (w = a ∨ w = b) ∧ ∃ κ : ℝ, 0 < κ ∧ w - x = κ • u := by
  rw [segment_eq_image'] at h1 h2
  obtain ⟨s, ⟨s0, s1⟩, hs⟩ := h1
  obtain ⟨t, ⟨t0, t1⟩, ht⟩ := h2
  dsimp only at hs ht
  have h : α • u = (t - s) • (b - a) := by
    have : α • u = (x + α • u) - x := by abel
    rw [this, ← ht, ← hs]; module
  rcases lt_trichotomy s t with g | rfl | g
  · refine ⟨b, Or.inr rfl, (1 - s) * (α / (t - s)), mul_pos (by linarith) (div_pos hα (by linarith)), ?_⟩
    rw [mul_smul, div_eq_inv_mul, mul_smul, h, smul_smul (t - s)⁻¹, inv_mul_cancel₀ (by linarith), ← hs]; module
  · rw [sub_self, zero_smul] at h
    exact absurd ((smul_eq_zero.1 h).resolve_left hα.ne') hu
  · refine ⟨a, Or.inl rfl, s * (α / (s - t)), mul_pos (by linarith) (div_pos hα (by linarith)), ?_⟩
    have h' : α • u = (s - t) • (a - b) := by rw [h]; module
    rw [mul_smul, div_eq_inv_mul, mul_smul, h', smul_smul (s - t)⁻¹, inv_mul_cancel₀ (by linarith), ← hs]; module

/-- **The rim has an edge in the direction of each half-strip.** -/
theorem Germ.exists_rim (h1 : Q.OneSided φ c) (hs : ∀ t u, Set.range (Q.P t) = Set.range (Q.P u) → t = u)
    (hG : Germ φ (area ℝ Q.P univ) x d u u') (hx : φ x = c) :
    ∃ e ∈ bd Q.P (Q.up φ c), x ∈ segment ℝ e.1 e.2 ∧ ∃ α : ℝ, 0 < α ∧ x + α • u ∈ segment ℝ e.1 e.2 := by
  have hcl : IsClosed (area ℝ Q.P (Q.up φ c)) := isClosed_area _ _
  -- points in the direction `u` are in triangles above the level
  obtain ⟨ε, h0, hε⟩ := exists_small_comb hG.near u d
  have ha : ∀ α s : ℝ, 0 ≤ α → α < ε → 0 < s → s < ε → x + α • u + s • d ∈ area ℝ Q.P (Q.up φ c) := fun α s h2 h3 h4 h5 => by
    have hl : φ (x + α • u + s • d) = c + s := by simp [hG.u0, hG.d1, hx]
    have := hε α s (by rwa [abs_of_nonneg h2]) (by rwa [abs_of_pos h4])
    rw [hl, hx] at this
    exact Triangles.mem_area_up ((this (by linarith)).2 ⟨α, h2, Or.inl (by congr 2; ring)⟩) (by rw [hl]; linarith)
  have hb : ∀ α : ℝ, 0 ≤ α → α < ε → x + α • u ∈ area ℝ Q.P (Q.up φ c) := fun α h2 h3 => by
    rw [← hcl.closure_eq, mem_closure_iff_nhds]
    intro O hO
    obtain ⟨ε', h4, h5⟩ := exists_small_comb (p := (· ∈ O)) hO d 0
    have hm : 0 < min ε ε' / 2 := by have := lt_min h0 h4; linarith
    have hm' : min ε ε' / 2 < min ε ε' := by linarith [lt_min h0 h4]
    refine ⟨_, by have := h5 (min ε ε' / 2) 0 (by rw [abs_of_pos hm]; exact hm'.trans_le (min_le_right _ _)) (by simpa using h4)
                  simpa using this, ha α _ h2 h3 hm (hm'.trans_le (min_le_left _ _))⟩
  -- one triangle contains `x` and such a point
  obtain ⟨t, ht, hxt, α, hα, hαt⟩ : ∃ t ∈ Q.up φ c, x ∈ convexHull ℝ (Set.range (Q.P t)) ∧
      ∃ α : ℝ, 0 < α ∧ x + α • u ∈ convexHull ℝ (Set.range (Q.P t)) := by
    by_contra hcon
    push_neg at hcon
    have h2 : ∀ᶠ α in 𝓝 (0 : ℝ), ∀ t, t ∈ Q.up φ c → 0 < α → x + α • u ∉ convexHull ℝ (Set.range (Q.P t)) := by
      refine Filter.eventually_all.2 fun t => ?_
      by_cases hxt : x ∈ convexHull ℝ (Set.range (Q.P t))
      · exact Filter.Eventually.of_forall fun α ht h => hcon t ht hxt α h
      · obtain ⟨ε', h4, h5⟩ := exists_small_comb (p := (· ∉ convexHull ℝ (Set.range (Q.P t))))
          (((Set.finite_range (Q.P t)).isClosed_convexHull ℝ).isOpen_compl.mem_nhds hxt) u 0
        refine Metric.eventually_nhds_iff.2 ⟨ε', h4, fun α hα _ _ => ?_⟩
        have := h5 α 0 (by simpa using hα) (by simpa using h4)
        simpa using this
    obtain ⟨ε', h4, h5⟩ := Metric.eventually_nhds_iff.1 h2
    have hm : 0 < min ε ε' / 2 := by have := lt_min h0 h4; linarith
    have hm' : min ε ε' / 2 < min ε ε' := by linarith [lt_min h0 h4]
    obtain ⟨t, ht, h6⟩ := Set.mem_iUnion₂.1 (hb _ hm.le (hm'.trans_le (min_le_left _ _)))
    exact h5 (by rw [Real.dist_0_eq_abs, abs_of_pos hm]; exact hm'.trans_le (min_le_right _ _)) t ht hm h6
  have hxu : x ≠ x + α • u := fun h => by
    have : α • u = 0 := by simpa using h
    exact hG.ne ((smul_eq_zero.1 this).resolve_left hα.ne')
  obtain ⟨k, k1, k2, k3, k4, k5⟩ := h1.exists_edge ht hxu hxt hαt hx (by simp [hG.u0, hx])
  refine ⟨(Q.P t k, Q.P t (k + 1)), mem_bd.2 ⟨mem_dirs.2 ⟨t, ht, k, rfl⟩, fun hr => ?_⟩, k4, α, hα, k5⟩
  obtain ⟨t', ht', l, hl⟩ := mem_dirs.1 hr
  obtain ⟨l1, l2⟩ := Prod.ext_iff.1 hl
  change Q.P t' l = Q.P t (k + 1) at l1
  change Q.P t' (l + 1) = Q.P t k at l2
  obtain ⟨w, hw, κ, hκ, hwx⟩ := exists_end hα hG.ne k4 k5
  have hwne : w ≠ x := fun h => by
    rw [h, sub_self] at hwx
    exact hG.ne ((smul_eq_zero.1 hwx.symm).resolve_left hκ.ne')
  have hwc : φ w = c := by rcases hw with rfl | rfl; exacts [k1, k2]
  have hzc : c < φ (Q.P t' (l + 1 + 1)) := by
    obtain ⟨n, hn⟩ := Triangles.mem_up.1 ht'
    rcases (by decide : ∀ l n : Fin 3, n = l ∨ n = l + 1 ∨ n = l + 1 + 1) l n with rfl | rfl | rfl
    · rw [l1, k2] at hn; exact absurd hn (lt_irrefl _)
    · rw [l2, k1] at hn; exact absurd hn (lt_irrefl _)
    · exact hn
  have hsegt : segment ℝ (Q.P t k) (Q.P t (k + 1)) ⊆ convexHull ℝ (Set.range (Q.P t)) :=
    (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ ⟨_, rfl⟩) (subset_convexHull ℝ _ ⟨_, rfl⟩)
  have hsegt' : segment ℝ (Q.P t k) (Q.P t (k + 1)) ⊆ convexHull ℝ (Set.range (Q.P t')) :=
    (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ ⟨l + 1, l2⟩) (subset_convexHull ℝ _ ⟨l, l1⟩)
  have hws : w ∈ segment ℝ (Q.P t k) (Q.P t (k + 1)) := by
    rcases hw with rfl | rfl; exacts [left_mem_segment ℝ _ _, right_mem_segment ℝ _ _]
  -- both triangles contain points just above the edge
  have tri : ∀ {t z}, x ∈ convexHull ℝ (Set.range (Q.P t)) → w ∈ convexHull ℝ (Set.range (Q.P t)) →
      z ∈ convexHull ℝ (Set.range (Q.P t)) → c < φ z →
      convexHull ℝ {x, w, z} ⊆ convexHull ℝ (Set.range (Q.P t)) ∧
        ∃ ε > 0, ∀ r : ℝ, 0 < r → r < ε → x + r • d + (1 / 2 : ℝ) • (w - x) ∈ convexHull ℝ {x, w, z} := by
    intro t z hx' hw' hz hzc
    have hT : convexHull ℝ {x, w, z} ⊆ convexHull ℝ (Set.range (Q.P t)) :=
      convexHull_min (by rintro _ (rfl | rfl | rfl) <;> assumption) (convex_convexHull ℝ _)
    refine ⟨hT, ?_⟩
    obtain ⟨-, μ, hμ⟩ := hG.triangle (w := w) (z := z)
      (hT.trans (Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (Q.P j))) (mem_univ t))) (hwc.trans hx.symm) (by rwa [hx]) hwne
    set ζ := φ z - φ x with hζ
    have hζ0 : 0 < ζ := by rw [hζ, hx]; linarith
    have hp : 0 < |μ| + 1 := by positivity
    refine ⟨ζ / (4 * (|μ| + 1)), div_pos hζ0 (by linarith), fun r hr hr' => ?_⟩
    have hq : r / ζ * (4 * (|μ| + 1)) < 1 := by
      rw [lt_div_iff₀ (by linarith)] at hr'
      rw [div_mul_eq_mul_div, div_lt_one hζ0]; exact hr'
    have hq0 : 0 < r / ζ := div_pos hr hζ0
    have e1 : d = ζ⁻¹ • (z - x) - (ζ⁻¹ * μ) • (w - x) := by
      rw [hμ, smul_add, smul_smul, smul_smul, inv_mul_cancel₀ hζ0.ne', one_smul]; abel
    have e2 : x + r • d + (1 / 2 : ℝ) • (w - x) = (1 - (1 / 2 - r / ζ * μ) - r / ζ) • x + (1 / 2 - r / ζ * μ) • w + (r / ζ) • z := by
      rw [e1, div_eq_mul_inv]; module
    rw [e2]
    have h3 := mul_le_mul_of_nonneg_left (le_abs_self μ) hq0.le
    have h4 := mul_le_mul_of_nonneg_left (neg_abs_le μ) hq0.le
    exact mem_hull_three (by nlinarith [abs_nonneg μ]) (by nlinarith [abs_nonneg μ]) hq0.le (by ring)
  obtain ⟨T1, ε₁, e1, g1⟩ := tri hxt (hsegt hws) (subset_convexHull ℝ _ ⟨k + 1 + 1, rfl⟩) k3
  obtain ⟨T2, ε₂, e2, g2⟩ := tri (hsegt' k4) (hsegt' hws) (subset_convexHull ℝ _ ⟨l + 1 + 1, rfl⟩) hzc
  have hm := lt_min e1 e2
  have m1 := T1 (g1 (min ε₁ ε₂ / 2) (by linarith) (by linarith [min_le_left ε₁ ε₂]))
  have m2 := T2 (g2 (min ε₁ ε₂ / 2) (by linarith) (by linarith [min_le_right ε₁ ε₂]))
  have m3 := Q.meet t t' _ m1 m2
  -- so the third vertex is common
  by_cases hz : Q.P t (k + 1 + 1) ∈ Set.range (Q.P t')
  · have : Set.range (Q.P t) ⊆ Set.range (Q.P t') := by
      rintro _ ⟨n, rfl⟩
      rcases (by decide : ∀ l n : Fin 3, n = l ∨ n = l + 1 ∨ n = l + 1 + 1) k n with rfl | rfl | rfl
      exacts [⟨_, l2⟩, ⟨_, l1⟩, hz]
    have := hs t t' (Set.eq_of_subset_of_ncard_le this (by
      rw [← Set.image_univ, ← Set.image_univ, Set.ncard_image_of_injective _ (Q.injective t),
        Set.ncard_image_of_injective _ (Q.injective t')]) (Set.finite_range _))
    subst this
    have h3 := Q.injective t l1
    have h4 := Q.injective t l2
    subst h3
    exact absurd h4 ((by decide : ∀ k : Fin 3, k + 1 + 1 ≠ k) k)
  · have h3 := convexHull_min (t := {y | φ y = c}) (by
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      rcases (by decide : ∀ l n : Fin 3, n = l ∨ n = l + 1 ∨ n = l + 1 + 1) k n with rfl | rfl | rfl
      exacts [k1, k2, absurd hn hz]) (convex_hyperplane φ.isLinear c) m3
    have h4 : φ (x + (min ε₁ ε₂ / 2) • d + (1 / 2 : ℝ) • (w - x)) = c + min ε₁ ε₂ / 2 := by simp [hG.d1, hx, hwc]
    have h5 : φ (x + (min ε₁ ε₂ / 2) • d + (1 / 2 : ℝ) • (w - x)) = c := h3
    linarith

end QOU.MathlibExt.PL
