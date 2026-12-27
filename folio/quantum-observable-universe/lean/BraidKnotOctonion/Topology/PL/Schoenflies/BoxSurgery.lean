/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.StarBox

set_option autoImplicit false

/-!
# Replacing the star of a vertex by a part of a box

`exists_box_surgery` : a triangulated sphere meets a convex body around `v` in a disc that is the cone over its boundary. Then this disc
can be replaced by a disc in the boundary of the body, and the old sphere is standard if the new one is.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {ι : Type} [Fintype ι] {θ : ι → (Fin 3 → ℝ) →ₗ[ℝ] ℝ}

lemma gauge₁_sub_continuousAt (v x : Fin 3 → ℝ) : ContinuousAt (fun x => gauge₁ θ (x - v)) x :=
  ContinuousAt.comp (f := fun x => x - v) (gauge₁_continuousAt (θ := θ) (x - v)) (by fun_prop)

/-- A connected set on which the gauge is not `ε` is inside or outside of the body. -/
lemma gauge₁_side {v : Fin 3 → ℝ} {ε : ℝ} {Z : Set (Fin 3 → ℝ)} (hZ : IsPreconnected Z) (h : ∀ x ∈ Z, gauge₁ θ (x - v) ≠ ε) :
    (∀ x ∈ Z, gauge₁ θ (x - v) < ε) ∨ ∀ x ∈ Z, ε < gauge₁ θ (x - v) := by
  have hc : ContinuousOn (fun x => gauge₁ θ (x - v)) Z := fun x _ => (gauge₁_sub_continuousAt v x).continuousWithinAt
  by_contra hn
  push_neg at hn
  obtain ⟨⟨x, hx, h1⟩, y, hy, h2⟩ := hn
  obtain ⟨z, hz, e⟩ := hZ.intermediate_value hy hx hc ⟨h2, h1⟩
  exact h z hz e

