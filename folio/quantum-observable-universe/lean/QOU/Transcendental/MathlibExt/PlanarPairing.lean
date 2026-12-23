import MathlibExt.Electrical.AllMinors
import MathlibExt.Electrical.ElectricalPlanar
import QOU.Transcendental.MathlibExt.HalfPlaneCrossing

/-!
# Disjoint paths in a planar network do not interlace

Let a network be drawn in the closed upper half plane, and let `f` be a map of its vertices that leads
every vertex along edges to a set `A`. If `f` leads two boundary vertices to different elements of `A`
that are boundary vertices, the two pairs of ends are not interlaced on the boundary line.

Proof. The vertices and edges that `f` leads to `r` form a set in the plane in which every such vertex
is joined to `r`. The sets for different `r` are disjoint. Two paths with interlaced ends meet
(`SquareLog.exists_eq_of_interlaced`).

Archimedean step: T3 `MathlibExt.Electrical.Response.Drawing.not_interlaced`.
-/

namespace MathlibExt.Electrical.Response.Drawing

open AllMinors Set unitInterval

/-- **Disjoint paths in a planar network do not interlace.** The ends of the first path are `a`, `c`
and those of the second are `b`, `d`, each in either direction. -/
theorem not_interlaced {K V E : Type*} [Fintype V] [DecidableEq V] {n : ℕ}
    {N : Net K (Fin (n + 1)) V E} (D : Drawing N) {A : Finset V} {f : V → V} (hf : Leads A f)
    (hadj : ∀ x ∉ A, ∃ e, (N.src e = x ∧ N.tgt e = f x) ∨ (N.src e = f x ∧ N.tgt e = x))
    {a b c d : Fin (n + 1)} (hab : a < b) (hbc : b < c) (hcd : c < d)
    (h1 : root f (N.bd a) = root f (N.bd c)) (h2 : root f (N.bd b) = root f (N.bd d)) :
    root f (N.bd a) = root f (N.bd b) := by
  by_contra hne
  let S : V → Set (ℝ × ℝ) := fun r => {z | (∃ y, root f y = r ∧ D.pos y = z) ∨
    ∃ e, ∃ s ∈ Ioo (0 : I) 1, root f (N.src e) = r ∧ D.arc e s = z}
  have hS : ∀ r, ∀ z ∈ S r, 0 ≤ z.2 := by
    rintro r z (⟨y, -, rfl⟩ | ⟨e, s, hs, -, rfl⟩)
    · exact D.pos_nonneg y
    · exact (D.arc_interior e s hs).le
  have hdis : ∀ r r', r ≠ r' → ∀ z ∈ S r, z ∉ S r' := by
    rintro r r' hr z (⟨y, hy, rfl⟩ | ⟨e, s, hs, he, rfl⟩) (⟨y', hy', h⟩ | ⟨e', s', hs', he', h⟩)
    · exact hr (by rw [← hy, ← hy', D.pos_injective h])
    · exact D.arc_ne_pos e' y s' hs' h
    · exact D.arc_ne_pos e y' s hs h.symm
    · by_cases hee : e = e'
      · subst hee; exact hr (by rw [← he, ← he'])
      · exact D.arc_disjoint e e' hee s hs s' hs' h.symm
  have hjoin : ∀ x, JoinedIn (S (root f x)) (D.pos x) (D.pos (root f x)) := by
    refine hf.induction (fun x hx => ?_) fun x hx ih => ?_
    · rw [hf.root_of_mem hx]
      exact JoinedIn.refl (Or.inl ⟨x, hf.root_of_mem hx, rfl⟩)
    · rw [hf.root_step] at ih
      refine JoinedIn.trans ?_ ih
      obtain ⟨e, he⟩ := hadj x hx
      have hsrc : root f (N.src e) = root f x := by
        rcases he with he | he
        · rw [he.1]
        · rw [he.1, hf.root_step]
      have harc : JoinedIn (S (root f x)) (D.pos (N.src e)) (D.pos (N.tgt e)) := by
        refine ⟨⟨D.arc e, D.arc_zero e, D.arc_one e⟩, fun s => ?_⟩
        change D.arc e s ∈ _
        by_cases h0 : s = 0
        · rw [h0, D.arc_zero]; exact Or.inl ⟨_, hsrc, rfl⟩
        by_cases h1 : s = 1
        · rw [h1, D.arc_one]
          refine Or.inl ⟨_, ?_, rfl⟩
          rcases he with he | he
          · rw [he.2, hf.root_step]
          · rw [he.2]
        · exact Or.inr ⟨e, s, ⟨unitInterval.pos_iff_ne_zero.mpr h0,
            unitInterval.lt_one_iff_ne_one.mpr h1⟩, hsrc, rfl⟩
      rcases he with he | he
      · rw [he.1, he.2] at harc; exact harc
      · rw [he.1, he.2] at harc; exact harc.symm
  have hac : JoinedIn (S (root f (N.bd a))) (D.pos (N.bd a)) (D.pos (N.bd c)) := by
    have := (hjoin (N.bd c)).symm
    rw [← h1] at this
    exact (hjoin (N.bd a)).trans this
  have hbd : JoinedIn (S (root f (N.bd b))) (D.pos (N.bd b)) (D.pos (N.bd d)) := by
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
