/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.ClosedBraidGroup.ContinuousLevel
import QOU.Transcendental.BraidKnotOctonion.ClosedBraidGroup.ContinuousStrandLevel
import BraidKnotOctonion.Topology.ClosedBraidGroup.VerticalCover

set_option autoImplicit false

/-!
# Admissible colourings of the regions of a braid diagram

The regions of the diagram between the crossings `s - 1` and `s` are numbered by the number `G` of strands between them
and the axis.  A colouring `S s j` of the regions by elements of a group is **admissible** (`Shape.Adm`) if
the colours at the end are those at the beginning, a crossing changes only the region
between its two strands, and there it changes the colour by the rule of the crossing.

`Shape.val S` is the colouring as a function on the plane.  It is locally constant off the projection of the braid
(`Shape.Adm.val_const`).
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

namespace Shape

variable {B : Shape}

/-! ### The number of a region -/

variable (B) in
/-- The number of strands between a point and the axis. -/
noncomputable def G (q : ℝ × ℝ) : ℕ := ((Finset.range B.n).filter fun j => B.R (j + 1) q < B.ρ q).card

/-- The strand at the place `j` runs between the point and the axis if and only if `j < G`. -/
theorem lt_G {q : ℝ × ℝ} (hmono : ∀ j, B.R (j + 1) q ≤ B.R (j + 2) q) {j : ℕ} (hj : j < B.n) :
    j < B.G q ↔ B.R (j + 1) q < B.ρ q := by
  have hm : Monotone fun j => B.R (j + 1) q := monotone_nat_of_le_succ hmono
  unfold G
  constructor
  · intro h
    by_contra hc
    have hs : ((Finset.range B.n).filter fun j => B.R (j + 1) q < B.ρ q) ⊆ Finset.range j := by
      intro i hi
      rw [Finset.mem_filter] at hi
      rw [Finset.mem_range]
      by_contra hij
      exact hc ((hm (not_lt.1 hij)).trans_lt hi.2)
    have := Finset.card_le_card hs
    rw [Finset.card_range] at this
    exact absurd h (not_lt.2 this)
  · intro h
    have hs : Finset.range (j + 1) ⊆ (Finset.range B.n).filter fun j => B.R (j + 1) q < B.ρ q := by
      intro i hi
      rw [Finset.mem_range] at hi
      exact Finset.mem_filter.2 ⟨Finset.mem_range.2 (by omega), (hm (by omega : i ≤ j)).trans_lt h⟩
    have := Finset.card_le_card hs
    rw [Finset.card_range] at this
    exact this

/-- There are at most `n` strands between a point and the axis. -/
theorem G_le (q : ℝ × ℝ) : B.G q ≤ B.n := by
  unfold G
  refine (Finset.card_filter_le _ _).trans (by rw [Finset.card_range])

/-- The levels of the strands are in the order of their places. -/
theorem R_mono (q : ℝ × ℝ) (j : ℕ) : B.R (j + 1) q ≤ B.R (j + 2) q := by
  rcases mem_strip_cases (B := B) q with h | ⟨s, hs, ξ, hξ, y, hy, rfl⟩
  · rw [R_outer h, R_outer h]; push_cast; linarith
  · rw [R_strip hs hξ hy, R_strip hs hξ hy]
    have h0 : 0 ≤ min (min ξ (1 - ξ)) (-y) := le_min (le_min hξ.1 (by linarith [hξ.2])) (by linarith)
    have h1 : min (min ξ (1 - ξ)) (-y) ≤ 1 / 2 := by
      refine (min_le_left _ _).trans ?_
      rcases le_total ξ (1 / 2) with h | h
      · exact (min_le_left _ _).trans h
      · exact (min_le_right _ _).trans (by linarith)
    push_cast
    split_ifs <;> first | (exfalso; omega) | linarith

