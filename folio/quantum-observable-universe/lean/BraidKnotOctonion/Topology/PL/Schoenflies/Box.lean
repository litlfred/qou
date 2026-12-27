/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.BoxSurgery

set_option autoImplicit false

/-!
# Flat boxes

`boxForm φ X Y κ` is the family of the five linear forms `κ φ, -κ φ, X, Y, -X - Y` of a prism over a triangle; it is flat when `κ` is
large. `exists_box_sphere` : the boundary of this body is a triangulated sphere.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

/-- The three functions `φ, X, Y` are coordinates, and `e, f₁, f₂` is the dual basis. -/
structure DualCoords (φ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (e f₁ f₂ : Fin 3 → ℝ) : Prop where
  φe : φ e = 1
  Xe : X e = 0
  Ye : Y e = 0
  φf₁ : φ f₁ = 0
  Xf₁ : X f₁ = 1
  Yf₁ : Y f₁ = 0
  φf₂ : φ f₂ = 0
  Xf₂ : X f₂ = 0
  Yf₂ : Y f₂ = 1
  exp : ∀ z, z = φ z • e + X z • f₁ + Y z • f₂

/-- The forms of the box. -/
noncomputable def boxForm (φ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (κ : ℝ) : Fin 5 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ :=
  ![κ • φ, -(κ • φ), X, Y, -X - Y]

variable {φ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e f₁ f₂ : Fin 3 → ℝ} {κ : ℝ}

lemma boxForm_all {P : ((Fin 3 → ℝ) →ₗ[ℝ] ℝ) → Prop} : (∀ i, P (boxForm φ X Y κ i)) ↔
    P (κ • φ) ∧ P (-(κ • φ)) ∧ P X ∧ P Y ∧ P (-X - Y) := by
  simp [boxForm, Fin.forall_fin_succ]

lemma DualCoords.bounded (H : DualCoords φ X Y e f₁ f₂) (hκ : 0 < κ) : BoundedBody (boxForm φ X Y κ) := by
  intro y hy
  obtain ⟨h1, h2, h3, h4, h5⟩ := (boxForm_all (P := fun θ => θ y ≤ 0)).1 hy
  simp only [LinearMap.smul_apply, LinearMap.neg_apply, LinearMap.sub_apply, smul_eq_mul] at h1 h2 h3 h4 h5
  have e1 : φ y = 0 := by
    have : κ * φ y = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left hκ.ne'
  have e2 : X y = 0 := by linarith
  have e3 : Y y = 0 := by linarith
  rw [H.exp y, e1, e2, e3]; simp

/-- The points of the box. -/
lemma gauge_box_le {ε : ℝ} (hε : 0 ≤ ε) (y : Fin 3 → ℝ) : gauge₁ (boxForm φ X Y κ) y ≤ ε ↔
    κ * φ y ≤ ε ∧ -ε ≤ κ * φ y ∧ X y ≤ ε ∧ Y y ≤ ε ∧ -ε ≤ X y + Y y := by
  have : gauge₁ (boxForm φ X Y κ) y ≤ ε ↔ ∀ i, boxForm φ X Y κ i y ≤ ε :=
    ⟨fun h i => (le_gauge₁ i y).trans h, fun h => gauge₁_le hε h⟩
  rw [this, boxForm_all (P := fun θ => θ y ≤ ε)]
  simp only [LinearMap.smul_apply, LinearMap.neg_apply, LinearMap.sub_apply, smul_eq_mul]
  constructor <;> rintro ⟨h1, h2, h3, h4, h5⟩ <;> refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- The points on the faces of the box. -/
lemma gauge_box_eq {ε : ℝ} (hε : 0 < ε) (y : Fin 3 → ℝ) : gauge₁ (boxForm φ X Y κ) y = ε ↔
    (κ * φ y ≤ ε ∧ -ε ≤ κ * φ y ∧ X y ≤ ε ∧ Y y ≤ ε ∧ -ε ≤ X y + Y y) ∧
      (κ * φ y = ε ∨ κ * φ y = -ε ∨ X y = ε ∨ Y y = ε ∨ X y + Y y = -ε) := by
  constructor
  · intro h
    refine ⟨(gauge_box_le hε.le y).1 h.le, ?_⟩
    obtain ⟨i, hi⟩ := exists_eq_gauge₁ (θ := boxForm φ X Y κ) (y := y) (by rw [h]; exact hε)
    rw [h] at hi
    fin_cases i
    · exact Or.inl hi
    · refine Or.inr (Or.inl ?_)
      change -(κ * φ y) = ε at hi; linarith
    · exact Or.inr (Or.inr (Or.inl hi))
    · exact Or.inr (Or.inr (Or.inr (Or.inl hi)))
    · refine Or.inr (Or.inr (Or.inr (Or.inr ?_)))
      change -X y - Y y = ε at hi; linarith
  · rintro ⟨h, h'⟩
    refine le_antisymm ((gauge_box_le hε.le y).2 h) ?_
    have key := fun i => le_gauge₁ (θ := boxForm φ X Y κ) i y
    rcases h' with h' | h' | h' | h' | h'
    · have := key 0; change κ * φ y ≤ _ at this; linarith
    · have := key 1; change -(κ * φ y) ≤ _ at this; linarith
    · have := key 2; change X y ≤ _ at this; linarith
    · have := key 3; change Y y ≤ _ at this; linarith
    · have := key 4; change -X y - Y y ≤ _ at this; linarith

set_option maxHeartbeats 1000000 in
/-- **The boundary of the box is a triangulated sphere.** -/
theorem DualCoords.exists_box_sphere (H : DualCoords φ X Y e f₁ f₂) (hκ : 0 < κ) {ε : ℝ} (hε : 0 < ε) (v : Fin 3 → ℝ) :
    ∃ M : Triangles (Fin 8), M.TriSphere ∧ ∀ x, x ∈ area ℝ M.P univ ↔ gauge₁ (boxForm φ X Y κ) (x - v) = ε := by
  let q : Fin 3 → Fin 3 → ℝ := ![v - (ε / κ) • e + ε • f₁ + ε • f₂, v - (ε / κ) • e + ε • f₁ - (2 * ε) • f₂,
    v - (ε / κ) • e - (2 * ε) • f₁ + ε • f₂]
  have hq : ∀ i, φ (q i) = φ v - ε / κ := fun i => by
    fin_cases i <;> simp [q, H.φe, H.φf₁, H.φf₂]
  have hr : (2 * ε / κ) ≠ 0 := by positivity
  have hf : Frame ℝ (q 0) (q 1) (q 2) := by
    intro u w h
    have h1 := congrArg X h
    have h2 := congrArg Y h
    simp only [q, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Matrix.cons_val, map_add, map_sub,
      map_smul, H.Xe, H.Xf₁, H.Xf₂, H.Ye, H.Yf₁, H.Yf₂, smul_eq_mul, map_zero] at h1 h2
    constructor
    · have : u * (3 * ε) = 0 := by linarith
      exact (mul_eq_zero.1 this).resolve_right (by positivity)
    · have : w * (3 * ε) = 0 := by linarith
      exact (mul_eq_zero.1 this).resolve_right (by positivity)
  obtain ⟨M, hM, hP⟩ := exists_prism_sphere H.φe hq hf hr
  refine ⟨M, hM, fun x => ?_⟩
  -- the coordinates of the vertices
  have hκε : κ * (ε / κ) = ε := mul_div_cancel₀ _ hκ.ne'
  have hκ2 : κ * (2 * ε / κ) = 2 * ε := mul_div_cancel₀ _ hκ.ne'
  have p0 : ∀ j, prismAt q e (2 * ε / κ) (0, j) - v = (if j = 1 then ε / κ else -(ε / κ)) • e + ε • f₁ + ε • f₂ := fun j => by
    fin_cases j <;> simp [prismAt, q] <;> module
  have p1 : ∀ j, prismAt q e (2 * ε / κ) (1, j) - v = (if j = 1 then ε / κ else -(ε / κ)) • e + ε • f₁ - (2 * ε) • f₂ := fun j => by
    fin_cases j <;> simp [prismAt, q] <;> module
  have p2 : ∀ j, prismAt q e (2 * ε / κ) (2, j) - v = (if j = 1 then ε / κ else -(ε / κ)) • e - (2 * ε) • f₁ + ε • f₂ := fun j => by
    fin_cases j <;> simp [prismAt, q] <;> module
  have vals : ∀ i j, κ * φ (prismAt q e (2 * ε / κ) (i, j) - v) = (if j = 1 then ε else -ε) ∧
      X (prismAt q e (2 * ε / κ) (i, j) - v) = (if i = 2 then -(2 * ε) else ε) ∧
        Y (prismAt q e (2 * ε / κ) (i, j) - v) = (if i = 1 then -(2 * ε) else ε) := by
    intro i j
    fin_cases i
    · rw [show ((⟨0, by omega⟩ : Fin 3), j) = (0, j) from rfl, p0]
      fin_cases j <;> simp [H.φe, H.φf₁, H.φf₂, H.Xe, H.Xf₁, H.Xf₂, H.Ye, H.Yf₁, H.Yf₂, hκε]
    · rw [show ((⟨1, by omega⟩ : Fin 3), j) = (1, j) from rfl, p1]
      fin_cases j <;> simp [H.φe, H.φf₁, H.φf₂, H.Xe, H.Xf₁, H.Xf₂, H.Ye, H.Yf₁, H.Yf₂, hκε]
    · rw [show ((⟨2, by omega⟩ : Fin 3), j) = (2, j) from rfl, p2]
      fin_cases j <;> simp [H.φe, H.φf₁, H.φf₂, H.Xe, H.Xf₁, H.Xf₂, H.Ye, H.Yf₁, H.Yf₂, hκε]
  constructor
  · intro hx
    obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hx
    have face : ∀ (ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ), (∀ k, ψ (M.P t k - v) = c) → ψ (x - v) = c := fun ψ c h => by
      have := level_hull (φ := ψ) (c := c + ψ v) (s := Set.range (M.P t)) (by rintro _ ⟨k, rfl⟩; have := h k; rw [map_sub] at this; linarith) x ht
      rw [map_sub]; linarith
    have half : ∀ (ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ), (∀ k, ψ (M.P t k - v) ≤ c) → ψ (x - v) ≤ c := fun ψ c h => by
      have := convexHull_min (t := {y | ψ y ≤ c + ψ v}) (s := Set.range (M.P t)) (by
        rintro _ ⟨k, rfl⟩; have := h k; rw [map_sub] at this; change ψ _ ≤ _; linarith) (convex_halfSpace_le ψ.isLinear _) ht
      change ψ x ≤ _ at this
      rw [map_sub]; linarith
    have hv : ∀ k, κ * φ (M.P t k - v) = (if (prismTri t k).2 = 1 then ε else -ε) ∧
      X (M.P t k - v) = (if (prismTri t k).1 = 2 then -(2 * ε) else ε) ∧ Y (M.P t k - v) = (if (prismTri t k).1 = 1 then -(2 * ε) else ε) := fun k => by
      rw [hP]; exact vals (prismTri t k).1 (prismTri t k).2
    rw [gauge_box_eq hε]
    refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_⟩
    · refine half (κ • φ) ε fun k => ?_
      change κ * φ _ ≤ ε
      rw [(hv k).1]; split_ifs <;> linarith
    · have := half (-(κ • φ)) ε fun k => by
        change -(κ * φ _) ≤ ε
        rw [(hv k).1]; split_ifs <;> linarith
      change -(κ * φ _) ≤ ε at this; linarith
    · refine half X ε fun k => ?_
      rw [(hv k).2.1]; split_ifs <;> linarith
    · refine half Y ε fun k => ?_
      rw [(hv k).2.2]; split_ifs <;> linarith
    · have := half (-X - Y) ε fun k => by
        change -X _ - Y _ ≤ ε
        rw [(hv k).2.1, (hv k).2.2]; split_ifs with h1 h2 <;> first | linarith | (rw [h1] at h2; exact absurd h2 (by decide))
      change -X _ - Y _ ≤ ε at this; linarith
    · have hcase : (∀ k, (prismTri t k).2 = 1) ∨ (∀ k, (prismTri t k).2 ≠ 1) ∨ (∀ k, (prismTri t k).1 ≠ 2) ∨ (∀ k, (prismTri t k).1 ≠ 1) ∨
          ∀ k, (prismTri t k).1 = 1 ∨ (prismTri t k).1 = 2 := by clear face half hv ht; revert t; decide
      rcases hcase with h | h | h | h | h
      · exact Or.inl (face (κ • φ) ε fun k => by change κ * φ _ = ε; rw [(hv k).1, if_pos (h k)])
      · exact Or.inr (Or.inl (face (κ • φ) (-ε) fun k => by change κ * φ _ = -ε; rw [(hv k).1, if_neg (h k)]))
      · exact Or.inr (Or.inr (Or.inl (face X ε fun k => by rw [(hv k).2.1, if_neg (h k)])))
      · exact Or.inr (Or.inr (Or.inr (Or.inl (face Y ε fun k => by rw [(hv k).2.2, if_neg (h k)]))))
      · refine Or.inr (Or.inr (Or.inr (Or.inr (face (X + Y) (-ε) fun k => ?_))))
        change X _ + Y _ = -ε
        rw [(hv k).2.1, (hv k).2.2]
        rcases h k with h | h <;> rw [h] <;> simp <;> ring
  · intro hx
    obtain ⟨⟨h1, h2, h3, h4, h5⟩, h6⟩ := (gauge_box_eq hε _).1 hx
    set s := κ * φ (x - v) with hs
    set a := X (x - v) with ha
    set c := Y (x - v) with hc
    have hx' : x = v + (s / κ) • e + a • f₁ + c • f₂ := by
      have := H.exp (x - v)
      rw [← ha, ← hc, show φ (x - v) = s / κ by rw [hs, mul_div_cancel_left₀ _ hκ.ne']] at this
      rw [add_assoc, add_assoc, ← add_assoc (_ • e), ← this]; module
    -- the weights
    obtain ⟨l₀, l₁, l₂, w0, w1, w2, w3, w4, w5⟩ : ∃ l₀ l₁ l₂ : ℝ, 0 ≤ l₀ ∧ 0 ≤ l₁ ∧ 0 ≤ l₂ ∧ l₀ + l₁ + l₂ = 1 ∧
        a = ε - 3 * ε * l₂ ∧ c = ε - 3 * ε * l₁ := by
      have h3ε : 0 < 3 * ε := by positivity
      refine ⟨(ε + a + c) / (3 * ε), (ε - c) / (3 * ε), (ε - a) / (3 * ε), div_nonneg (by linarith) h3ε.le, div_nonneg (by linarith) h3ε.le,
        div_nonneg (by linarith) h3ε.le, ?_, ?_, ?_⟩
      · rw [← add_div, ← add_div, div_eq_one_iff_eq h3ε.ne']; ring
      · rw [mul_div_cancel₀ _ h3ε.ne']; ring
      · rw [mul_div_cancel₀ _ h3ε.ne']; ring
    obtain ⟨r, r0, r1, hrs⟩ : ∃ r : ℝ, 0 ≤ r ∧ r ≤ 1 ∧ s = 2 * ε * r - ε := by
      have h2ε : 0 < 2 * ε := by positivity
      exact ⟨(s + ε) / (2 * ε), div_nonneg (by linarith) h2ε.le, (div_le_one h2ε).2 (by linarith), by rw [mul_div_cancel₀ _ h2ε.ne']; ring⟩
    have hsk : s / κ = 2 * r * (ε / κ) - ε / κ := by rw [hrs]; ring
    have pt : ∀ (t : Fin 8) (i j k : Fin 3 × Fin 2), prismTri t = ![i, j, k] → ∀ α β γ : ℝ, 0 ≤ α → 0 ≤ β → 0 ≤ γ → α + β + γ = 1 →
        x = α • prismAt q e (2 * ε / κ) i + β • prismAt q e (2 * ε / κ) j + γ • prismAt q e (2 * ε / κ) k → x ∈ area ℝ M.P univ := by
      intro t i j k ht α β γ h7 h8 h9 h10 h11
      refine Set.mem_iUnion₂.2 ⟨t, mem_univ _, ?_⟩
      have : Set.range (M.P t) = {prismAt q e (2 * ε / κ) i, prismAt q e (2 * ε / κ) j, prismAt q e (2 * ε / κ) k} := by
        rw [hP]
        ext z
        simp only [Set.mem_range, Fin.exists_fin_succ, Set.mem_insert_iff, Set.mem_singleton_iff, ht]
        simp [eq_comm]
      rw [this, h11]
      exact mem_hull_three h7 h8 h9 h10
    have c0 : ∀ j : Fin 2, prismAt q e (2 * ε / κ) (0, j) = v + (if j = 1 then ε / κ else -(ε / κ)) • e + ε • f₁ + ε • f₂ := fun j => by
      exact (sub_eq_iff_eq_add'.1 (p0 j)).trans (by module)
    have c1 : ∀ j : Fin 2, prismAt q e (2 * ε / κ) (1, j) = v + (if j = 1 then ε / κ else -(ε / κ)) • e + ε • f₁ - (2 * ε) • f₂ := fun j => by
      exact (sub_eq_iff_eq_add'.1 (p1 j)).trans (by module)
    have c2 : ∀ j : Fin 2, prismAt q e (2 * ε / κ) (2, j) = v + (if j = 1 then ε / κ else -(ε / κ)) • e - (2 * ε) • f₁ + ε • f₂ := fun j => by
      exact (sub_eq_iff_eq_add'.1 (p2 j)).trans (by module)
    have i0 : ¬ (0 : Fin 2) = 1 := by decide
    rcases h6 with h6 | h6 | h6 | h6 | h6
    · obtain rfl : r = 1 := by
        have : ε * (r - 1) = 0 := by linarith
        linarith [(mul_eq_zero.1 this).resolve_left hε.ne']
      refine pt 1 (0, 1) (1, 1) (2, 1) rfl l₀ l₁ l₂ w0 w1 w2 w3 ?_
      obtain rfl : l₀ = 1 - l₁ - l₂ := by linarith
      rw [hx', hsk, w4, w5, c0, c1, c2]; simp only [if_true]; module
    · obtain rfl : r = 0 := by
        have : ε * r = 0 := by linarith
        exact (mul_eq_zero.1 this).resolve_left hε.ne'
      refine pt 0 (0, 0) (2, 0) (1, 0) rfl l₀ l₂ l₁ w0 w2 w1 (by linarith) ?_
      obtain rfl : l₀ = 1 - l₁ - l₂ := by linarith
      rw [hx', hsk, w4, w5, c0, c1, c2]; simp only [if_neg i0]; module
    · obtain rfl : l₂ = 0 := by
        have : ε * l₂ = 0 := by linarith
        exact (mul_eq_zero.1 this).resolve_left hε.ne'
      obtain rfl : l₀ = 1 - l₁ := by linarith
      rcases le_total r l₁ with h | h
      · refine pt 2 (0, 0) (1, 0) (1, 1) rfl (1 - l₁) (l₁ - r) r w0 (by linarith) r0 (by ring) ?_
        rw [hx', hsk, w4, w5, c0, c1, c1]; simp only [if_neg i0, if_true]; module
      · refine pt 3 (0, 0) (1, 1) (0, 1) rfl (1 - r) l₁ (r - l₁) (by linarith) w1 (by linarith) (by ring) ?_
        rw [hx', hsk, w4, w5, c0, c1, c0]; simp only [if_neg i0, if_true]; module
    · obtain rfl : l₁ = 0 := by
        have : ε * l₁ = 0 := by linarith
        exact (mul_eq_zero.1 this).resolve_left hε.ne'
      obtain rfl : l₀ = 1 - l₂ := by linarith
      rcases le_total r l₂ with h | h
      · refine pt 6 (2, 0) (0, 0) (2, 1) rfl (l₂ - r) (1 - l₂) r (by linarith) w0 r0 (by ring) ?_
        rw [hx', hsk, w4, w5, c2, c0, c2]; simp only [if_neg i0, if_true]; module
      · refine pt 7 (0, 0) (0, 1) (2, 1) rfl (1 - r) (r - l₂) l₂ (by linarith) (by linarith) w2 (by ring) ?_
        rw [hx', hsk, w4, w5, c0, c0, c2]; simp only [if_neg i0, if_true]; module
    · obtain rfl : l₀ = 0 := by
        have : ε * l₀ = 0 := by linear_combination (1 / 3 : ℝ) * h6 - (1 / 3 : ℝ) * w4 - (1 / 3 : ℝ) * w5 + ε * w3
        exact (mul_eq_zero.1 this).resolve_left hε.ne'
      obtain rfl : l₁ = 1 - l₂ := by linarith
      rcases le_total r l₂ with h | h
      · refine pt 4 (1, 0) (2, 0) (2, 1) rfl (1 - l₂) (l₂ - r) r w1 (by linarith) r0 (by ring) ?_
        rw [hx', hsk, w4, w5, c1, c2, c2]; simp only [if_neg i0, if_true]; module
      · refine pt 5 (1, 0) (2, 1) (1, 1) rfl (1 - r) l₂ (r - l₂) (by linarith) w2 (by linarith) (by ring) ?_
        rw [hx', hsk, w4, w5, c1, c2, c1]; simp only [if_neg i0, if_true]; module

end QOU.MathlibExt.PL
