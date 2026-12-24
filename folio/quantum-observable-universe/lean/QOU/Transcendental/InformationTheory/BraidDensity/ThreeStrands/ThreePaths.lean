import QOU.Transcendental.InformationTheory.BraidDensity.ThreeStrands.ExistsOffdiagonalTangent

/-!
# three paths

**The two paths with three steps to the vertex `1`** on the linear graph, and the two generators
in this basis: the first is diagonal and the second has rank one.

One step of `ThreeStrands.lean`.

Archimedean step: T3 `three_paths`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Braid

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- **The two paths with three steps to the vertex `1`** on the linear graph, and the two
generators in this basis: the first is diagonal and the second has rank one. -/
theorem three_paths {m : ℕ} (hm : 3 ≤ m) (D : Data ℂ (Fin m))
    (hA : ∀ a b : Fin m, D.A a b ↔ a.val + 1 = b.val ∨ b.val + 1 = a.val) (h0 : D.base.val = 0)
    {v0 v1 v2 : Fin m} (hv0 : v0 = ⟨0, by omega⟩) (hv1 : v1 = ⟨1, by omega⟩)
    (hv2 : v2 = ⟨2, by omega⟩) (h01 : D.A v0 v1) (h10 : D.A v1 v0) (h21 : D.A v2 v1)
    (h12 : D.A v1 v2) (r : P D 1 v1) {p q : P D 3 v1} (hp : p = st D h01 (st D h10 r))
    (hq : q = st D h21 (st D h12 r)) :
    p ≠ q ∧ (∀ u, u = p ∨ u = q) ∧
    (∀ w, last 1 v1 w p = (D.ν v0 * D.ν' v1) *
      ((D.ν v0 * D.ν' v1) * w p + (D.ν v2 * D.ν' v1) * w q)) ∧
    (∀ w, last 1 v1 w q = (D.ν v2 * D.ν' v1) *
      ((D.ν v0 * D.ν' v1) * w p + (D.ν v2 * D.ν' v1) * w q)) ∧
    (∀ w, gen 2 0 v1 w p = D.δ * w p) ∧ (∀ w, gen 2 0 v1 w q = 0) := by
  obtain ⟨s, hs⟩ : ∃ s : P D 0 v0, r = st D h01 s := by
    induction r using P.cases with | _ x hx t =>
    have := t.2
    obtain rfl : v0 = x := Fin.ext (by rw [this, h0, hv0])
    exact ⟨t, rfl⟩
  have hpq : p ≠ q := by
    rw [hp, hq]; exact st_ne _ _ (by simp [hv0, hv2]) _ _
  have hall : ∀ u : P D 3 v1, u = p ∨ u = q := by
    intro u
    induction u using P.cases with | _ x hx u =>
    induction u using P.cases with | _ y hy t =>
    have e1 := (hA _ _).1 hx
    have e2 := end_le hA h0 t
    have e3 := (hA _ _).1 hy
    obtain rfl : v1 = y := Fin.ext (by simp only [hv1] at e1 ⊢; omega)
    obtain rfl : t = r := subsingleton_P hA h0 1 v1 (by rw [hv1]) _ _
    have : x = v0 ∨ x = v2 := by
      rcases e1 with e1 | e1
      · exact Or.inl (Fin.ext (by simp only [hv1, hv0] at e1 ⊢; omega))
      · exact Or.inr (Fin.ext (by simp only [hv1, hv2] at e1 ⊢; omega))
    rcases this with rfl | rfl
    · exact Or.inl hp.symm
    · exact Or.inr hq.symm
  -- the last generator in the two paths
  have hnb : ∀ w : P D 3 v1 → ℂ, nb w r = D.ν v0 * w p + D.ν v2 * w q := by
    intro w
    rw [hp, hq, nb, Fintype.sum_eq_add (⟨v0, h01⟩ : {x // D.A x v1}) ⟨v2, h21⟩ (by simp [hv0, hv2])]
    rintro ⟨x, hx⟩ ⟨hx1, hx2⟩
    exfalso
    rcases (hA _ _).1 hx with e1 | e1
    · exact hx1 (Subtype.ext (Fin.ext (by simp only [hv1, hv0] at e1 ⊢; omega)))
    · exact hx2 (Subtype.ext (Fin.ext (by simp only [hv1, hv2] at e1 ⊢; omega)))
  have hLp : ∀ w, last 1 v1 w p = (D.ν v0 * D.ν' v1) *
      ((D.ν v0 * D.ν' v1) * w p + (D.ν v2 * D.ν' v1) * w q) := fun w => by
    rw [hp, last_apply]; show _ * nb w r = _; rw [hnb, ← hp]; ring
  have hLq : ∀ w, last 1 v1 w q = (D.ν v2 * D.ν' v1) *
      ((D.ν v0 * D.ν' v1) * w p + (D.ν v2 * D.ν' v1) * w q) := fun w => by
    rw [hq, last_apply]; show _ * nb w r = _; rw [hnb, ← hq]; ring
  -- the first generator is diagonal
  have eig0 : D.ν v1 ^ 2 = D.δ * D.ν v0 ^ 2 := by
    rw [← D.eig v0, sum_eq_single (⟨v1, h10⟩ : {x // D.A x v0})]
    · rintro ⟨x, hx⟩ - hne
      exact absurd (Subtype.ext (Fin.ext (by
        have := (hA _ _).1 hx; simp only [hv1, hv0] at this ⊢; omega))) hne
    · simp
  have hFp : ∀ w, gen 2 0 v1 w p = D.δ * w p := fun w => by
    show ext 2 (gen 1 0) v1 w p = _
    rw [hp, ext_apply, hs]
    show last 0 v0 _ (st _ h10 (st _ h01 s)) = _
    rw [last_apply, sum_eq_single (⟨v1, h10⟩ : {x // D.A x v0})]
    · have hp' : p = st D h01 (st D h10 (st D h01 s)) := by rw [hp, hs]
      show D.ν v1 * D.ν' v0 ^ 2 * (D.ν v1 * w _) = D.δ * w (st D h01 (st D h10 (st D h01 s)))
      rw [← hp']
      linear_combination (w p * D.ν' v0 ^ 2) * eig0 +
        (D.δ * w p * (D.ν v0 * D.ν' v0 + 1)) * D.inv v0
    · rintro ⟨x, hx⟩ - hne
      exact absurd (Subtype.ext (Fin.ext (by
        have := (hA _ _).1 hx; simp only [hv1, hv0] at this ⊢; omega))) hne
    · simp
  have hFq : ∀ w, gen 2 0 v1 w q = 0 := fun w => by
    show ext 2 (gen 1 0) v1 w q = _
    rw [hq, ext_apply, hs]
    exact last_apply_ne (by simp [hv0, hv2]) h12 h01 s _
  exact ⟨hpq, hall, hLp, hLq, hFp, hFq⟩

end Braid

end QOU.PathTower