theorem exists_box_surgery {S S₀ : Type} [Fintype S] [DecidableEq S] [Fintype S₀] [DecidableEq S₀] (hb : BoundedBody θ) {v : Fin 3 → ℝ} {ε : ℝ}
    (hε : 0 < ε) {M : Triangles S₀} (hM : M.TriSphere) (hMa : ∀ x, x ∈ area ℝ M.P univ ↔ gauge₁ θ (x - v) = ε)
    {Q : Triangles S} (hQ : Q.TriSphere) (hv : v ∈ area ℝ Q.P univ) {T : Type} [Fintype T] [DecidableEq T] {Δ : Triangles T}
    (hΔ : Δ.TriDisc) (h1 : area ℝ Δ.P univ = {x ∈ area ℝ Q.P univ | gauge₁ θ (x - v) ≤ ε})
    (h2 : edgeUnion ℝ (bd Δ.P univ) = {x ∈ area ℝ Q.P univ | gauge₁ θ (x - v) = ε})
    (h3 : area ℝ Δ.P univ = coneOver v (edgeUnion ℝ (bd Δ.P univ))) (hout : ∃ x ∈ area ℝ Q.P univ, ε < gauge₁ θ (x - v)) :
    ∃ (S' : Type) (_ : Fintype S') (_ : DecidableEq S') (Q' : Triangles S') (D D' : Set (Fin 3 → ℝ)), Q'.TriSphere ∧
      area ℝ Q'.P univ = {x ∈ area ℝ Q.P univ | ε < gauge₁ θ (x - v)} ∪ D ∧
      IsTriDisc D {x ∈ area ℝ Q.P univ | gauge₁ θ (x - v) = ε} ∧ IsTriDisc D' {x ∈ area ℝ Q.P univ | gauge₁ θ (x - v) = ε} ∧
      (∀ x, x ∈ D ∪ D' ↔ gauge₁ θ (x - v) = ε) ∧ D ∩ D' ⊆ {x ∈ area ℝ Q.P univ | gauge₁ θ (x - v) = ε} ∧
      ∀ b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ), IsStandard b (area ℝ Q'.P univ) → IsStandard b (area ℝ Q.P univ) := by
  set A := area ℝ Q.P univ with hA
  set J : Set (Fin 3 → ℝ) := {x ∈ A | gauge₁ θ (x - v) = ε} with hJ
  obtain ⟨S₁, S₂, -, -, _, _, _, _, -, -, -, -, X, Y, -, -, c1, c2, -, -, c5, c6, c7, c8, -⟩ := hM.exists_cut_disc hΔ
    (by rw [h2]; exact fun x hx => (hMa x).2 hx.2) (by rw [h2, h1]; exact fun x hx => ⟨hx.2.1, (hMa x).1 hx.1⟩)
  rw [h2] at c6 c7 c8
  have hXY : ∀ x, x ∈ area ℝ X.P univ ∪ area ℝ Y.P univ ↔ gauge₁ θ (x - v) = ε := fun x => by rw [c5]; exact hMa x
  obtain ⟨S₃, S₄, S₅, S₆, _, _, _, _, _, _, _, _, X₁, Y₁, Q₁, Q₂, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, -⟩ := hQ.exists_cut_disc c1
    (by rw [c7]; exact fun x hx => hx.1) (by rw [c7]; exact fun x hx => ⟨hx.1, (hXY x).1 (Or.inl hx.2)⟩)
  rw [c7] at d6 d7 d8
  -- the two parts of the sphere
  have key : ∀ {S₃ S₄ S₆ : Type} [Fintype S₃] [DecidableEq S₃] [Fintype S₄] [DecidableEq S₄] [Fintype S₆] [DecidableEq S₆] {X₁ : Triangles S₃}
      {Y₁ : Triangles S₄} {Q₂ : Triangles S₆}, X₁.TriDisc → Y₁.TriDisc → Q₂.TriSphere → area ℝ X₁.P univ ∪ area ℝ Y₁.P univ = A →
      edgeUnion ℝ (bd X₁.P univ) = J → edgeUnion ℝ (bd Y₁.P univ) = J → area ℝ Q₂.P univ = area ℝ Y₁.P univ ∪ area ℝ X.P univ →
      v ∈ area ℝ X₁.P univ → ∃ (S' : Type) (_ : Fintype S') (_ : DecidableEq S') (Q' : Triangles S') (D D' : Set (Fin 3 → ℝ)), Q'.TriSphere ∧
      area ℝ Q'.P univ = {x ∈ A | ε < gauge₁ θ (x - v)} ∪ D ∧
      IsTriDisc D J ∧ IsTriDisc D' J ∧ (∀ x, x ∈ D ∪ D' ↔ gauge₁ θ (x - v) = ε) ∧ D ∩ D' ⊆ J ∧
      ∀ b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ), IsStandard b (area ℝ Q'.P univ) → IsStandard b A := by
    intro S₃ S₄ S₆ _ _ _ _ _ _ X₁ Y₁ Q₂ d1 d2 d4 d5 d7 d8 d10 hvX
    have tX : IsTriDisc (area ℝ X₁.P univ) J := ⟨_, _, _, X₁, d1, rfl, d7⟩
    have tY : IsTriDisc (area ℝ Y₁.P univ) J := ⟨_, _, _, Y₁, d2, rfl, d8⟩
    have hvJ : v ∉ J := fun h => by
      have := h.2
      rw [sub_self, gauge₁_zero] at this; exact hε.ne this
    have sX : ∀ x ∈ area ℝ X₁.P univ \ J, gauge₁ θ (x - v) < ε := by
      refine (gauge₁_side tX.isPreconnected_inside fun x hx h => hx.2 ⟨d5 ▸ Or.inl hx.1, h⟩).resolve_right fun h => ?_
      have := h v ⟨hvX, hvJ⟩
      rw [sub_self, gauge₁_zero] at this; exact lt_asymm hε this
    have sY : ∀ x ∈ area ℝ Y₁.P univ \ J, ε < gauge₁ θ (x - v) := by
      refine (gauge₁_side tY.isPreconnected_inside fun x hx h => hx.2 ⟨d5 ▸ Or.inr hx.1, h⟩).resolve_left fun h => ?_
      obtain ⟨x, hx, hxε⟩ := hout
      rw [← d5] at hx
      have hxJ : x ∉ J := fun h => hxε.ne' h.2
      rcases hx with hx | hx
      · exact lt_asymm hxε (sX x ⟨hx, hxJ⟩)
      · exact lt_asymm hxε (h x ⟨hx, hxJ⟩)
    have eX : area ℝ X₁.P univ = area ℝ Δ.P univ := by
      rw [h1]
      ext x
      constructor
      · intro hx
        refine ⟨d5 ▸ Or.inl hx, ?_⟩
        by_cases hxJ : x ∈ J
        · exact hxJ.2.le
        · exact (sX x ⟨hx, hxJ⟩).le
      · rintro ⟨hx, hxε⟩
        by_cases hxJ : x ∈ J
        · exact tX.bd_subset hxJ
        · rw [← d5] at hx
          exact hx.resolve_right fun h => absurd (sY x ⟨h, hxJ⟩) (not_lt.2 hxε)
    have eY : ∀ x, x ∈ area ℝ Y₁.P univ ↔ (x ∈ A ∧ ε < gauge₁ θ (x - v)) ∨ x ∈ J := fun x => by
      constructor
      · intro hx
        by_cases hxJ : x ∈ J
        · exact Or.inr hxJ
        · exact Or.inl ⟨d5 ▸ Or.inr hx, sY x ⟨hx, hxJ⟩⟩
      · rintro (⟨hx, hxε⟩ | hx)
        · rw [← d5] at hx
          exact hx.resolve_left fun h => absurd (sX x ⟨h, fun h => hxε.ne' h.2⟩) (not_lt.2 hxε.le)
        · exact tY.bd_subset hx
    have tD : IsTriDisc (area ℝ X.P univ) J := ⟨_, _, _, X, c1, rfl, c7⟩
    refine ⟨S₆, inferInstance, inferInstance, Q₂, area ℝ X.P univ, area ℝ Y.P univ, d4, ?_, tD, ⟨_, _, _, Y, c2, rfl, c8⟩,
      hXY, c6, fun b hs => ?_⟩
    · rw [d10]
      ext x
      constructor
      · rintro (h | h)
        · rcases (eY x).1 h with h | h
          exacts [Or.inl h, Or.inr (tD.bd_subset h)]
        · exact Or.inr h
      · rintro (h | h)
        exacts [Or.inl ((eY x).2 (Or.inl h)), Or.inr h]
    · have hcone : IsStandard b (area ℝ X₁.P univ ∪ area ℝ X.P univ) := by
        rw [eX, h3, h2]
        exact isStandard_cone (n := 1) (φ := θ) (r := fun _ => ε) (fun _ => hε) hb (by have := c1.isBallPair; rwa [c7] at this)
          (by have := c2.isBallPair; rwa [c8] at this) c6 fun x => by rw [mem_gaugeSphere_const hε]; exact hXY x
      have := IsStandard.surgery (b := b) (X := area ℝ X₁.P univ) (Y := area ℝ Y₁.P univ) (D := area ℝ X.P univ) (C := J)
        (by have := d1.isBallPair; rwa [d7] at this) (by have := d2.isBallPair; rwa [d8] at this)
        (by have := c1.isBallPair; rwa [c7] at this)
        (fun x hx => by
          by_contra hxJ
          exact lt_asymm (sX x ⟨hx.1, hxJ⟩) (sY x ⟨hx.2, hxJ⟩))
        (fun x hx => ⟨d5 ▸ Or.inl hx.1, (hXY x).1 (Or.inl hx.2)⟩)
        (fun x hx => ⟨d5 ▸ Or.inr hx.1, (hXY x).1 (Or.inl hx.2)⟩) hcone (d10 ▸ hs)
      rwa [d5] at this
  have hv' := hv
  rw [hA, ← d5] at hv'
  rcases hv' with h | h
  · exact key d1 d2 d4 d5 d7 d8 d10 h
  · exact key d2 d1 d3 (by rw [Set.union_comm]; exact d5) d8 d7 d9 h

end QOU.MathlibExt.PL