/-- The number of a region is locally constant. -/
theorem G_const {q : ℝ × ℝ} (hq : q ∈ B.W) : ∀ᶠ q' in 𝓝 q, B.G q' = B.G q := by
  have : ∀ j ∈ Finset.range B.n, ∀ᶠ q' in 𝓝 q, (B.R (j + 1) q' < B.ρ q' ↔ B.R (j + 1) q < B.ρ q) := by
    intro j hj
    rw [Finset.mem_range] at hj
    rcases lt_or_gt_of_ne (hq (j + 1) ⟨by omega, by omega⟩) with h | h
    · filter_upwards [(continuous_R (j + 1)).continuousAt.eventually_lt continuous_ρ.continuousAt h] with q' h'
      exact iff_of_true h' h
    · filter_upwards [continuous_ρ.continuousAt.eventually_lt (continuous_R (j + 1)).continuousAt h] with q' h'
      exact iff_of_false h'.le.not_gt h.le.not_gt
  filter_upwards [(Finset.eventually_all _).2 this] with q' h'
  unfold G
  exact congrArg Finset.card (Finset.filter_congr h')

variable (B) in
/-- The number of crossings passed. -/
noncomputable def sl (q : ℝ × ℝ) : ℕ := if q.2 < 0 then ((Finset.range B.m).filter fun s : ℕ => (s : ℝ) + 1 / 2 < q.1).card else 0

/-- The first half of a crossing belongs to the regions in front of it, the second half to those behind it. -/
theorem sl_strip {s : ℕ} (hs : s < B.m) {ξ : ℝ} (hξ : ξ ∈ Icc (0 : ℝ) 1) {y : ℝ} (hy : y < 0) :
    B.sl ((s : ℝ) + ξ, y) = if 1 / 2 < ξ then s + 1 else s := by
  unfold sl
  rw [if_pos hy]
  have key : ((Finset.range B.m).filter fun s' : ℕ => (s' : ℝ) + 1 / 2 < (s : ℝ) + ξ) =
      Finset.range (if 1 / 2 < ξ then s + 1 else s) := by
    ext i
    rw [Finset.mem_filter, Finset.mem_range, Finset.mem_range]
    rcases lt_trichotomy i s with h | h | h
    · have : (i : ℝ) + 1 ≤ s := by exact_mod_cast h
      refine iff_of_true ⟨by omega, by linarith [hξ.1]⟩ (by split_ifs <;> omega)
    · subst h
      split_ifs with h'
      · exact iff_of_true ⟨hs, by linarith⟩ (by omega)
      · exact iff_of_false (fun h => h' (by linarith [h.2])) (by omega)
    · have : (s : ℝ) + 1 ≤ i := by exact_mod_cast h
      exact iff_of_false (fun h => by linarith [h.2, hξ.2]) (by split_ifs <;> omega)
  convert (congrArg Finset.card key).trans (Finset.card_range _)

/-- Outside of the strip the regions are those in front of the first crossing. -/
theorem sl_left {q : ℝ × ℝ} (h : q.1 ≤ 0 ∨ 0 ≤ q.2) : B.sl q = 0 := by
  unfold sl
  split_ifs with hy
  · rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro s _ hs
    have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
    rcases h with h | h <;> linarith
  · rfl

/-- On the last side of the strip the regions are those behind the last crossing. -/
theorem sl_right {q : ℝ × ℝ} (h : (B.m : ℝ) ≤ q.1) (hy : q.2 < 0) : B.sl q = B.m := by
  unfold sl
  rw [if_pos hy, Finset.filter_true_of_mem, Finset.card_range]
  intro s hs
  have : (s : ℝ) + 1 ≤ B.m := by exact_mod_cast Finset.mem_range.1 hs
  linarith

/-- The number of crossings passed changes only over the middles of crossings. -/
theorem sl_const {q : ℝ × ℝ} (hy : q.2 ≠ 0) (h : ∀ s < B.m, (s : ℝ) + 1 / 2 ≠ q.1) : ∀ᶠ q' in 𝓝 q, B.sl q' = B.sl q := by
  rcases lt_or_gt_of_ne hy with hy | hy
  · have : ∀ s ∈ Finset.range B.m, ∀ᶠ q' : ℝ × ℝ in 𝓝 q, ((s : ℝ) + 1 / 2 < q'.1 ↔ (s : ℝ) + 1 / 2 < q.1) := by
      intro s hs
      rcases lt_or_gt_of_ne (h s (Finset.mem_range.1 hs)) with h | h
      · filter_upwards [continuousAt_const.eventually_lt continuous_fst.continuousAt h] with q' h'
        exact iff_of_true h' h
      · filter_upwards [continuous_fst.continuousAt.eventually_lt continuousAt_const h] with q' h'
        exact iff_of_false h'.le.not_gt h.le.not_gt
    filter_upwards [(Finset.eventually_all _).2 this, continuous_snd.continuousAt.eventually_lt continuousAt_const hy] with q' h' hy'
    unfold sl
    rw [if_pos hy, if_pos hy']
    exact congrArg Finset.card (Finset.filter_congr h')
  · filter_upwards [continuousAt_const.eventually_lt continuous_snd.continuousAt hy] with q' hy'
    rw [sl_left (Or.inr hy.le), sl_left (Or.inr (le_of_lt hy'))]

variable (B) in
/-- A value for each region: `S s j` for the region between the strands `j` and `j + 1` before the crossing `s`. -/
structure Adm {K : Type*} [Group K] (S : ℕ → ℕ → K) : Prop where
  step : ∀ s < B.m, ∀ j ≤ B.n, j ≠ B.g s + 1 → S (s + 1) j = S s j
  close : ∀ j ≤ B.n, S B.m j = S 0 j
  pos : ∀ s < B.m, B.e s = 1 → S (s + 1) (B.g s + 1) = S s (B.g s) * (S s (B.g s + 1))⁻¹ * S s (B.g s + 2)
  neg : ∀ s < B.m, B.e s = -1 → S (s + 1) (B.g s + 1) = S s (B.g s + 2) * (S s (B.g s + 1))⁻¹ * S s (B.g s)

variable (B) in
/-- The function on the plane with given values on the regions. -/
noncomputable def val {K : Type*} (S : ℕ → ℕ → K) (q : ℝ × ℝ) : K := S (B.sl q) (B.G q)

variable {K : Type*} [Group K] {S : ℕ → ℕ → K}

/-- All the colours of the core are equal. -/
theorem Adm.zero (h : B.Adm S) {s : ℕ} (hs : s ≤ B.m) : S s 0 = S 0 0 := by
  induction s with
  | zero => rfl
  | succ s ih => rw [h.step s (by omega) 0 (by omega) (by omega), ih (by omega)]

/-- The gap that changes at a crossing is empty over the middle of the crossing. -/
theorem G_ne_mid {s : ℕ} (hs : s < B.m) {y : ℝ} (hy : y < 0) : B.G ((s : ℝ) + 1 / 2, y) ≠ B.g s + 1 := by
  intro h
  have hg := B.g_le s hs
  have hsm : (s : ℝ) + 1 ≤ B.m := by exact_mod_cast hs
  have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  have hg0 : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
  have hh : (1 / 2 : ℝ) ∈ Icc (0 : ℝ) 1 := by constructor <;> norm_num
  have a := (lt_G (R_mono _) (by omega : B.g s < B.n)).1 (by omega : B.g s < B.G ((s : ℝ) + 1 / 2, y))
  have b := (lt_G (R_mono ((s : ℝ) + 1 / 2, y)) (by omega : B.g s + 1 < B.n)).not.1 (by omega)
  rw [ρ_strip (by simp only; linarith) (by simp only; linarith) hy, R_strip hs hh hy] at a b
  rw [if_pos rfl] at a
  rw [if_neg (by omega), if_pos rfl] at b
  simp only at a b
  push_cast at a b
  have := min_le_left (min (1 / 2 : ℝ) (1 - 1 / 2)) (-y)
  rcases min_cases (min (1 / 2 : ℝ) (1 - 1 / 2)) (-y) with ⟨c, d⟩ | ⟨c, d⟩ <;> rw [c] at a b
  · norm_num at a b; linarith
  · norm_num at d; linarith

/-- **The function of an admissible family is locally constant on the regions.** -/
theorem Adm.val_const (h : B.Adm S) {q : ℝ × ℝ} (hq : q ∈ B.W) : ∀ᶠ q' in 𝓝 q, B.val S q' = B.val S q := by
  have hG := G_const hq
  by_cases hy0 : q.2 = 0
  · by_cases hin : 0 < q.1 ∧ q.1 < B.m
    · -- the segment inside
      have hρ : B.ρ q < 1 := by
        unfold ρ QOU.MathlibExt.PL.GeomBraid.closureLevel
        rw [hy0, abs_zero]
        exact max_lt (max_lt (by linarith) (by linarith)) one_pos
      have hG0 : B.G q = 0 := by
        by_contra hc
        have hn := G_le (B := B) q
        have := (lt_G (R_mono q) (by omega : 0 < B.n)).1 (Nat.pos_of_ne_zero hc)
        rw [R_outer (fun hs => by have := hs.2.2; linarith)] at this
        push_cast at this
        linarith
      filter_upwards [hG] with q' h'
      have hle : ∀ q : ℝ × ℝ, B.sl q ≤ B.m := fun q => by
        unfold sl; split_ifs
        · exact (Finset.card_filter_le _ _).trans (by rw [Finset.card_range])
        · omega
      unfold val
      rw [h', hG0, h.zero (hle _), h.zero (hle _)]
    · rw [not_and_or, not_lt, not_lt] at hin
      rcases hin with hx | hx
      · by_cases hm : (B.m : ℝ) ≤ q.1
        · have hm0 : B.m = 0 := by exact_mod_cast le_antisymm (hm.trans hx) (Nat.cast_nonneg _)
          filter_upwards [hG] with q' h'
          have : ∀ q, B.sl q = 0 := fun q => by unfold sl; simp [hm0]
          unfold val; rw [h', this, this]
        · by_cases hx' : q.1 < 0
          · filter_upwards [hG, continuous_fst.continuousAt.eventually_lt continuousAt_const hx'] with q' h' hx''
            unfold val; rw [h', sl_left (Or.inl hx), sl_left (Or.inl (le_of_lt hx''))]
          · have hx0 : q.1 = 0 := le_antisymm hx (not_lt.1 hx')
            filter_upwards [hG, continuous_fst.continuousAt.eventually_lt (continuousAt_const (y := (1 / 2 : ℝ)))
              (show q.1 < 1 / 2 by rw [hx0]; norm_num)] with q' h' hx''
            have : B.sl q' = 0 := by
              unfold sl
              split_ifs
              · rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
                intro s _ hs
                have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
                linarith
              · rfl
            unfold val; rw [h', sl_left (Or.inl hx), this]
      · by_cases hm0 : B.m = 0
        · filter_upwards [hG] with q' h'
          have : ∀ q, B.sl q = 0 := fun q => by unfold sl; simp [hm0]
          unfold val; rw [h', this, this]
        have hm1 : (1 : ℝ) ≤ B.m := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hm0
        filter_upwards [hG, continuousAt_const.eventually_lt continuous_fst.continuousAt
          (show (B.m : ℝ) - 1 / 2 < q.1 by linarith)] with q' h' hx'
        unfold val; rw [h', sl_left (q := q) (Or.inr hy0.ge)]
        by_cases hy' : q'.2 < 0
        · have : B.sl q' = B.m := by
            unfold sl
            rw [if_pos hy', Finset.filter_true_of_mem, Finset.card_range]
            intro s hs
            have : (s : ℝ) + 1 ≤ B.m := by exact_mod_cast Finset.mem_range.1 hs
            linarith
          rw [this, h.close _ (G_le q)]
        · rw [sl_left (Or.inr (not_lt.1 hy'))]
  · by_cases hx : ∀ s < B.m, (s : ℝ) + 1 / 2 ≠ q.1
    · filter_upwards [hG, sl_const hy0 hx] with q' h1 h2
      unfold val; rw [h1, h2]
    · push_neg at hx
      obtain ⟨s, hs, hx⟩ := hx
      rcases lt_or_gt_of_ne hy0 with hy | hy
      · have hne : B.G q ≠ B.g s + 1 := by
          have := G_ne_mid hs hy
          rwa [hx] at this
        filter_upwards [hG, continuous_snd.continuousAt.eventually_lt continuousAt_const hy,
          continuousAt_const.eventually_lt continuous_fst.continuousAt (show (s : ℝ) < q.1 by linarith),
          continuous_fst.continuousAt.eventually_lt continuousAt_const (show q.1 < (s : ℝ) + 1 by linarith)] with q' h1 h2 h3 h4
        have key : ∀ p : ℝ × ℝ, p.2 < 0 → (s : ℝ) < p.1 → p.1 < (s : ℝ) + 1 → S (B.sl p) (B.G q) = S s (B.G q) := by
          intro p p1 p2 p3
          have e : p = ((s : ℝ) + (p.1 - s), p.2) := by ext <;> simp
          rw [e, sl_strip hs ⟨by linarith, by linarith⟩ p1]
          split_ifs
          · exact h.step s hs _ (G_le q) hne
          · rfl
        unfold val
        rw [h1, key q' h2 h3 h4, key q hy (by linarith) (by linarith)]
      · filter_upwards [hG, continuousAt_const.eventually_lt continuous_snd.continuousAt hy] with q' h1 h2
        unfold val; rw [h1, sl_left (Or.inr hy.le), sl_left (Or.inr (le_of_lt h2))]

end Shape
end BraidKnotOctonion.ClosedBraidPlane
