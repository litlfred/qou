import QOU.Transcendental.MathlibExt.HalfPlaneCrossing

/-!
# Disjoint systems of arcs in the half plane do not interlace

Let a graph be drawn in the closed upper half plane: the vertices are points, the edges are continuous
arcs that meet each other and the vertices only at their ends. Let `S` be a set of edges, and let `f` be a
map of the vertices that is constant on the edges of `S` and joins every vertex `x` to `f x` by edges of
`S`. Then the classes of `f` do not cross on the boundary line.

Proof. The vertices with value `r` and the edges of `S` between them form a set in the plane in which
every such vertex is joined to `r`. The sets for different `r` are disjoint. Two paths with interlaced
ends meet (`SquareLog.exists_eq_of_interlaced`).

Archimedean step: T3 `MathlibExt.Electrical.eq_of_interlaced_arcs`.
-/

namespace MathlibExt.Electrical

open Set unitInterval

/-- **Disjoint parts of a graph in the half plane do not interlace.** -/
theorem eq_of_interlaced_arcs {V E : Type*} {src tgt : E → V} {pos : V → ℝ × ℝ} {arc : E → I → ℝ × ℝ}
    (harc : ∀ e, Continuous (arc e)) (pos_injective : Function.Injective pos)
    (pos_nonneg : ∀ v, 0 ≤ (pos v).2) (arc_zero : ∀ e, arc e 0 = pos (src e))
    (arc_one : ∀ e, arc e 1 = pos (tgt e)) (arc_nonneg : ∀ e, ∀ s ∈ Ioo (0 : I) 1, 0 ≤ (arc e s).2)
    (arc_ne_pos : ∀ e v, ∀ s ∈ Ioo (0 : I) 1, arc e s ≠ pos v)
    (arc_disjoint : ∀ e e', e ≠ e' → ∀ s ∈ Ioo (0 : I) 1, ∀ s' ∈ Ioo (0 : I) 1, arc e s ≠ arc e' s')
    {S : Set E} {f : V → V} (hS1 : ∀ e ∈ S, f (src e) = f (tgt e))
    (hS2 : ∀ x, Relation.EqvGen (fun x y => ∃ e ∈ S, src e = x ∧ tgt e = y) x (f x))
    {v₁ v₂ v₃ v₄ : V} {a b c d : ℝ} (hab : a < b) (hbc : b < c) (hcd : c < d) (ha : pos v₁ = (a, 0))
    (hb : pos v₂ = (b, 0)) (hc : pos v₃ = (c, 0)) (hd : pos v₄ = (d, 0)) (h1 : f v₁ = f v₃)
    (h2 : f v₂ = f v₄) : f v₁ = f v₂ := by
  by_contra hne
  let P : V → Set (ℝ × ℝ) := fun r => {z | (∃ y, f y = r ∧ pos y = z) ∨
    ∃ e ∈ S, ∃ s ∈ Ioo (0 : I) 1, f (src e) = r ∧ arc e s = z}
  have hS : ∀ r, ∀ z ∈ P r, 0 ≤ z.2 := by
    rintro r z (⟨y, -, rfl⟩ | ⟨e, _, s, hs, -, rfl⟩)
    · exact pos_nonneg y
    · exact arc_nonneg e s hs
  have hdis : ∀ r r', r ≠ r' → ∀ z ∈ P r, z ∉ P r' := by
    rintro r r' hr z (⟨y, hy, rfl⟩ | ⟨e, _, s, hs, he, rfl⟩) (⟨y', hy', h⟩ | ⟨e', _, s', hs', he', h⟩)
    · exact hr (by rw [← hy, ← hy', pos_injective h])
    · exact arc_ne_pos e' y s' hs' h
    · exact arc_ne_pos e y' s hs h.symm
    · by_cases hee : e = e'
      · subst hee; exact hr (by rw [← he, ← he'])
      · exact arc_disjoint e e' hee s hs s' hs' h.symm
  have hedge : ∀ x y, Relation.EqvGen (fun x y => ∃ e ∈ S, src e = x ∧ tgt e = y) x y →
      f x = f y ∧ JoinedIn (P (f x)) (pos x) (pos y) := by
    intro x y h
    induction h with
    | rel x y h =>
      obtain ⟨e, he, rfl, rfl⟩ := h
      refine ⟨hS1 e he, ⟨⟨⟨arc e, harc e⟩, arc_zero e, arc_one e⟩, fun s => ?_⟩⟩
      change arc e s ∈ _
      by_cases h0 : s = 0
      · rw [h0, arc_zero]; exact Or.inl ⟨_, rfl, rfl⟩
      by_cases h1 : s = 1
      · rw [h1, arc_one]; exact Or.inl ⟨_, (hS1 e he).symm, rfl⟩
      · exact Or.inr ⟨e, he, s, ⟨unitInterval.pos_iff_ne_zero.mpr h0,
          unitInterval.lt_one_iff_ne_one.mpr h1⟩, rfl, rfl⟩
    | refl x => exact ⟨rfl, JoinedIn.refl (Or.inl ⟨x, rfl, rfl⟩)⟩
    | symm x y _ ih => exact ⟨ih.1.symm, ih.1 ▸ ih.2.symm⟩
    | trans x y z _ _ ih1 ih2 => exact ⟨ih1.1.trans ih2.1, ih1.2.trans (ih1.1 ▸ ih2.2)⟩
  have hjoin : ∀ x, JoinedIn (P (f x)) (pos x) (pos (f x)) := fun x => (hedge _ _ (hS2 x)).2
  have hac : JoinedIn (P (f v₁)) (pos v₁) (pos v₃) := by
    have := (hjoin v₃).symm
    rw [← h1] at this
    exact (hjoin v₁).trans this
  have hbd : JoinedIn (P (f v₂)) (pos v₂) (pos v₄) := by
    have := (hjoin v₄).symm
    rw [← h2] at this
    exact (hjoin v₂).trans this
  obtain ⟨γ, hγ⟩ := hac
  obtain ⟨δ, hδ⟩ := hbd
  obtain ⟨s, t, h⟩ := SquareLog.exists_eq_of_interlaced γ.continuous δ.continuous
    (fun s => hS _ _ (hγ s)) (fun t => hS _ _ (hδ t))
    hab hbc hcd (γ.source.trans ha) (γ.target.trans hc) (δ.source.trans hb) (δ.target.trans hd)
  exact hdis _ _ hne _ (hγ s) (h ▸ hδ t)

end MathlibExt.Electrical
