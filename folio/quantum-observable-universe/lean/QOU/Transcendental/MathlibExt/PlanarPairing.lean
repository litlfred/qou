import MathlibExt.Electrical.ElectricalPlanar
import QOU.Transcendental.MathlibExt.HalfPlaneCrossing

/-!
# Disjoint paths in a planar network do not interlace

Let a network be drawn in the closed upper half plane, let `S` be a set of edges, and let `f` be a map
of the vertices that is constant on the edges of `S` and joins every vertex `x` to `f x` by edges of
`S`. Then the classes of `f` do not cross on the boundary line.

Proof. The vertices with value `r` and the edges of `S` between them form a set in the plane in which
every such vertex is joined to `r`. The sets for different `r` are disjoint. Two paths with interlaced
ends meet (`SquareLog.exists_eq_of_interlaced`).

Archimedean step: T3 `MathlibExt.Electrical.Response.Drawing.not_interlaced`.
-/

namespace MathlibExt.Electrical.Response.Drawing

open Set unitInterval

/-- **Disjoint parts of a planar network do not interlace.** -/
theorem not_interlaced {K V E : Type*} {n : ℕ} {N : Net K (Fin (n + 1)) V E} (D : Drawing N)
    {S : Set E} {f : V → V} (hS1 : ∀ e ∈ S, f (N.src e) = f (N.tgt e))
    (hS2 : ∀ x, Relation.EqvGen (fun x y => ∃ e ∈ S, N.src e = x ∧ N.tgt e = y) x (f x))
    {a b c d : Fin (n + 1)} (hab : a < b) (hbc : b < c) (hcd : c < d)
    (h1 : f (N.bd a) = f (N.bd c)) (h2 : f (N.bd b) = f (N.bd d)) : f (N.bd a) = f (N.bd b) := by
  by_contra hne
  let P : V → Set (ℝ × ℝ) := fun r => {z | (∃ y, f y = r ∧ D.pos y = z) ∨
    ∃ e ∈ S, ∃ s ∈ Ioo (0 : I) 1, f (N.src e) = r ∧ D.arc e s = z}
  have hS : ∀ r, ∀ z ∈ P r, 0 ≤ z.2 := by
    rintro r z (⟨y, -, rfl⟩ | ⟨e, _, s, hs, -, rfl⟩)
    · exact D.pos_nonneg y
    · exact (D.arc_interior e s hs).le
  have hdis : ∀ r r', r ≠ r' → ∀ z ∈ P r, z ∉ P r' := by
    rintro r r' hr z (⟨y, hy, rfl⟩ | ⟨e, _, s, hs, he, rfl⟩) (⟨y', hy', h⟩ | ⟨e', _, s', hs', he', h⟩)
    · exact hr (by rw [← hy, ← hy', D.pos_injective h])
    · exact D.arc_ne_pos e' y s' hs' h
    · exact D.arc_ne_pos e y' s hs h.symm
    · by_cases hee : e = e'
      · subst hee; exact hr (by rw [← he, ← he'])
      · exact D.arc_disjoint e e' hee s hs s' hs' h.symm
  have hedge : ∀ x y, Relation.EqvGen (fun x y => ∃ e ∈ S, N.src e = x ∧ N.tgt e = y) x y →
      f x = f y ∧ JoinedIn (P (f x)) (D.pos x) (D.pos y) := by
    intro x y h
    induction h with
    | rel x y h =>
      obtain ⟨e, he, rfl, rfl⟩ := h
      refine ⟨hS1 e he, ⟨⟨D.arc e, D.arc_zero e, D.arc_one e⟩, fun s => ?_⟩⟩
      change D.arc e s ∈ _
      by_cases h0 : s = 0
      · rw [h0, D.arc_zero]; exact Or.inl ⟨_, rfl, rfl⟩
      by_cases h1 : s = 1
      · rw [h1, D.arc_one]; exact Or.inl ⟨_, (hS1 e he).symm, rfl⟩
      · exact Or.inr ⟨e, he, s, ⟨unitInterval.pos_iff_ne_zero.mpr h0,
          unitInterval.lt_one_iff_ne_one.mpr h1⟩, rfl, rfl⟩
    | refl x => exact ⟨rfl, JoinedIn.refl (Or.inl ⟨x, rfl, rfl⟩)⟩
    | symm x y _ ih => exact ⟨ih.1.symm, ih.1 ▸ ih.2.symm⟩
    | trans x y z _ _ ih1 ih2 => exact ⟨ih1.1.trans ih2.1, ih1.2.trans (ih1.1 ▸ ih2.2)⟩
  have hjoin : ∀ x, JoinedIn (P (f x)) (D.pos x) (D.pos (f x)) := fun x => (hedge _ _ (hS2 x)).2
  have hac : JoinedIn (P (f (N.bd a))) (D.pos (N.bd a)) (D.pos (N.bd c)) := by
    have := (hjoin (N.bd c)).symm
    rw [← h1] at this
    exact (hjoin (N.bd a)).trans this
  have hbd : JoinedIn (P (f (N.bd b))) (D.pos (N.bd b)) (D.pos (N.bd d)) := by
    have := (hjoin (N.bd d)).symm
    rw [← h2] at this
    exact (hjoin (N.bd b)).trans this
  obtain ⟨γ, hγ⟩ := hac
  obtain ⟨δ, hδ⟩ := hbd
  obtain ⟨s, t, h⟩ := SquareLog.exists_eq_of_interlaced γ.continuous δ.continuous
    (fun s => hS _ _ (hγ s)) (fun t => hS _ _ (hδ t))
    (a := (a : ℕ)) (b := (b : ℕ)) (c := (c : ℕ)) (d := (d : ℕ)) (by exact_mod_cast hab)
    (by exact_mod_cast hbc) (by exact_mod_cast hcd) (γ.source.trans (D.pos_bd a))
    (γ.target.trans (D.pos_bd c)) (δ.source.trans (D.pos_bd b)) (δ.target.trans (D.pos_bd d))
  exact hdis _ _ hne _ (hγ s) (h ▸ hδ t)

end MathlibExt.Electrical.Response.Drawing
