/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.BoxSide

set_option autoImplicit false

/-!
# The new surface at the sides of the box

* `SideGerm` : between the bottom and the top, a set is near `x` a union of two half planes with a common edge that is not horizontal.
* `DualCoords.sideGerm_off`, `DualCoords.sideGerm_on` : the new surface has this form at the points of the sides.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {φ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e f₁ f₂ : Fin 3 → ℝ} {κ ε : ℝ}

/-- Between the levels `|κ φ (y - v)| = ε`, the set `A` is near `x` a union of two half planes with a common edge of direction `d`. -/
def SideGerm (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (κ ε : ℝ) (v : Fin 3 → ℝ) (A : Set (Fin 3 → ℝ)) (x : Fin 3 → ℝ) : Prop :=
  ∃ d u u' : Fin 3 → ℝ, φ d = 1 ∧ φ u = 0 ∧ φ u' = 0 ∧ u ≠ 0 ∧ u' ≠ 0 ∧ (∀ k : ℝ, 0 < k → u' ≠ k • u) ∧
    ∀ᶠ y in 𝓝 x, |κ * φ (y - v)| < ε → (y ∈ A ↔ ∃ α : ℝ, 0 ≤ α ∧
      (y = x + α • u + (φ y - φ x) • d ∨ y = x + α • u' + (φ y - φ x) • d))

lemma lin_continuousAt (f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (w x : Fin 3 → ℝ) : ContinuousAt (fun y => f (y - w)) x :=
  ContinuousAt.comp (f := fun y => y - w) (f.continuous_of_finiteDimensional.continuousAt) (by fun_prop)

/-- Points near a point of a side with only one active form. -/
lemma gauge_near (hε : 0 < ε) {v x : Fin 3 → ℝ} {i : Fin 3} (hi : sideForm X Y i (x - v) = ε)
    (hj : ∀ j, j ≠ i → sideForm X Y j (x - v) < ε) : ∀ᶠ y in 𝓝 x, |κ * φ (y - v)| < ε →
      (gauge₁ (boxForm φ X Y κ) (y - v) = ε ↔ sideForm X Y i (y - x) = 0) ∧
        (ε < gauge₁ (boxForm φ X Y κ) (y - v) ↔ 0 < sideForm X Y i (y - x)) := by
  have h : ∀ᶠ y in 𝓝 x, ∀ j, j ≠ i → sideForm X Y j (y - v) < ε := by
    rw [Filter.eventually_all]
    intro j
    by_cases h : j = i
    · exact Filter.Eventually.of_forall fun _ h' => absurd h h'
    · filter_upwards [(lin_continuousAt (sideForm X Y j) v x).eventually_lt continuousAt_const (hj j h)] with y hy _ using hy
  filter_upwards [h] with y hy hs
  have e1 : sideForm X Y i (y - v) = ε + sideForm X Y i (y - x) := by
    rw [← hi, ← map_add]; congr 1; abel
  have hle : gauge₁ (boxForm φ X Y κ) (y - v) ≤ ε ↔ sideForm X Y i (y - x) ≤ 0 := by
    rw [gauge_side_le hε.le]
    constructor
    · intro h; have := h.2 i; linarith
    · intro h
      refine ⟨hs.le, fun j => ?_⟩
      by_cases hji : j = i
      · rw [hji]; linarith
      · exact (hy j hji).le
  refine ⟨?_, by rw [← not_le, hle, not_le]⟩
  rw [gauge_side_eq hε, ← gauge_side_le hε.le, hle]
  constructor
  · rintro ⟨h1, h2 | ⟨j, h2⟩⟩
    · exact absurd h2 hs.ne
    · by_cases hji : j = i
      · rw [hji] at h2; linarith
      · exact absurd h2 (hy j hji).ne
  · intro h; exact ⟨h.le, Or.inr ⟨i, by linarith⟩⟩

namespace DualCoords

variable (H : DualCoords φ X Y e f₁ f₂)

include H

/-- **The boundary of the box at its sides.** -/
lemma sideGerm_off (hκ : 0 < κ) (hε : 0 < ε) {v x : Fin 3 → ℝ} {A : Set (Fin 3 → ℝ)} (hx : gauge₁ (boxForm φ X Y κ) (x - v) = ε)
    {i : Fin 3} (hi : sideForm X Y i (x - v) = ε) (hA : ∀ᶠ y in 𝓝 x, y ∈ A ↔ gauge₁ (boxForm φ X Y κ) (y - v) = ε) :
    SideGerm φ κ ε v A x := by
  have hle := ((gauge_side_eq hε _).1 hx).1.2
  have shift : ∀ (d : Fin 3 → ℝ) (y : Fin 3 → ℝ), φ y - φ x = φ (y - x) := fun d y => (map_sub φ y x).symm
  by_cases hj : ∃ j, j ≠ i ∧ sideForm X Y j (x - v) = ε
  · obtain ⟨j, hji, hj⟩ := hj
    -- the edge between two sides
    have hthird : ∀ k, k ≠ i → k ≠ j → sideForm X Y k (x - v) < ε := fun k h1 h2 => by
      refine lt_of_le_of_ne (hle k) fun h => ?_
      have h3 := sideForm_sum (X := X) (Y := Y) (x - v)
      have : ∀ l : Fin 3, l = i ∨ l = j ∨ l = k := by clear * - hji h1 h2; revert i j k; decide
      have all : ∀ l, sideForm X Y l (x - v) = ε := fun l => by rcases this l with rfl | rfl | rfl <;> assumption
      rw [all, all, all] at h3; linarith
    set u := -(sideForm X Y j (sideDir f₁ f₂ i)) • sideDir f₁ f₂ i with hu
    set u' := -(sideForm X Y i (sideDir f₁ f₂ j)) • sideDir f₁ f₂ j with hu'
    clear_value u u'
    have u1 : sideForm X Y i u = 0 := by rw [hu, map_smul, H.ψq, smul_zero]
    have u2 : sideForm X Y j u = -1 := by rw [hu, map_smul, smul_eq_mul, neg_mul, H.ψq_sq (Ne.symm hji)]
    have u1' : sideForm X Y j u' = 0 := by rw [hu', map_smul, H.ψq, smul_zero]
    have u2' : sideForm X Y i u' = -1 := by rw [hu', map_smul, smul_eq_mul, neg_mul, H.ψq_sq hji]
    have φu : φ u = 0 := by rw [hu, map_smul, H.φq, smul_zero]
    have φu' : φ u' = 0 := by rw [hu', map_smul, H.φq, smul_zero]
    -- a vector in a side
    have par : ∀ {i j : Fin 3} {u : Fin 3 → ℝ}, j ≠ i → u = -(sideForm X Y j (sideDir f₁ f₂ i)) • sideDir f₁ f₂ i → ∀ z, sideForm X Y i z = 0 →
        z = (-(sideForm X Y j z)) • u + φ z • e := by
      intro i j u hji hu z hz
      have h1 := H.eq_of_side (i := i) (z := z - φ z • e) (by rw [map_sub, map_smul, H.φe]; simp) (by rw [map_sub, map_smul, H.ψe, hz]; simp)
      set ρ := sideCoord X Y i (z - φ z • e)
      have h2 : sideForm X Y j z = ρ * sideForm X Y j (sideDir f₁ f₂ i) := by
        have := congrArg (sideForm X Y j) h1
        rw [map_sub, map_smul, map_smul, H.ψe, smul_zero, sub_zero, smul_eq_mul] at this; exact this
      have h3 := H.ψq_sq (Ne.symm hji)
      rw [hu, smul_smul, h2, neg_mul_neg, mul_assoc, h3, mul_one, ← h1]; abel
    refine ⟨e, u, u', H.φe, φu, φu', fun h => ?_, fun h => ?_, fun k hk h => ?_, ?_⟩
    · rw [h, map_zero] at u2; linarith
    · rw [h, map_zero] at u2'; linarith
    · rw [h, map_smul, u1, smul_zero] at u2'; linarith
    · have hk : ∀ᶠ y in 𝓝 x, ∀ k, k ≠ i → k ≠ j → sideForm X Y k (y - v) < ε := by
        rw [Filter.eventually_all]
        intro k
        by_cases h1 : k = i
        · exact Filter.Eventually.of_forall fun _ h => absurd h1 h
        by_cases h2 : k = j
        · exact Filter.Eventually.of_forall fun _ _ h => absurd h2 h
        filter_upwards [(lin_continuousAt (sideForm X Y k) v x).eventually_lt continuousAt_const (hthird k h1 h2)] with y hy _ _ using hy
      filter_upwards [hA, hk] with y hyA hyk hs
      have e1 : ∀ k, sideForm X Y k (y - v) = sideForm X Y k (x - v) + sideForm X Y k (y - x) := fun k => by
        rw [← map_add]; congr 1; abel
      rw [hyA, gauge_side_eq hε, shift e]
      constructor
      · rintro ⟨⟨-, h1⟩, h2 | ⟨k, h2⟩⟩
        · exact absurd h2 hs.ne
        have h3 := h1 i
        have h4 := h1 j
        rw [e1, hi] at h3
        rw [e1, hj] at h4
        by_cases hki : k = i
        · subst hki
          rw [e1, hi] at h2
          have := par hji hu (y - x) (by linarith)
          refine ⟨-(sideForm X Y j (y - x)), by linarith, Or.inl ?_⟩
          rw [add_assoc, ← this]; abel
        by_cases hkj : k = j
        · subst hkj
          rw [e1, hj] at h2
          have := par (Ne.symm hji) hu' (y - x) (by linarith)
          refine ⟨-(sideForm X Y i (y - x)), by linarith, Or.inr ?_⟩
          rw [add_assoc, ← this]; abel
        · exact absurd h2 (hyk k hki hkj).ne
      · rintro ⟨α, h0, h | h⟩
        · have hz : y - x = α • u + φ (y - x) • e := by rw [add_assoc] at h; exact sub_eq_of_eq_add' h
          have h1 : sideForm X Y i (y - x) = 0 := by rw [hz, map_add, map_smul, map_smul, u1, H.ψe]; simp
          have h2 : sideForm X Y j (y - x) = -α := by rw [hz, map_add, map_smul, map_smul, u2, H.ψe]; simp
          refine ⟨⟨hs.le, fun k => ?_⟩, Or.inr ⟨i, by rw [e1, hi, h1, add_zero]⟩⟩
          by_cases hki : k = i
          · subst hki; rw [e1, hi, h1, add_zero]
          by_cases hkj : k = j
          · subst hkj; rw [e1, hj, h2]; linarith
          · exact (hyk k hki hkj).le
        · have hz : y - x = α • u' + φ (y - x) • e := by rw [add_assoc] at h; exact sub_eq_of_eq_add' h
          have h1 : sideForm X Y j (y - x) = 0 := by rw [hz, map_add, map_smul, map_smul, u1', H.ψe]; simp
          have h2 : sideForm X Y i (y - x) = -α := by rw [hz, map_add, map_smul, map_smul, u2', H.ψe]; simp
          refine ⟨⟨hs.le, fun k => ?_⟩, Or.inr ⟨j, by rw [e1, hj, h1, add_zero]⟩⟩
          by_cases hkj : k = j
          · subst hkj; rw [e1, hj, h1, add_zero]
          by_cases hki : k = i
          · subst hki; rw [e1, hi, h2]; linarith
          · exact (hyk k hki hkj).le
  · push_neg at hj
    have hj' : ∀ j, j ≠ i → sideForm X Y j (x - v) < ε := fun j h => lt_of_le_of_ne (hle j) (hj j h)
    refine ⟨e, sideDir f₁ f₂ i, -sideDir f₁ f₂ i, H.φe, H.φq i, by rw [map_neg, H.φq, neg_zero], H.q_ne i, neg_ne_zero.2 (H.q_ne i),
      fun k hk h => ?_, ?_⟩
    · have := congrArg (sideCoord X Y i) h
      rw [map_neg, map_smul, H.Rq, smul_eq_mul] at this; linarith
    · filter_upwards [hA, gauge_near (φ := φ) (κ := κ) hε hi hj'] with y hyA hy hs
      rw [hyA, (hy hs).1, shift e]
      constructor
      · intro h
        have h1 := H.eq_of_side (i := i) (z := y - x - φ (y - x) • e) (by rw [map_sub, map_smul, H.φe]; simp)
          (by rw [map_sub, map_smul, H.ψe, h]; simp)
        set ρ := sideCoord X Y i (y - x - φ (y - x) • e)
        have h2 : y = x + ρ • sideDir f₁ f₂ i + φ (y - x) • e := by rw [← h1]; abel
        rcases le_total 0 ρ with h0 | h0
        · exact ⟨ρ, h0, Or.inl h2⟩
        · exact ⟨-ρ, by linarith, Or.inr (by rw [smul_neg, neg_smul, neg_neg]; exact h2)⟩
      · rintro ⟨α, h0, h | h⟩
        · have hz : y - x = α • sideDir f₁ f₂ i + φ (y - x) • e := by rw [add_assoc] at h; exact sub_eq_of_eq_add' h
          rw [hz, map_add, map_smul, map_smul, H.ψq, H.ψe]; simp
        · have hz : y - x = α • -sideDir f₁ f₂ i + φ (y - x) • e := by rw [add_assoc] at h; exact sub_eq_of_eq_add' h
          rw [hz, map_add, map_smul, map_smul, map_neg, H.ψq, H.ψe]; simp

/-- **The new surface at the points of the old one in the sides.** Near each such point the old surface is a plane that is
transversal to the side. The disc `D` lies near `x` on one side of the line in which the plane meets the side. -/
lemma sideGerm_on (hκ : 0 < κ) (hε : 0 < ε) {v x : Fin 3 → ℝ} {A D D' : Set (Fin 3 → ℝ)} (hx : gauge₁ (boxForm φ X Y κ) (x - v) = ε)
    (hD : IsClosed D) (hD' : IsClosed D') (hU : ∀ y, y ∈ D ∪ D' ↔ gauge₁ (boxForm φ X Y κ) (y - v) = ε)
    (hJ : D ∩ D' ⊆ {y ∈ A | gauge₁ (boxForm φ X Y κ) (y - v) = ε}) (h1 : {y ∈ A | gauge₁ (boxForm φ X Y κ) (y - v) = ε} ⊆ D)
    (h2 : ∀ y ∈ A, gauge₁ (boxForm φ X Y κ) (y - v) = ε → y ∈ closure (D \ {y ∈ A | gauge₁ (boxForm φ X Y κ) (y - v) = ε}))
    (h2' : ∀ y ∈ A, gauge₁ (boxForm φ X Y κ) (y - v) = ε → y ∈ closure (D' \ {y ∈ A | gauge₁ (boxForm φ X Y κ) (y - v) = ε}))
    {i : Fin 3} (hi : sideForm X Y i (x - v) = ε) (hj : ∀ j, j ≠ i → sideForm X Y j (x - v) < ε) {d w : Fin 3 → ℝ} (φd : φ d = 1)
    (ψd : sideForm X Y i d = 0) (φw : φ w = 0) (ψw : 0 < sideForm X Y i w)
    (hA : ∀ᶠ y in 𝓝 x, y ∈ A ↔ y = x + φ (y - x) • d + (sideForm X Y i (y - x) / sideForm X Y i w) • w) :
    SideGerm φ κ ε v ({y ∈ A | ε < gauge₁ (boxForm φ X Y κ) (y - v)} ∪ D) x := by
  set g := fun y => gauge₁ (boxForm φ X Y κ) (y - v) with hg
  set J : Set (Fin 3 → ℝ) := {y ∈ A | gauge₁ (boxForm φ X Y κ) (y - v) = ε} with hJd
  set q := sideDir f₁ f₂ i with hq
  -- the coordinate in the side across the line
  let R : (Fin 3 → ℝ) → ℝ := fun y => sideCoord X Y i (y - x) - φ (y - x) * sideCoord X Y i d
  have hR : ∀ z : Fin 3 → ℝ, sideForm X Y i z = 0 → z = φ z • d + (sideCoord X Y i z - φ z * sideCoord X Y i d) • q := fun z hz => by
    have := H.eq_of_side (i := i) (z := z - φ z • d) (by rw [map_sub, map_smul, φd]; simp) (by rw [map_sub, map_smul, ψd, hz]; simp)
    rw [map_sub, map_smul, smul_eq_mul] at this
    rw [← this]; abel
  obtain ⟨ρ, hρ, hball⟩ := Metric.eventually_nhds_iff.1 (hA.and (gauge_near (φ := φ) (κ := κ) hε hi hj))
  set U := Metric.ball x ρ with hUd
  have inU : ∀ y ∈ U, dist y x < ρ := fun y hy => hy
  set V := {y | |κ * φ (y - v)| < ε} with hV
  have hVo : IsOpen V := by
    rw [isOpen_iff_mem_nhds]
    intro y hy
    have : ContinuousAt (fun y => |κ * φ (y - v)|) y := (continuousAt_const.mul (lin_continuousAt φ v y)).abs
    exact this.eventually_lt continuousAt_const hy
  have hVc : Convex ℝ V := by
    have : V = {y | -ε + (κ • φ) v < (κ • φ) y} ∩ {y | (κ • φ) y < ε + (κ • φ) v} := by
      ext y
      simp only [hV, Set.mem_setOf_eq, abs_lt, map_sub, LinearMap.smul_apply, smul_eq_mul, Set.mem_inter_iff, mul_sub]
      constructor <;> rintro ⟨h3, h4⟩ <;> constructor <;> linarith
    rw [this]
    exact (convex_halfSpace_gt (κ • φ).isLinear _).inter (convex_halfSpace_lt (κ • φ).isLinear _)
  -- the points of the line
  have onJ : ∀ y ∈ U, y ∈ V → (y ∈ J ↔ y = x + φ (y - x) • d) := fun y hy hyV => by
    obtain ⟨h3, h4⟩ := hball (inU y hy)
    constructor
    · rintro ⟨h5, h6⟩
      have h7 := h3.1 h5
      rwa [((h4 hyV).1.1 h6), zero_div, zero_smul, add_zero] at h7
    · intro h5
      have h6 : sideForm X Y i (y - x) = 0 := by
        have : y - x = φ (y - x) • d := sub_eq_of_eq_add' h5
        rw [this, map_smul, ψd, smul_zero]
      exact ⟨h3.2 (by rw [h6, zero_div, zero_smul, add_zero]; exact h5), (h4 hyV).1.2 h6⟩
  -- the two sides of the line
  let P : ℝ → Set (Fin 3 → ℝ) := fun σ => (U ∩ V) ∩ {y | sideForm X Y i (y - x) = 0 ∧ 0 < σ * R y}
  have hPc : ∀ σ, IsPreconnected (P σ) := fun σ => by
    refine Convex.isPreconnected (((convex_ball x ρ).inter hVc).inter ?_)
    intro a ha b hb s t s0 t0 hst
    have e1 : ∀ f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, f (s • a + t • b - x) = s * f (a - x) + t * f (b - x) := fun f => by
      have : s • a + t • b - x = s • (a - x) + t • (b - x) := by
        have : x = (s + t) • x := by rw [hst, one_smul]
        conv_lhs => rw [this]
        module
      rw [this, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    refine ⟨by rw [e1, ha.1, hb.1]; ring, ?_⟩
    have e2 : σ * R (s • a + t • b) = s * (σ * R a) + t * (σ * R b) := by simp only [R, e1]; ring
    rw [e2]
    rcases s0.eq_or_lt with rfl | s0
    · rw [zero_add] at hst; subst hst; simpa using hb.2
    · exact add_pos_of_pos_of_nonneg (mul_pos s0 ha.2) (mul_nonneg t0 hb.2.le)
  have hPJ : ∀ σ, ∀ y ∈ P σ, y ∈ D ∪ D' ∧ y ∉ J := fun σ y hy => by
    refine ⟨(hU y).2 (((hball (inU y hy.1.1)).2 hy.1.2).1.2 hy.2.1), fun h => ?_⟩
    have h3 := (onJ y hy.1.1 hy.1.2).1 h
    have h4 : y - x = φ (y - x) • d := sub_eq_of_eq_add' h3
    have h5 : R y = 0 := by
      have := congrArg (sideCoord X Y i) h4
      rw [map_smul, smul_eq_mul] at this
      simp only [R]; rw [← this, sub_self]
    have := hy.2.2
    rw [h5, mul_zero] at this; exact lt_irrefl _ this
  have dich : ∀ σ, P σ ⊆ D ∨ P σ ⊆ D' := fun σ => by
    refine (subset_or_disjoint_of_isClosed (hPc σ) hD fun y hy hyD => ?_).imp id fun h y hy => ?_
    · have hyD' : y ∉ D' := fun h => (hPJ σ y hy).2 (hJ ⟨hyD, h⟩)
      filter_upwards [hD'.isOpen_compl.eventually_mem hyD'] with z hz hzP
      exact (hPJ σ z hzP).1.resolve_right hz
    · exact (hPJ σ y hy).1.resolve_left fun h' => Set.disjoint_left.1 h hy h'
  -- a point of the line between the levels
  obtain ⟨x₀, h3, h4, h5⟩ : ∃ x₀, x₀ ∈ U ∧ x₀ ∈ V ∧ x₀ ∈ J := by
    have hc : ContinuousAt (fun s : ℝ => x - (s * φ (x - v)) • d) 0 := by fun_prop
    have : ∀ᶠ s in 𝓝 (0 : ℝ), x - (s * φ (x - v)) • d ∈ U := hc.eventually_mem (by
      rw [zero_mul, zero_smul, sub_zero]; exact Metric.ball_mem_nhds x hρ)
    obtain ⟨r, r0, hr⟩ := Metric.eventually_nhds_iff.1 this
    set s := min (r / 2) (1 / 2)
    have s0 : 0 < s := lt_min (by linarith) (by norm_num)
    have s1 : s < 1 := (min_le_right _ _).trans_lt (by norm_num)
    have hyU := hr (y := s) (by rw [Real.dist_0_eq_abs, abs_of_pos s0]; exact (min_le_left _ _).trans_lt (by linarith))
    have hyV : x - (s * φ (x - v)) • d ∈ V := by
      change |κ * φ (x - (s * φ (x - v)) • d - v)| < ε
      have : κ * φ (x - (s * φ (x - v)) • d - v) = (1 - s) * (κ * φ (x - v)) := by
        rw [show x - (s * φ (x - v)) • d - v = (x - v) - (s * φ (x - v)) • d by abel, map_sub, map_smul, φd, smul_eq_mul]; ring
      rw [this, abs_mul, abs_of_pos (by linarith : 0 < 1 - s)]
      have := ((gauge_side_eq hε _).1 hx).1.1
      nlinarith [abs_nonneg (κ * φ (x - v))]
    refine ⟨_, hyU, hyV, (onJ _ hyU hyV).2 ?_⟩
    have : φ (x - (s * φ (x - v)) • d - x) = -(s * φ (x - v)) := by
      rw [show x - (s * φ (x - v)) • d - x = -((s * φ (x - v)) • d) by abel, map_neg, map_smul, φd, smul_eq_mul, mul_one]
    rw [this]; module
  have hUV : ∀ᶠ y in 𝓝 x₀, y ∈ U ∩ V := (Metric.isOpen_ball.inter hVo).eventually_mem ⟨h3, h4⟩
  have cov : ∀ y ∈ U ∩ V, g y = ε → y ∉ J → y ∈ P 1 ∨ y ∈ P (-1) := fun y hy hyε hyJ => by
    have h6 := ((hball (inU y hy.1)).2 hy.2).1.1 hyε
    have h7 := hR (y - x) h6
    have h8 : R y ≠ 0 := fun h => hyJ ((onJ y hy.1 hy.2).2 (by
      change y - x = φ (y - x) • d + R y • q at h7
      rw [h, zero_smul, add_zero] at h7
      rw [← h7]; abel))
    rcases lt_or_gt_of_ne h8 with h | h
    · exact Or.inr ⟨hy, h6, by linarith⟩
    · exact Or.inl ⟨hy, h6, by linarith⟩
  have notboth : ∀ {E E' : Set (Fin 3 → ℝ)}, E ∩ E' ⊆ J → (∀ y, y ∈ E → g y = ε) → x₀ ∈ closure (E \ J) → ¬ (P 1 ⊆ E' ∧ P (-1) ⊆ E') := by
    rintro E E' hE hEg hcl ⟨h6, h7⟩
    obtain ⟨y, hy, hyE, hyJ⟩ := mem_closure_iff_nhds.1 hcl _ hUV
    exact hyJ (hE ⟨hyE, (cov y hy (hEg y hyE) hyJ).elim (fun h => h6 h) fun h => h7 h⟩)
  have hDg : ∀ y, y ∈ D → g y = ε := fun y hy => (hU y).1 (Or.inl hy)
  have hDg' : ∀ y, y ∈ D' → g y = ε := fun y hy => (hU y).1 (Or.inr hy)
  obtain ⟨σ, hσ, hσ1, hσ2⟩ : ∃ σ : ℝ, (σ = 1 ∨ σ = -1) ∧ P σ ⊆ D ∧ P (-σ) ⊆ D' := by
    rcases dich 1 with h6 | h6 <;> rcases dich (-1) with h7 | h7
    · exact absurd ⟨h6, h7⟩ (notboth (by rw [Set.inter_comm]; exact hJ) hDg' (h2' x₀ h5.1 h5.2))
    · exact ⟨1, Or.inl rfl, h6, h7⟩
    · exact ⟨-1, Or.inr rfl, h7, by rw [neg_neg]; exact h6⟩
    · exact absurd ⟨h6, h7⟩ (notboth hJ hDg (h2 x₀ h5.1 h5.2))
  have hσσ : σ * σ = 1 := by rcases hσ with rfl | rfl <;> norm_num
  have ψq : sideForm X Y i q = 0 := H.ψq i
  have φq : φ q = 0 := H.φq i
  have Rq : sideCoord X Y i q = 1 := H.Rq i
  refine ⟨d, w, σ • q, φd, φw, by rw [map_smul, φq, smul_zero], fun h => ?_, fun h => ?_, fun k hk h => ?_, ?_⟩
  · rw [h, map_zero] at ψw; exact lt_irrefl _ ψw
  · have := congrArg (sideCoord X Y i) h
    rw [map_smul, Rq, map_zero, smul_eq_mul, mul_one] at this
    rw [this, zero_mul] at hσσ; exact zero_ne_one hσσ
  · have := congrArg (sideForm X Y i) h
    rw [map_smul, ψq, smul_zero, map_smul, smul_eq_mul] at this
    exact (mul_pos hk ψw).ne this
  · filter_upwards [Metric.ball_mem_nhds x hρ] with y hy hs
    obtain ⟨h6, h7⟩ := hball (inU y hy)
    obtain ⟨h7, h8⟩ := h7 hs
    rw [← map_sub]
    constructor
    · rintro (⟨h9, h10⟩ | h9)
      · refine ⟨_, div_nonneg (h8.1 h10).le ψw.le, Or.inl ?_⟩
        have := h6.1 h9
        conv_lhs => rw [this]
        abel
      · have h10 := h7.1 (hDg y h9)
        have h11 := hR (y - x) h10
        change y - x = φ (y - x) • d + R y • q at h11
        refine ⟨σ * R y, ?_, Or.inr ?_⟩
        · by_contra hn
          push_neg at hn
          exact (hPJ (-σ) y ⟨⟨hy, hs⟩, h10, by linarith⟩).2 (hJ ⟨h9, hσ2 ⟨⟨hy, hs⟩, h10, by linarith⟩⟩)
        · rw [smul_smul, mul_right_comm, hσσ, one_mul, add_assoc, add_comm (_ • q), ← h11]; abel
    · rintro ⟨α, h0, h | h⟩
      · have hz : y - x = α • w + φ (y - x) • d := by rw [add_assoc] at h; exact sub_eq_of_eq_add' h
        have h9 : sideForm X Y i (y - x) = α * sideForm X Y i w := by
          rw [hz, map_add, map_smul, map_smul, ψd]; simp
        have h10 : y ∈ A := h6.2 (by
          rw [h9, mul_div_cancel_right₀ _ ψw.ne']
          conv_lhs => rw [h]
          abel)
        rcases h0.eq_or_lt with rfl | h0
        · exact Or.inr (h1 ⟨h10, h7.2 (by rw [h9, zero_mul])⟩)
        · exact Or.inl ⟨h10, h8.2 (by rw [h9]; positivity)⟩
      · have hz : y - x = α • σ • q + φ (y - x) • d := by rw [add_assoc] at h; exact sub_eq_of_eq_add' h
        have h9 : sideForm X Y i (y - x) = 0 := by
          rw [hz, map_add, map_smul, map_smul, map_smul, ψd, ψq]; simp
        rcases h0.eq_or_lt with rfl | h0
        · refine Or.inr (h1 ((onJ y hy hs).2 ?_))
          rw [zero_smul, add_zero] at h; exact h
        · refine Or.inr (hσ1 ⟨⟨hy, hs⟩, h9, ?_⟩)
          have h10 : R y = α * σ := by
            have := congrArg (sideCoord X Y i) hz
            rw [map_add, map_smul, map_smul, map_smul, Rq, smul_eq_mul, smul_eq_mul, smul_eq_mul, mul_one] at this
            simp only [R]; rw [this]; ring
          rw [h10, mul_left_comm, hσσ, mul_one]; exact h0

end DualCoords

end QOU.MathlibExt.PL
