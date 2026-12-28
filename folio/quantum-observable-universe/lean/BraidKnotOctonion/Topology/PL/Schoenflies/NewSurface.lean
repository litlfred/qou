/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.BoxGerm
import BraidKnotOctonion.Topology.PL.Schoenflies.Layers

set_option autoImplicit false

/-!
# Germs and levels of the new surface

`NewSurface φ ψ κ ε v g A A'` : the set `A'` is `A` outside of the box `g ≤ ε`, it does not meet the inside of the box, and on the
sides of the box it is a union of two half planes with a common edge. All statements are symmetric in `φ` and `-φ`.

* `NewSurface.germs` : `A'` has germs where `A` has them, and at all points of the box.
* `NewSurface.level_outside`, `level_between`, `level_top` : the conditions at the levels.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {ψ : Fin 3 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {κ ε : ℝ} {v : Fin 3 → ℝ} {g : (Fin 3 → ℝ) → ℝ}
  {A A' : Set (Fin 3 → ℝ)}

/-- The surface `A'` is obtained from `A` by a change in the box `g ≤ ε`. -/
structure NewSurface (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (ψ : Fin 3 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (κ ε : ℝ) (v : Fin 3 → ℝ)
    (g : (Fin 3 → ℝ) → ℝ) (A A' : Set (Fin 3 → ℝ)) : Prop where
  hκ : 0 < κ
  hε : 0 < ε
  out : ∀ y, ε < g y → (y ∈ A' ↔ y ∈ A)
  ge : ∀ y ∈ A', ε ≤ g y
  le_iff : ∀ y, g y ≤ ε ↔ |κ * φ (y - v)| ≤ ε ∧ ∀ i, ψ i (y - v) ≤ ε
  active : ∀ y, g y = ε → |κ * φ (y - v)| = ε ∨ ∃ i, ψ i (y - v) = ε
  cont : ∀ x, ContinuousAt g x
  closed : IsClosed A
  closed' : IsClosed A'
  side : ∀ x ∈ A', g x = ε → (∃ i, ψ i (x - v) = ε) → SideGerm φ κ ε v A' x

lemma SideGerm.neg {x : Fin 3 → ℝ} (h : SideGerm φ κ ε v A x) : SideGerm (-φ) κ ε v A x := by
  obtain ⟨d, u, u', h1, h2, h3, h4, h5, h6, h7⟩ := h
  refine ⟨-d, u, u', by simp [h1], by simp [h2], by simp [h3], h4, h5, h6, ?_⟩
  filter_upwards [h7] with y hy hs
  have e : ((-φ) y - (-φ) x) • -d = (φ y - φ x) • d := by simp only [LinearMap.neg_apply]; module
  rw [e]
  exact hy (by rwa [LinearMap.neg_apply, mul_neg, abs_neg] at hs)

lemma NewSurface.neg (H : NewSurface φ ψ κ ε v g A A') : NewSurface (-φ) ψ κ ε v g A A' where
  hκ := H.hκ
  hε := H.hε
  out := H.out
  ge := H.ge
  le_iff y := by rw [LinearMap.neg_apply, mul_neg, abs_neg]; exact H.le_iff y
  active y hy := by rw [LinearMap.neg_apply, mul_neg, abs_neg]; exact H.active y hy
  cont := H.cont
  closed := H.closed
  closed' := H.closed'
  side x hx h1 h2 := (H.side x hx h1 h2).neg

lemma level_continuousAt (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (κ : ℝ) (v x : Fin 3 → ℝ) : ContinuousAt (fun y => κ * φ (y - v)) x :=
  continuousAt_const.mul (lin_continuousAt φ v x)

/-- Points just above `x` are between the levels, if `x` is not at the top. -/
lemma eventually_between (hκ : 0 < κ) {x : Fin 3 → ℝ} (h1 : -ε ≤ κ * φ (x - v)) (h2 : κ * φ (x - v) < ε) :
    ∀ᶠ y in 𝓝 x, φ x < φ y → |κ * φ (y - v)| < ε := by
  filter_upwards [(level_continuousAt φ κ v x).eventually_lt continuousAt_const h2] with y hy hl
  rw [abs_lt]
  refine ⟨h1.trans_lt (mul_lt_mul_of_pos_left ?_ hκ), hy⟩
  rw [map_sub, map_sub]; linarith

lemma SideGerm.germ (hκ : 0 < κ) {x : Fin 3 → ℝ} (h : SideGerm φ κ ε v A x) (h1 : -ε ≤ κ * φ (x - v)) (h2 : κ * φ (x - v) < ε) :
    ∃ d u u', Germ φ A x d u u' := by
  obtain ⟨d, u, u', a1, a2, a3, a4, a5, a6, a7⟩ := h
  refine ⟨d, u, u', a1, a2, a3, a4, a5, a6, ?_⟩
  filter_upwards [a7, eventually_between hκ h1 h2] with y hy hy' hl using hy (hy' hl)

lemma SideGerm.mem_upper (hκ : 0 < κ) {x : Fin 3 → ℝ} (h : SideGerm φ κ ε v A x) (h1 : -ε ≤ κ * φ (x - v)) (h2 : κ * φ (x - v) < ε) :
    x ∈ upper φ A (φ x) := by
  obtain ⟨d, u, u', a1, a2, a3, a4, a5, a6, a7⟩ := h
  refine ⟨rfl, mem_closure_iff_nhds.2 fun O hO => ?_⟩
  have hc : ContinuousAt (fun s : ℝ => x + s • d) 0 := by fun_prop
  have hn : 𝓝 (x + (0 : ℝ) • d) = 𝓝 x := by rw [zero_smul, add_zero]
  have := hc.eventually (p := fun y => y ∈ O ∧ (φ x < φ y → |κ * φ (y - v)| < ε) ∧ (|κ * φ (y - v)| < ε → (y ∈ A ↔ ∃ α : ℝ, 0 ≤ α ∧
      (y = x + α • u + (φ y - φ x) • d ∨ y = x + α • u' + (φ y - φ x) • d)))) (by
    rw [hn]; exact (Filter.Eventually.and hO ((eventually_between hκ h1 h2).and a7)))
  obtain ⟨r, r0, hr⟩ := Metric.eventually_nhds_iff.1 this
  obtain ⟨b1, b2, b3⟩ := hr (y := r / 2) (by rw [Real.dist_0_eq_abs, abs_of_pos (by linarith)]; linarith)
  have hl : φ (x + (r / 2) • d) = φ x + r / 2 := by rw [map_add, map_smul, a1, smul_eq_mul, mul_one]
  have hlt : φ x < φ (x + (r / 2) • d) := by rw [hl]; linarith
  refine ⟨_, b1, (b3 (b2 hlt)).2 ⟨0, le_rfl, Or.inl ?_⟩, hlt⟩
  rw [hl, add_sub_cancel_left, zero_smul, add_zero]

lemma upper_congr {x : Fin 3 → ℝ} (h : ∀ᶠ y in 𝓝 x, y ∈ A' ↔ y ∈ A) (c : ℝ) : x ∈ upper φ A' c ↔ x ∈ upper φ A c := by
  refine and_congr_right fun _ => ?_
  rw [mem_closure_iff_frequently, mem_closure_iff_frequently]
  refine Filter.frequently_congr ?_
  filter_upwards [h] with y hy
  simp only [hy]

lemma lower_congr {x : Fin 3 → ℝ} (h : ∀ᶠ y in 𝓝 x, y ∈ A' ↔ y ∈ A) (c : ℝ) : x ∈ lower φ A' c ↔ x ∈ lower φ A c := by
  have := upper_congr (φ := -φ) h (-c)
  rwa [upper_neg, upper_neg, neg_neg] at this

lemma upper_subset (hA : IsClosed A) (c : ℝ) : upper φ A c ⊆ A := fun _ hx => closure_minimal (fun _ hy => hy.1) hA hx.2

lemma lower_subset (hA : IsClosed A) (c : ℝ) : lower φ A c ⊆ A := fun _ hx => closure_minimal (fun _ hy => hy.1) hA hx.2

lemma LevelCond.flip {c : ℝ} (h : LevelCond (-φ) A (-c)) : LevelCond φ A c := by
  obtain ⟨G, h1, h2, h3, h4⟩ := h
  rw [upper_neg, lower_neg, neg_neg] at h3 h4
  exact ⟨G, h1, fun x hx => neg_injective (h2 x hx), h3.symm, fun x hx => (h4 x hx).symm⟩

namespace NewSurface

variable (H : NewSurface φ ψ κ ε v g A A')

include H

lemma near_out {x : Fin 3 → ℝ} (hx : ε < g x) : ∀ᶠ y in 𝓝 x, y ∈ A' ↔ y ∈ A := by
  filter_upwards [(continuousAt_const).eventually_lt (H.cont x) hx] with y hy using H.out y hy

lemma abs_le {x : Fin 3 → ℝ} (hx : g x ≤ ε) : -ε ≤ κ * φ (x - v) ∧ κ * φ (x - v) ≤ ε := _root_.abs_le.1 ((H.le_iff x).1 hx).1

/-- Off the sides the new surface does not go into the box. -/
lemma near_face {x : Fin 3 → ℝ} (hi : ∀ i, ψ i (x - v) < ε) : ∀ᶠ y in 𝓝 x, |κ * φ (y - v)| < ε → y ∉ A' := by
  have : ∀ᶠ y in 𝓝 x, ∀ i, ψ i (y - v) < ε := Filter.eventually_all.2 fun i =>
    (lin_continuousAt (ψ i) v x).eventually_lt continuousAt_const (hi i)
  filter_upwards [this] with y hy hs hyA
  have h1 : g y ≤ ε := (H.le_iff y).2 ⟨hs.le, fun i => (hy i).le⟩
  rcases H.active y (le_antisymm h1 (H.ge y hyA)) with h | ⟨i, h⟩
  · exact hs.ne h
  · exact (hy i).ne h

/-- **The germs of the new surface.** -/
lemma germs {B : Set (Fin 3 → ℝ)} (hA : ∀ x ∈ A, ε ≤ g x → x ∉ B → (∀ᶠ y in 𝓝 x, y ∈ A → φ y ≤ φ x) ∨ ∃ d u u', Germ φ A x d u u') :
    ∀ x ∈ A', x ∉ B → (∀ᶠ y in 𝓝 x, y ∈ A' → φ y ≤ φ x) ∨ ∃ d u u', Germ φ A' x d u u' := by
  intro x hx hxB
  -- it is enough to know the surface above the point
  have transport : (∀ᶠ y in 𝓝 x, φ x < φ y → (y ∈ A' ↔ y ∈ A)) → (∀ᶠ y in 𝓝 x, y ∈ A' → φ y ≤ φ x) ∨ ∃ d u u', Germ φ A' x d u u' := by
    intro h
    by_cases hxA : x ∈ A
    · rcases hA x hxA (H.ge x hx) hxB with h1 | ⟨d, u, u', h1⟩
      · left
        filter_upwards [h, h1] with y hy hy1 hyA
        by_contra hn
        exact hn (hy1 ((hy (not_le.1 hn)).1 hyA))
      · right
        refine ⟨d, u, u', h1.d1, h1.u0, h1.u0', h1.ne, h1.ne', h1.npos, ?_⟩
        filter_upwards [h, h1.near] with y hy hy1 hl
        rw [hy hl]; exact hy1 hl
    · left
      filter_upwards [h, H.closed.isOpen_compl.eventually_mem hxA] with y hy hy1 hyA
      by_contra hn
      exact hy1 ((hy (not_le.1 hn)).1 hyA)
  rcases (H.ge x hx).lt_or_eq with h | h
  · refine transport ?_
    filter_upwards [H.near_out h] with y hy _ using hy
  · obtain ⟨h1, h2⟩ := H.abs_le h.symm.le
    rcases h2.lt_or_eq with h2 | h2
    · by_cases hi : ∃ i, ψ i (x - v) = ε
      · exact Or.inr ((H.side x hx h.symm hi).germ H.hκ h1 h2)
      · left
        have hle := ((H.le_iff x).1 h.symm.le).2
        filter_upwards [H.near_face fun i => lt_of_le_of_ne (hle i) fun h => hi ⟨i, h⟩, eventually_between H.hκ h1 h2] with y hy hy1 hyA
        by_contra hn
        exact hy (hy1 (not_le.1 hn)) hyA
    · refine transport (Filter.Eventually.of_forall fun y hl => H.out y ?_)
      by_contra hn
      have h3 := (H.abs_le (not_lt.1 hn)).2
      rw [← h2] at h3
      have := le_of_mul_le_mul_left h3 H.hκ
      rw [map_sub, map_sub] at this; linarith

/-- The levels that do not meet the box. -/
lemma level_outside {c : ℝ} (hc : ε < |κ * (c - φ v)|) (x : Fin 3 → ℝ) :
    (x ∈ upper φ A' c ↔ x ∈ upper φ A c) ∧ (x ∈ lower φ A' c ↔ x ∈ lower φ A c) := by
  by_cases hx : φ x = c
  · have hg : ε < g x := by
      by_contra hn
      have := ((H.le_iff x).1 (not_lt.1 hn)).1
      rw [map_sub, hx] at this; linarith
    exact ⟨upper_congr (H.near_out hg) c, lower_congr (H.near_out hg) c⟩
  · exact ⟨⟨fun h => absurd h.1 hx, fun h => absurd h.1 hx⟩, fun h => absurd h.1 hx, fun h => absurd h.1 hx⟩

/-- The levels between the bottom and the top of the box. -/
lemma level_between {c : ℝ} (hc : |κ * (c - φ v)| < ε) (hA : ∀ x, ε < g x → (x ∈ upper φ A c ↔ x ∈ lower φ A c)) (x : Fin 3 → ℝ) :
    x ∈ upper φ A' c ↔ x ∈ lower φ A' c := by
  by_cases hxA : x ∈ A'
  swap
  · exact ⟨fun h => absurd (upper_subset H.closed' c h) hxA, fun h => absurd (lower_subset H.closed' c h) hxA⟩
  by_cases hx : φ x = c
  swap
  · exact ⟨fun h => absurd h.1 hx, fun h => absurd h.1 hx⟩
  rcases (H.ge x hxA).lt_or_eq with h | h
  · rw [upper_congr (H.near_out h), lower_congr (H.near_out h)]; exact hA x h
  · have hs : |κ * φ (x - v)| < ε := by rw [map_sub, hx]; exact hc
    obtain ⟨h1, h2⟩ := abs_lt.1 hs
    have hi := (H.active x h.symm).resolve_left hs.ne
    have hS := H.side x hxA h.symm hi
    have u1 := hS.mem_upper H.hκ h1.le h2
    have u2 := hS.neg.mem_upper H.hκ (by rw [LinearMap.neg_apply]; linarith) (by rw [LinearMap.neg_apply]; linarith)
    rw [upper_neg, LinearMap.neg_apply, neg_neg] at u2
    rw [← hx]
    exact ⟨fun _ => u2, fun _ => u1⟩

/-- **The level of the top of the box.** -/
lemma level_top {e : Fin 3 → ℝ} (he : φ e = 1) (hψ : ∀ i, ψ i e = 0)
    (hA : ∀ x, x ∈ upper φ A (φ v + ε / κ) ↔ x ∈ lower φ A (φ v + ε / κ)) : LevelCond φ A' (φ v + ε / κ) := by
  have hκε : κ * (ε / κ) = ε := mul_div_cancel₀ _ H.hκ.ne'
  have hconv : Convex ℝ {x : Fin 3 → ℝ | φ x = φ v + ε / κ ∧ ∀ i, ψ i (x - v) < ε} := by
    have : {x : Fin 3 → ℝ | φ x = φ v + ε / κ ∧ ∀ i, ψ i (x - v) < ε} = {x | φ x = φ v + ε / κ} ∩ ⋂ i, {x | ψ i x < ε + ψ i v} := by
      ext x
      simp only [Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_iInter, map_sub, sub_lt_iff_lt_add]
    rw [this]
    exact (convex_hyperplane φ.isLinear _).inter (convex_iInter fun i => convex_halfSpace_lt (ψ i).isLinear _)
  refine ⟨_, hconv.isPreconnected, fun x hx => hx.1, Or.inl ?_, fun x hx => ?_⟩
  · rw [Set.disjoint_left]
    rintro x ⟨h1, h2⟩ ⟨-, h3⟩
    have h4 : κ * φ (x - v) = ε := by rw [map_sub, h1, add_sub_cancel_left, hκε]
    have h5 : ∀ᶠ y in 𝓝 x, -ε < κ * φ (y - v) := continuousAt_const.eventually_lt (level_continuousAt φ κ v x) (by
      rw [h4]; linarith [H.hε])
    obtain ⟨y, ⟨h6, h7⟩, h8, h9⟩ := mem_closure_iff_nhds.1 h3 _ (h5.and (H.near_face h2))
    refine h7 (_root_.abs_lt.2 ⟨h6, ?_⟩) h8
    rw [← h4]
    refine mul_lt_mul_of_pos_left ?_ H.hκ
    rw [map_sub, map_sub, h1]; linarith
  · by_cases hxl : φ x = φ v + ε / κ
    swap
    · exact ⟨fun h => absurd h.1 hxl, fun h => absurd h.1 hxl⟩
    have hg : ε < g x := by
      by_contra hn
      have hle := ((H.le_iff x).1 (not_lt.1 hn)).2
      refine hx (mem_closure_iff_nhds.2 fun O hO => ?_)
      have hc : ContinuousAt (fun s : ℝ => x + s • (v + (ε / κ) • e - x)) 0 := by fun_prop
      have := hc.eventually (p := fun y => y ∈ O) (by
        change ∀ᶠ y in 𝓝 (x + (0 : ℝ) • (v + (ε / κ) • e - x)), y ∈ O
        rw [zero_smul, add_zero]; exact hO)
      obtain ⟨r, r0, hr⟩ := Metric.eventually_nhds_iff.1 this
      set s := min (r / 2) (1 / 2)
      have s0 : 0 < s := lt_min (by linarith) (by norm_num)
      have s1 : s < 1 := (min_le_right _ _).trans_lt (by norm_num)
      refine ⟨_, hr (y := s) (by rw [Real.dist_0_eq_abs, abs_of_pos s0]; exact (min_le_left _ _).trans_lt (by linarith)), ?_, fun i => ?_⟩
      · rw [map_add, map_smul, map_sub, map_add, map_smul, he, hxl]; simp
      · have : ψ i (x + s • (v + (ε / κ) • e - x) - v) = (1 - s) * ψ i (x - v) := by
          rw [show x + s • (v + (ε / κ) • e - x) - v = (1 - s) • (x - v) + (s * (ε / κ)) • e by module, map_add, map_smul, map_smul, hψ]; simp
        rw [this]
        have := hle i
        nlinarith [H.hε]
    rw [upper_congr (H.near_out hg), lower_congr (H.near_out hg)]; exact hA x

end NewSurface

end QOU.MathlibExt.PL
