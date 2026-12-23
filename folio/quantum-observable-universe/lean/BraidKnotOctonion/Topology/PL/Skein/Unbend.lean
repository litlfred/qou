/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Align

set_option autoImplicit false

/-!
# A skein triple from three links with the crossing points as vertices

The converse of `SkeinAt.bend`. Three links that have the crossing points `x₁`, `x₂` as vertices and are
joined there in the three ways come from a skein triple: the vertices can be removed again
(`Crossing.exists_triple`). So to give a skein triple it is enough to give its crossing, the edges `S` that
stay away from it, and the three bent links.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c d m : Fin 3 → ℝ} {μ κ ν : ℝ}
  {A B C : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- The first link: both strands are made straight. -/
lemma Crossing.exists_pass (h : Crossing a b c d m μ κ ν)
    (clean : ∀ e ∈ S, ∀ z ∈ convexHull ℝ {a, b, c, d, m}, z ∈ segment ℝ e.1 e.2 →
      z = a ∨ z = b ∨ z = c ∨ z = d)
    (hA : A.dedges = insert (a, pt a b μ) (insert (pt a b μ, b)
      (insert (c, pt c d κ) (insert (pt c d κ, d) S)))) :
    ∃ P : PolygonalLink ℝ (Fin 3 → ℝ), P.dedges = insert (a, b) (insert (c, d) S) := by
  obtain ⟨fX, fY, fZ, Q, -⟩ := h.exists_chart
  generalize affAt (pt a b μ) fX = X at Q
  generalize affAt (pt a b μ) fY = Y at Q
  generalize affAt (pt a b μ) fZ = Z at Q
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := h
  have k₁ : pt a b μ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5a c5b μ0.le μ1.le
  have k₂ : pt c d κ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5c c5d κ0.le κ1.le
  have X₁ : X (pt a b μ) = 0 := by rw [aff_pt, Q.Xa, Q.Xb]; ring
  have Y₁ : Y (pt a b μ) = 0 := by rw [aff_pt, Q.Ya, Q.Yb]; ring
  have Z₁ : Z (pt a b μ) = 0 := by rw [aff_pt, Q.Za, Q.Zb]; ring
  have X₂ : X (pt c d κ) = 0 := by rw [aff_pt, Q.Xc, Q.Xd]; ring
  have Y₂ : Y (pt c d κ) = 0 := by rw [aff_pt, Q.Yc, Q.Yd]; ring
  have Z₂ : Z (pt c d κ) = ν := by rw [aff_pt, Q.Zc, Q.Zd]; ring
  generalize pt a b μ = x₁ at *
  generalize pt c d κ = x₂ at *
  have ct : ∀ {u v w : Fin 3 → ℝ}, u ∈ convexHull ℝ {a, b, c, d, m} → v ∈ convexHull ℝ {a, b, c, d, m} →
      w ∈ convexHull ℝ {a, b, c, d, m} →
      (∀ z ∈ convexHull ℝ {u, v, w}, (z = a ∨ z = b ∨ z = c ∨ z = d) → z = u ∨ z = v) →
      Clean u v w S := fun hu hv hw H e he z hz hz' =>
    H z hz (clean e he z (hull_five hu hv hw hz) hz')
  have hab : a ≠ b := by rintro rfl; have := Q.Xa.symm.trans Q.Xb; linarith
  have hcd : c ≠ d := by rintro rfl; have := Q.Yc.symm.trans Q.Yd; linarith
  -- the second strand is straight in the first two links
  have cl₂ : Clean c d x₂ S := ct c5c c5d k₂ fun z hz hz' => by
    have e := tri_const Q.Zc Q.Zd Z₂ hz
    rcases hz' with rfl | rfl | rfl | rfl
    · rw [Q.Za] at e; linarith
    · rw [Q.Zb] at e; linarith
    · exact Or.inl rfl
    · exact Or.inr rfl
  have low : ∀ {u v z}, Z u = 0 → Z v = 0 → z ∈ convexHull ℝ {c, d, x₂} → z ∈ segment ℝ u v → False := by
    intro u v z hu hv hz hz'
    have e := tri_const Q.Zc Q.Zd Z₂ hz
    rw [seg_const hu hv hz'] at e; linarith
  -- the first link
  obtain ⟨P₁, -, eP₁⟩ := exists_remove (S := insert (c, x₂) (insert (x₂, d) S)) hA hab
    (Clean.insert (fun z hz hz' => by
        have e := tri_const Q.Za Q.Zb Z₁ hz
        rw [seg_const Q.Zc Z₂ hz'] at e; linarith)
      (Clean.insert (fun z hz hz' => by
        have e := tri_const Q.Za Q.Zb Z₁ hz
        rw [seg_const Z₂ Q.Zd hz'] at e; linarith)
      (ct c5a c5b k₁ fun z hz hz' => by
        have e := tri_const Q.Za Q.Zb Z₁ hz
        rcases hz' with rfl | rfl | rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr rfl
        · rw [Q.Zc] at e; linarith
        · rw [Q.Zd] at e; linarith)))
  obtain ⟨P, -, eP⟩ := exists_remove (S := insert (a, b) S) (eP₁.trans (by
      ext e; simp only [mem_insert_iff]; tauto)) hcd
    (Clean.insert (fun z hz hz' => (low Q.Za Q.Zb hz hz').elim) cl₂)
  exact ⟨P, eP.trans (by ext e; simp only [mem_insert_iff]; tauto)⟩

/-- The second link: the strand from `c` to `d` is made straight. -/
lemma Crossing.exists_other (h : Crossing a b c d m μ κ ν)
    (clean : ∀ e ∈ S, ∀ z ∈ convexHull ℝ {a, b, c, d, m}, z ∈ segment ℝ e.1 e.2 →
      z = a ∨ z = b ∨ z = c ∨ z = d)
    (hB : B.dedges = insert (a, m) (insert (m, b) (insert (c, pt c d κ) (insert (pt c d κ, d) S)))) :
    ∃ N : PolygonalLink ℝ (Fin 3 → ℝ), N.dedges = insert (a, m) (insert (m, b) (insert (c, d) S)) := by
  obtain ⟨fX, fY, fZ, Q, -⟩ := h.exists_chart
  generalize affAt (pt a b μ) fX = X at Q
  generalize affAt (pt a b μ) fY = Y at Q
  generalize affAt (pt a b μ) fZ = Z at Q
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := h
  have k₁ : pt a b μ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5a c5b μ0.le μ1.le
  have k₂ : pt c d κ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5c c5d κ0.le κ1.le
  have X₁ : X (pt a b μ) = 0 := by rw [aff_pt, Q.Xa, Q.Xb]; ring
  have Y₁ : Y (pt a b μ) = 0 := by rw [aff_pt, Q.Ya, Q.Yb]; ring
  have Z₁ : Z (pt a b μ) = 0 := by rw [aff_pt, Q.Za, Q.Zb]; ring
  have X₂ : X (pt c d κ) = 0 := by rw [aff_pt, Q.Xc, Q.Xd]; ring
  have Y₂ : Y (pt c d κ) = 0 := by rw [aff_pt, Q.Yc, Q.Yd]; ring
  have Z₂ : Z (pt c d κ) = ν := by rw [aff_pt, Q.Zc, Q.Zd]; ring
  generalize pt a b μ = x₁ at *
  generalize pt c d κ = x₂ at *
  have ct : ∀ {u v w : Fin 3 → ℝ}, u ∈ convexHull ℝ {a, b, c, d, m} → v ∈ convexHull ℝ {a, b, c, d, m} →
      w ∈ convexHull ℝ {a, b, c, d, m} →
      (∀ z ∈ convexHull ℝ {u, v, w}, (z = a ∨ z = b ∨ z = c ∨ z = d) → z = u ∨ z = v) →
      Clean u v w S := fun hu hv hw H e he z hz hz' =>
    H z hz (clean e he z (hull_five hu hv hw hz) hz')
  have hcd : c ≠ d := by rintro rfl; have := Q.Yc.symm.trans Q.Yd; linarith
  -- the second strand is straight in the first two links
  have cl₂ : Clean c d x₂ S := ct c5c c5d k₂ fun z hz hz' => by
    have e := tri_const Q.Zc Q.Zd Z₂ hz
    rcases hz' with rfl | rfl | rfl | rfl
    · rw [Q.Za] at e; linarith
    · rw [Q.Zb] at e; linarith
    · exact Or.inl rfl
    · exact Or.inr rfl
  -- the second link
  obtain ⟨N, -, eN⟩ := exists_remove (S := insert (a, m) (insert (m, b) S)) (hB.trans (by
      ext e; simp only [mem_insert_iff]; tauto)) hcd (by
    refine Clean.insert (fun z hz hz' => ?_) (Clean.insert (fun z hz hz' => ?_) cl₂) <;>
    · have e1 := tri_const Q.Xc Q.Xd X₂ hz
      have e2 := tri_const Q.Zc Q.Zd Z₂ hz
      exfalso
      obtain ⟨β, b0, b1, rfl⟩ := aff_seg hz'
      rw [aff_pt] at e1 e2
      simp only [Q.Xa, Q.Xb, Q.Xm, Q.Za, Q.Zb, Q.Zm] at e1 e2
      nlinarith)
  exact ⟨N, eN.trans (by ext e; simp only [mem_insert_iff]; tauto)⟩

/-- The third link: both strands are made straight. -/
lemma Crossing.exists_smooth (h : Crossing a b c d m μ κ ν)
    (clean : ∀ e ∈ S, ∀ z ∈ convexHull ℝ {a, b, c, d, m}, z ∈ segment ℝ e.1 e.2 →
      z = a ∨ z = b ∨ z = c ∨ z = d)
    (hC : C.dedges = insert (a, pt c d κ) (insert (pt c d κ, d)
      (insert (c, pt a b μ) (insert (pt a b μ, b) S)))) :
    ∃ O : PolygonalLink ℝ (Fin 3 → ℝ), O.dedges = insert (a, d) (insert (c, b) S) := by
  obtain ⟨fX, fY, fZ, Q, -⟩ := h.exists_chart
  generalize affAt (pt a b μ) fX = X at Q
  generalize affAt (pt a b μ) fY = Y at Q
  generalize affAt (pt a b μ) fZ = Z at Q
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := h
  have k₁ : pt a b μ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5a c5b μ0.le μ1.le
  have k₂ : pt c d κ ∈ convexHull ℝ {a, b, c, d, m} := c5seg c5c c5d κ0.le κ1.le
  have X₁ : X (pt a b μ) = 0 := by rw [aff_pt, Q.Xa, Q.Xb]; ring
  have Y₁ : Y (pt a b μ) = 0 := by rw [aff_pt, Q.Ya, Q.Yb]; ring
  have Z₁ : Z (pt a b μ) = 0 := by rw [aff_pt, Q.Za, Q.Zb]; ring
  have X₂ : X (pt c d κ) = 0 := by rw [aff_pt, Q.Xc, Q.Xd]; ring
  have Y₂ : Y (pt c d κ) = 0 := by rw [aff_pt, Q.Yc, Q.Yd]; ring
  have Z₂ : Z (pt c d κ) = ν := by rw [aff_pt, Q.Zc, Q.Zd]; ring
  generalize pt a b μ = x₁ at *
  generalize pt c d κ = x₂ at *
  have ct : ∀ {u v w : Fin 3 → ℝ}, u ∈ convexHull ℝ {a, b, c, d, m} → v ∈ convexHull ℝ {a, b, c, d, m} →
      w ∈ convexHull ℝ {a, b, c, d, m} →
      (∀ z ∈ convexHull ℝ {u, v, w}, (z = a ∨ z = b ∨ z = c ∨ z = d) → z = u ∨ z = v) →
      Clean u v w S := fun hu hv hw H e he z hz hz' =>
    H z hz (clean e he z (hull_five hu hv hw hz) hz')
  have had : a ≠ d := by rintro rfl; have := Q.Xa.symm.trans Q.Xd; linarith
  have hcb : c ≠ b := by rintro rfl; have := Q.Xc.symm.trans Q.Xb; linarith
  -- the third link
  obtain ⟨F, hF⟩ : ∃ F : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ, ∀ z, F z = X z - Y z := ⟨X - Y, fun _ => rfl⟩
  have fa : F a < 0 := by rw [hF, Q.Xa, Q.Ya]; linarith
  have fd : F d < 0 := by rw [hF, Q.Xd, Q.Yd]; linarith
  have fb : 0 < F b := by rw [hF, Q.Xb, Q.Yb]; linarith
  have fc : 0 < F c := by rw [hF, Q.Xc, Q.Yc]; linarith
  have f₁ : F x₁ = 0 := by rw [hF, X₁, Y₁, sub_zero]
  have f₂ : F x₂ = 0 := by rw [hF, X₂, Y₂, sub_zero]
  have hne : x₁ ≠ x₂ := by rintro rfl; linarith
  have T : ∀ z ∈ convexHull ℝ {a, d, x₂}, F z ≤ 0 ∧ (0 ≤ F z → z = x₂) := fun z hz =>
    tri_top (f := F) (u := a) (v := x₂) (w := d) fa f₂ fd (by
      rwa [show ({a, x₂, d} : Set (Fin 3 → ℝ)) = {a, d, x₂} by
        ext; simp only [mem_insert_iff, mem_singleton_iff]; tauto])
  have T' : ∀ z ∈ convexHull ℝ {c, b, x₁}, 0 ≤ F z ∧ (F z ≤ 0 → z = x₁) := fun z hz =>
    tri_bot (f := F) (u := x₁) (v := c) (w := b) f₁ fc fb (by
      rwa [show ({x₁, c, b} : Set (Fin 3 → ℝ)) = {c, b, x₁} by
        ext; simp only [mem_insert_iff, mem_singleton_iff]; tauto])
  have key : ∀ {y z}, 0 < F y → z ∈ convexHull ℝ {a, d, x₂} → z ∈ segment ℝ y x₁ → False := by
    intro y z hy hz hz'
    have e1 := T z hz
    obtain ⟨β, b0, b1, rfl⟩ := aff_seg hz'
    rw [aff_pt, f₁] at e1
    have h1 : 0 ≤ (1 - β) * F y := mul_nonneg (by linarith) hy.le
    have h2 : (1 - β) * F y = 0 := by linarith [e1.1]
    have h3 : β = 1 := by linarith [(mul_eq_zero.1 h2).resolve_right hy.ne']
    have h4 := e1.2 (by linarith)
    rw [h3, pt_one] at h4
    exact hne h4
  obtain ⟨O₁, -, eO₁⟩ := exists_remove (S := insert (c, x₁) (insert (x₁, b) S)) hC had
    (Clean.insert (fun z hz hz' => (key fc hz hz').elim)
      (Clean.insert (fun z hz hz' => (key fb hz (by rwa [segment_symm] at hz')).elim)
        (ct c5a c5d k₂ fun z hz hz' => by
          rcases hz' with rfl | rfl | rfl | rfl
          · exact Or.inl rfl
          · linarith [(T _ hz).1]
          · linarith [(T _ hz).1]
          · exact Or.inr rfl)))
  obtain ⟨O, -, eO⟩ := exists_remove (S := insert (a, d) S) (eO₁.trans (by
      ext e; simp only [mem_insert_iff]; tauto)) hcb
    (Clean.insert (fun z hz hz' => by
        exfalso
        obtain ⟨β, b0, b1, rfl⟩ := aff_seg hz'
        have e1 := (T' _ hz).1
        rw [aff_pt] at e1
        rcases b0.eq_or_lt with rfl | b0
        · linarith
        · nlinarith [mul_pos b0 (neg_pos.2 fd), mul_nonneg (sub_nonneg.2 b1) (neg_pos.2 fa).le])
      (ct c5c c5b k₁ fun z hz hz' => by
        rcases hz' with rfl | rfl | rfl | rfl
        · linarith [(T' _ hz).1]
        · exact Or.inr rfl
        · exact Or.inl rfl
        · linarith [(T' _ hz).1]))
  exact ⟨O, eO.trans (by ext e; simp only [mem_insert_iff]; tauto)⟩

/-- **Three links that are joined in three ways at the crossing points form a skein triple.** -/
theorem Crossing.exists_triple (h : Crossing a b c d m μ κ ν)
    (clean : ∀ e ∈ S, ∀ z ∈ convexHull ℝ {a, b, c, d, m}, z ∈ segment ℝ e.1 e.2 →
      z = a ∨ z = b ∨ z = c ∨ z = d)
    (hA : A.dedges = insert (a, pt a b μ) (insert (pt a b μ, b)
      (insert (c, pt c d κ) (insert (pt c d κ, d) S))))
    (hB : B.dedges = insert (a, m) (insert (m, b) (insert (c, pt c d κ) (insert (pt c d κ, d) S))))
    (hC : C.dedges = insert (a, pt c d κ) (insert (pt c d κ, d)
      (insert (c, pt a b μ) (insert (pt a b μ, b) S)))) :
    ∃ P N O, SkeinAt S a b c d m μ κ ν P N O := by
  obtain ⟨P, hP⟩ := h.exists_pass clean hA
  obtain ⟨N, hN⟩ := h.exists_other clean hB
  obtain ⟨O, hO⟩ := h.exists_smooth clean hC
  exact ⟨P, N, O, h, clean, hP, hN, hO⟩

end QOU.MathlibExt.PL
