/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Box
import BraidKnotOctonion.Topology.PL.Schoenflies.PlaneDisc

set_option autoImplicit false

/-!
# The sides of a box

`sideForm X Y` are the forms `X, Y, -X - Y` of the three sides of the box, `sideDir f₁ f₂` the horizontal directions of the sides.

* `side_cone` : where the cone over a segment meets a side of a flat box.
* `SideGerm` : between the bottom and the top, a set is near `x` a union of two half planes with a common edge that is not horizontal.
* `DualCoords.sideGerm_off`, `DualCoords.sideGerm_on` : the new surface has this form at the points of the sides.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

/-- The forms of the sides. -/
def sideForm (X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) : Fin 3 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ := ![X, Y, -X - Y]

/-- The horizontal directions of the sides. -/
def sideDir (f₁ f₂ : Fin 3 → ℝ) : Fin 3 → Fin 3 → ℝ := ![f₂, f₁, f₁ - f₂]

/-- The coordinate along the sides. -/
def sideCoord (X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) : Fin 3 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ := ![Y, X, X]

variable {φ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e f₁ f₂ : Fin 3 → ℝ} {κ ε : ℝ}

lemma sideForm_sum (y : Fin 3 → ℝ) : sideForm X Y 0 y + sideForm X Y 1 y + sideForm X Y 2 y = 0 := by
  change X y + Y y + (-X y - Y y) = 0; ring

lemma gauge_side_le (hε : 0 ≤ ε) (y : Fin 3 → ℝ) : gauge₁ (boxForm φ X Y κ) y ≤ ε ↔ |κ * φ y| ≤ ε ∧ ∀ i, sideForm X Y i y ≤ ε := by
  rw [gauge_box_le hε, abs_le, Fin.forall_fin_succ, Fin.forall_fin_two]
  change _ ↔ _ ∧ X y ≤ ε ∧ Y y ≤ ε ∧ -X y - Y y ≤ ε
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩; exact ⟨⟨h2, h1⟩, h3, h4, by linarith⟩
  · rintro ⟨⟨h2, h1⟩, h3, h4, h5⟩; exact ⟨h1, h2, h3, h4, by linarith⟩

lemma gauge_side_eq (hε : 0 < ε) (y : Fin 3 → ℝ) : gauge₁ (boxForm φ X Y κ) y = ε ↔
    (|κ * φ y| ≤ ε ∧ ∀ i, sideForm X Y i y ≤ ε) ∧ (|κ * φ y| = ε ∨ ∃ i, sideForm X Y i y = ε) := by
  rw [← gauge_side_le hε.le, gauge_box_eq hε, ← gauge_box_le hε.le, abs_eq hε.le, Fin.exists_fin_succ, Fin.exists_fin_two]
  refine and_congr_right fun _ => ?_
  change _ ↔ _ ∨ X y = ε ∨ Y y = ε ∨ -X y - Y y = ε
  rw [show (-X y - Y y = ε ↔ X y + Y y = -ε) from ⟨fun h => by linarith, fun h => by linarith⟩, or_assoc]

namespace DualCoords

variable (H : DualCoords φ X Y e f₁ f₂)

include H

lemma φq (i : Fin 3) : φ (sideDir f₁ f₂ i) = 0 := by
  fin_cases i <;> simp [sideDir, H.φf₁, H.φf₂]

lemma ψq (i : Fin 3) : sideForm X Y i (sideDir f₁ f₂ i) = 0 := by
  fin_cases i <;> simp [sideDir, sideForm, H.Xf₁, H.Xf₂, H.Yf₁, H.Yf₂]

lemma ψe (i : Fin 3) : sideForm X Y i e = 0 := by
  fin_cases i <;> simp [sideForm, H.Xe, H.Ye]

lemma ψq_sq {i j : Fin 3} (h : i ≠ j) : sideForm X Y j (sideDir f₁ f₂ i) * sideForm X Y j (sideDir f₁ f₂ i) = 1 := by
  fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | simp [sideDir, sideForm, H.Xf₁, H.Xf₂, H.Yf₁, H.Yf₂]

lemma Rq (i : Fin 3) : sideCoord X Y i (sideDir f₁ f₂ i) = 1 := by
  fin_cases i <;> simp [sideDir, sideCoord, H.Xf₁, H.Xf₂, H.Yf₂]

lemma q_ne (i : Fin 3) : sideDir f₁ f₂ i ≠ 0 := fun h => by
  have := H.Rq i
  rw [h, map_zero] at this; exact zero_ne_one this

/-- A horizontal vector along a side. -/
lemma eq_of_side {i : Fin 3} {z : Fin 3 → ℝ} (h1 : φ z = 0) (h2 : sideForm X Y i z = 0) :
    z = sideCoord X Y i z • sideDir f₁ f₂ i := by
  have h3 := H.exp z
  rw [h1, zero_smul, zero_add] at h3
  fin_cases i
  · have : X z = 0 := h2
    rw [this, zero_smul, zero_add] at h3; exact h3
  · have : Y z = 0 := h2
    rw [this, zero_smul, add_zero] at h3; exact h3
  · have : -X z - Y z = 0 := h2
    have h4 : Y z = -X z := by linarith
    rw [h4] at h3
    change z = X z • (f₁ - f₂)
    refine h3.trans ?_
    module

end DualCoords

/-- **A cone over a segment at a side of a flat box.** -/
lemma side_cone (hκ : 0 < κ) (hε : 0 < ε) {p q : Fin 3 → ℝ} (hp : φ p ≠ 0) (hq : φ q ≠ 0) {C : ℝ} (hC : 0 < C)
    (h1 : ∀ i, |sideForm X Y i p| ≤ C * |φ p|) (h2 : ∀ i, |sideForm X Y i q| ≤ C * |φ q|) (h3 : 2 * C ≤ κ)
    (h4 : ∀ i j, i ≠ j → 8 * C ^ 2 < κ * |sideForm X Y i ((φ p)⁻¹ • p - (φ q)⁻¹ • q) - sideForm X Y j ((φ p)⁻¹ • p - (φ q)⁻¹ • q)|)
    {α β : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β) (h5 : |κ * φ (α • p + β • q)| ≤ ε) (h6 : ∀ i, sideForm X Y i (α • p + β • q) ≤ ε) {i : Fin 3}
    (hi : sideForm X Y i (α • p + β • q) = ε) :
    0 < α ∧ 0 < β ∧ (∀ j, j ≠ i → sideForm X Y j (α • p + β • q) < ε) ∧ ∃ d w : Fin 3 → ℝ, φ d = 1 ∧ sideForm X Y i d = 0 ∧ φ w = 0 ∧
      0 < sideForm X Y i w ∧ p = φ p • d + (sideForm X Y i p / sideForm X Y i w) • w ∧
        q = φ q • d + (sideForm X Y i q / sideForm X Y i w) • w ∧ (∃ a b : ℝ, w = a • p + b • q) ∧ ∃ a b : ℝ, d = a • p + b • q := by
  set P := (φ p)⁻¹ • p with hP
  set R := (φ q)⁻¹ • q with hR
  clear_value P R
  have eP : p = φ p • P := by rw [hP, smul_smul, mul_inv_cancel₀ hp, one_smul]
  have eR : q = φ q • R := by rw [hR, smul_smul, mul_inv_cancel₀ hq, one_smul]
  have φP : φ P = 1 := by rw [hP, map_smul, smul_eq_mul, inv_mul_cancel₀ hp]
  have φR : φ R = 1 := by rw [hR, map_smul, smul_eq_mul, inv_mul_cancel₀ hq]
  have bP : ∀ i, |sideForm X Y i P| ≤ C := fun i => by
    rw [hP, map_smul, smul_eq_mul, abs_mul, abs_inv, inv_mul_le_iff₀ (abs_pos.2 hp), mul_comm]; exact h1 i
  have bR : ∀ i, |sideForm X Y i R| ≤ C := fun i => by
    rw [hR, map_smul, smul_eq_mul, abs_mul, abs_inv, inv_mul_le_iff₀ (abs_pos.2 hq), mul_comm]; exact h2 i
  set a := α * φ p with ha
  set c := β * φ q with hc
  have ex : α • p + β • q = a • P + c • R := by
    rw [ha, hc, mul_smul, mul_smul, ← eP, ← eR]
  clear_value a c
  have hs : φ (α • p + β • q) = a + c := by rw [ex, map_add, map_smul, map_smul, φP, φR]; simp
  have hψ : ∀ j, sideForm X Y j (α • p + β • q) = a * sideForm X Y j P + c * sideForm X Y j R := fun j => by
    rw [ex, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  rw [hs, abs_mul, abs_of_pos hκ] at h5
  have h7 : |a + c| * C ≤ ε / 2 := by nlinarith [abs_nonneg (a + c)]
  -- the two coefficients have different signs
  have hsign : a * c < 0 := by
    by_contra hn
    push_neg at hn
    have h8 : |a| + |c| = |a + c| := by
      rcases le_total 0 a with h | h <;> rcases le_total 0 c with h' | h'
      · rw [abs_of_nonneg h, abs_of_nonneg h', abs_of_nonneg (add_nonneg h h')]
      · have : a * c = 0 := le_antisymm (mul_nonpos_of_nonneg_of_nonpos h h') hn
        rcases mul_eq_zero.1 this with h | h <;> simp [h]
      · have : a * c = 0 := le_antisymm (mul_nonpos_of_nonpos_of_nonneg h h') hn
        rcases mul_eq_zero.1 this with h | h <;> simp [h]
      · rw [abs_of_nonpos h, abs_of_nonpos h', abs_of_nonpos (add_nonpos h h')]; ring
    have h9 : sideForm X Y i (α • p + β • q) ≤ |a| * C + |c| * C := by
      rw [hψ]
      refine add_le_add ((le_abs_self _).trans ?_) ((le_abs_self _).trans ?_) <;> rw [abs_mul]
      exacts [mul_le_mul_of_nonneg_left (bP i) (abs_nonneg _), mul_le_mul_of_nonneg_left (bR i) (abs_nonneg _)]
    rw [hi, ← add_mul, h8] at h9
    linarith
  have ha0 : a ≠ 0 := fun h => by rw [h, zero_mul] at hsign; exact lt_irrefl _ hsign
  have hc0 : c ≠ 0 := fun h => by rw [h, mul_zero] at hsign; exact lt_irrefl _ hsign
  have hα0 : 0 < α := lt_of_le_of_ne hα fun h => ha0 (by rw [ha, ← h, zero_mul])
  have hβ0 : 0 < β := lt_of_le_of_ne hβ fun h => hc0 (by rw [hc, ← h, zero_mul])
  -- the horizontal direction
  obtain ⟨σ, m, l, hσ, hm, hl, ew⟩ : ∃ (σ : ℝ) (m : Fin 3 → ℝ) (l : ℝ), (σ = 1 ∨ σ = -1) ∧ (m = P ∨ m = R) ∧ 0 < l ∧
      ∀ j, sideForm X Y j (α • p + β • q) = (a + c) * sideForm X Y j m + l * (σ * sideForm X Y j (P - R)) := by
    rcases lt_or_gt_of_ne ha0 with h | h
    · exact ⟨-1, P, c, Or.inr rfl, Or.inl rfl, by nlinarith, fun j => by rw [hψ, map_sub]; ring⟩
    · exact ⟨1, R, a, Or.inl rfl, Or.inr rfl, h, fun j => by rw [hψ, map_sub]; ring⟩
  have hσ2 : σ * σ = 1 := by rcases hσ with rfl | rfl <;> norm_num
  have bm : ∀ i, |sideForm X Y i m| ≤ C := by rcases hm with rfl | rfl <;> assumption
  have φm : φ m = 1 := by rcases hm with rfl | rfl <;> assumption
  have hlow : ε / 2 ≤ l * (σ * sideForm X Y i (P - R)) := by
    have h8 := ew i
    rw [hi] at h8
    have h9 : (a + c) * sideForm X Y i m ≤ |a + c| * C := (le_abs_self _).trans (by
      rw [abs_mul]; exact mul_le_mul_of_nonneg_left (bm i) (abs_nonneg _))
    linarith
  have hψw : 0 < σ * sideForm X Y i (P - R) := by
    by_contra hn
    push_neg at hn
    nlinarith [mul_nonneg hl.le (neg_nonneg.2 hn)]
  have hup : σ * sideForm X Y i (P - R) ≤ 2 * C := by
    refine (le_abs_self _).trans ?_
    rw [abs_mul, show |σ| = 1 by rcases hσ with rfl | rfl <;> simp, one_mul, map_sub]
    refine (abs_sub _ _).trans ?_
    linarith [bP i, bR i]
  refine ⟨hα0, hβ0, fun j hj => lt_of_le_of_ne (h6 j) fun hj' => ?_, ?_⟩
  · -- two sides at the same time
    have h8 := ew i
    have h9 := ew j
    rw [hi] at h8
    rw [hj'] at h9
    have h10 : l * |sideForm X Y i (P - R) - sideForm X Y j (P - R)| ≤ |a + c| * (2 * C) := by
      have e1 : l * (σ * (sideForm X Y i (P - R) - sideForm X Y j (P - R))) = (a + c) * (sideForm X Y j m - sideForm X Y i m) := by
        linear_combination h9 - h8
      have e2 := congrArg abs e1
      rw [abs_mul, abs_mul, abs_mul, abs_of_pos hl, show |σ| = 1 by rcases hσ with rfl | rfl <;> simp, one_mul] at e2
      rw [e2]
      refine mul_le_mul_of_nonneg_left ((abs_sub _ _).trans ?_) (abs_nonneg _)
      linarith [bm i, bm j]
    have h11 := h4 i j (Ne.symm hj)
    set D := |sideForm X Y i (P - R) - sideForm X Y j (P - R)|
    have hD : 0 ≤ D := abs_nonneg _
    have h12 : ε ≤ l * (4 * C) := by nlinarith
    have h13 : κ * (l * D) ≤ ε * (2 * C) := by
      calc κ * (l * D) ≤ κ * (|a + c| * (2 * C)) := mul_le_mul_of_nonneg_left h10 hκ.le
        _ = (κ * |a + c|) * (2 * C) := by ring
        _ ≤ ε * (2 * C) := mul_le_mul_of_nonneg_right h5 (by positivity)
    have h14 : l * (8 * C ^ 2) < l * (κ * D) := mul_lt_mul_of_pos_left h11 hl
    nlinarith
  · obtain ⟨w, hw⟩ : ∃ w, w = σ • (P - R) := ⟨_, rfl⟩
    have ψw : sideForm X Y i w = σ * sideForm X Y i (P - R) := by rw [hw, map_smul, smul_eq_mul]
    rw [← ψw] at hψw
    have φw : φ w = 0 := by rw [hw, map_smul, map_sub, φP, φR, sub_self, smul_zero]
    have key : ∀ z : Fin 3 → ℝ, (z = P ∨ z = R) → z = m + (sideForm X Y i (z - m) / sideForm X Y i w) • w := by
      have : ∀ τ : ℝ, m + τ • w = m + (sideForm X Y i ((m + τ • w) - m) / sideForm X Y i w) • w := fun τ => by
        rw [add_sub_cancel_left, map_smul, smul_eq_mul, mul_div_cancel_right₀ _ hψw.ne']
      intro z hz
      have hz' : ∃ τ : ℝ, z = m + τ • w := by
        rcases hz with rfl | rfl <;> rcases hm with h | h <;> rw [h]
        · exact ⟨0, by simp⟩
        · exact ⟨σ, by rw [hw, smul_smul, hσ2, one_smul]; abel⟩
        · exact ⟨-σ, by rw [hw, smul_smul, neg_mul, hσ2]; module⟩
        · exact ⟨0, by simp⟩
      obtain ⟨τ, hτ⟩ := hz'
      rw [hτ]; exact this τ
    have key2 : ∀ (z : Fin 3 → ℝ) (r : ℝ), (z = P ∨ z = R) → r • z = r • (m - (sideForm X Y i m / sideForm X Y i w) • w) +
        (sideForm X Y i (r • z) / sideForm X Y i w) • w := fun z r hz => by
      have h8 := key z hz
      rw [map_sub, sub_div] at h8
      rw [map_smul, smul_eq_mul, mul_div_assoc]
      conv_lhs => rw [h8]
      module
    refine ⟨m - (sideForm X Y i m / sideForm X Y i w) • w, w, by rw [map_sub, map_smul, φw, φm]; simp, ?_, φw, hψw, ?_, ?_, ?_, ?_⟩
    · rw [map_sub, map_smul, smul_eq_mul, div_mul_cancel₀ _ hψw.ne', sub_self]
    · have := key2 P (φ p) (Or.inl rfl)
      rwa [← eP] at this
    · have := key2 R (φ q) (Or.inr rfl)
      rwa [← eR] at this
    · exact ⟨σ * (φ p)⁻¹, -(σ * (φ q)⁻¹), by rw [hw, hP, hR]; module⟩
    · rcases hm with h | h <;> rw [h, hw, hP, hR]
      · exact ⟨(φ p)⁻¹ - sideForm X Y i ((φ p)⁻¹ • p) / sideForm X Y i (σ • ((φ p)⁻¹ • p - (φ q)⁻¹ • q)) * (σ * (φ p)⁻¹),
          sideForm X Y i ((φ p)⁻¹ • p) / sideForm X Y i (σ • ((φ p)⁻¹ • p - (φ q)⁻¹ • q)) * (σ * (φ q)⁻¹), by module⟩
      · exact ⟨-(sideForm X Y i ((φ q)⁻¹ • q) / sideForm X Y i (σ • ((φ p)⁻¹ • p - (φ q)⁻¹ • q)) * (σ * (φ p)⁻¹)),
          (φ q)⁻¹ + sideForm X Y i ((φ q)⁻¹ • q) / sideForm X Y i (σ • ((φ p)⁻¹ • p - (φ q)⁻¹ • q)) * (σ * (φ q)⁻¹), by module⟩

end QOU.MathlibExt.PL
