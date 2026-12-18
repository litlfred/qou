/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.QuaternionPoincareExtension

/-!
# QOU.Core.ChimneyStar — a star round a cusp, read off a star of the cusp link

Near a point `y` of `ℍ³` that lies strictly above the bottom faces of the tiles through it
round a cusp at `∞`, the tiles are chimneys: the tile of the link tile `k` is the set of points
`z + t j` with `z` in the link tile and `t` above the bottom face `B k`. So a local star of the
link at the shadow `z = ⟨y 0, y 1⟩` (finitely many link tiles over an open `U`, covering it,
glued inside it, closed under gluing inside it, and joined to a base tile at `z`) gives a local
star in `ℍ³` at `y`: the same tiles, over the set of points whose shadow is in `U` and which lie
strictly above every bottom face of the star (`chimney_star`).

The argument is pure logic about the two gluing relations. A crossing of link tiles is a
crossing of the chimneys (`hlift`); a crossing out of a chimney at a point strictly above its
bottom face goes through a face through the cusp, so it is a crossing of link tiles
(`hdown`). The bottom face is never crossed inside the new neighbourhood.

-- Ref: [thurston1978] Ch. 4 (near a cusp the developed tetrahedra are chimneys over the
-- developed cusp link); [ratcliffe] §10.4
-/

namespace QOU.Core.ChimneyStar

open QOU.Core.QuaternionPoincare

/-- **A star round a cusp, read off a star of the cusp link.** -/
theorem chimney_star {L T : Type*} (ι : L → T) (lt : L → Set ℂ)
    (lstep : ℂ → L → L → Prop) (τ : T → Set (Fin 3 → ℝ))
    (tstep : (Fin 3 → ℝ) → T → T → Prop) (B : L → (Fin 3 → ℝ) → ℝ)
    (hchim : ∀ k p, p ∈ upperHalf → (p ∈ τ (ι k) ↔ (⟨p 0, p 1⟩ : ℂ) ∈ lt k ∧ 0 ≤ B k p))
    (hlmem : ∀ z k k', lstep z k k' → z ∈ lt k ∧ z ∈ lt k')
    (hlift : ∀ p k k', lstep ⟨p 0, p 1⟩ k k' → p ∈ τ (ι k) → p ∈ τ (ι k') →
      tstep p (ι k) (ι k'))
    (hdown : ∀ p k t', p ∈ upperHalf → tstep p (ι k) t' → 0 < B k p →
      ∃ k', t' = ι k' ∧ lstep ⟨p 0, p 1⟩ k k')
    (htsymm : ∀ p a b, tstep p a b → tstep p b a)
    {St : Finset L} {U : Set ℂ} {k₀ : L} {y : Fin 3 → ℝ} (hy : y ∈ upperHalf)
    (hyU : (⟨y 0, y 1⟩ : ℂ) ∈ U)
    (hcov : U ⊆ ⋃ k ∈ St, lt k)
    (hglue : ∀ k ∈ St, ∀ k' ∈ St, ∀ z ∈ U, z ∈ lt k → z ∈ lt k' →
      Relation.EqvGen (lstep z) k k')
    (hcl : ∀ k ∈ St, ∀ z ∈ U, z ∈ lt k → ∀ k', Relation.EqvGen (lstep z) k k' → k' ∈ St)
    (hjoin : ∀ k ∈ St, Relation.EqvGen (lstep ⟨y 0, y 1⟩) k₀ k)
    (hB : ∀ k ∈ St, 0 < B k y) (V : Set (Fin 3 → ℝ))
    (hV : ∀ p, p ∈ V ↔ p ∈ upperHalf ∧ (⟨p 0, p 1⟩ : ℂ) ∈ U ∧ ∀ k ∈ St, 0 < B k p)
    (St' : Finset T) (hSt' : ∀ t, t ∈ St' ↔ ∃ k ∈ St, ι k = t) :
    y ∈ V ∧ (∀ t ∈ St', y ∈ τ t) ∧ (V ⊆ ⋃ t ∈ St', τ t) ∧
      (∀ t ∈ St', ∀ t' ∈ St', ∀ p ∈ V, p ∈ τ t → p ∈ τ t' →
        Relation.EqvGen (tstep p) t t') ∧
      (∀ t ∈ St', ∀ p ∈ V, p ∈ τ t → ∀ t', Relation.EqvGen (tstep p) t t' →
        t' ∈ St') ∧
      (∀ t ∈ St', Relation.EqvGen (tstep y) (ι k₀) t) := by
  have hyV : y ∈ V := (hV y).2 ⟨hy, hyU, hB⟩
  -- inside `V`, a chain of link crossings from the star is a chain of chimney crossings
  have lift : ∀ p ∈ V, ∀ a b, Relation.EqvGen (lstep ⟨p 0, p 1⟩) a b →
      ((a ∈ St ∧ (⟨p 0, p 1⟩ : ℂ) ∈ lt a) →
        b ∈ St ∧ (⟨p 0, p 1⟩ : ℂ) ∈ lt b ∧ Relation.EqvGen (tstep p) (ι a) (ι b)) ∧
      ((b ∈ St ∧ (⟨p 0, p 1⟩ : ℂ) ∈ lt b) →
        a ∈ St ∧ (⟨p 0, p 1⟩ : ℂ) ∈ lt a ∧ Relation.EqvGen (tstep p) (ι a) (ι b)) := by
    intro p hp a b hab
    obtain ⟨hpu, hpU, hpB⟩ := (hV p).1 hp
    induction hab with
    | rel a b h =>
      obtain ⟨ha, hb⟩ := hlmem _ _ _ h
      have tile : ∀ c ∈ St, (⟨p 0, p 1⟩ : ℂ) ∈ lt c → p ∈ τ (ι c) := fun c hc hz =>
        (hchim c p hpu).2 ⟨hz, (hpB c hc).le⟩
      refine ⟨fun ⟨haS, _⟩ => ?_, fun ⟨hbS, _⟩ => ?_⟩
      · have hbS := hcl a haS _ hpU ha b (Relation.EqvGen.rel _ _ h)
        exact ⟨hbS, hb, Relation.EqvGen.rel _ _ (hlift p a b h (tile a haS ha) (tile b hbS hb))⟩
      · have haS := hcl b hbS _ hpU hb a (Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ h))
        exact ⟨haS, ha, Relation.EqvGen.rel _ _ (hlift p a b h (tile a haS ha) (tile b hbS hb))⟩
    | refl a => exact ⟨fun h => ⟨h.1, h.2, Relation.EqvGen.refl _⟩,
        fun h => ⟨h.1, h.2, Relation.EqvGen.refl _⟩⟩
    | symm a b _ ih =>
      refine ⟨fun h => ?_, fun h => ?_⟩
      · obtain ⟨h1, h2, h3⟩ := ih.2 h; exact ⟨h1, h2, Relation.EqvGen.symm _ _ h3⟩
      · obtain ⟨h1, h2, h3⟩ := ih.1 h; exact ⟨h1, h2, Relation.EqvGen.symm _ _ h3⟩
    | trans a b c _ _ ih₁ ih₂ =>
      refine ⟨fun h => ?_, fun h => ?_⟩
      · obtain ⟨h1, h2, h3⟩ := ih₁.1 h
        obtain ⟨h4, h5, h6⟩ := ih₂.1 ⟨h1, h2⟩
        exact ⟨h4, h5, Relation.EqvGen.trans _ _ _ h3 h6⟩
      · obtain ⟨h1, h2, h3⟩ := ih₂.2 h
        obtain ⟨h4, h5, h6⟩ := ih₁.2 ⟨h1, h2⟩
        exact ⟨h4, h5, Relation.EqvGen.trans _ _ _ h6 h3⟩
  -- the base tile is in the star
  have hk₀ : k₀ ∈ St := by
    obtain ⟨k, hk, hyk⟩ := Set.mem_iUnion₂.mp (hcov hyU)
    exact hcl k hk _ hyU hyk k₀ (Relation.EqvGen.symm _ _ (hjoin k hk))
  refine ⟨hyV, ?_, ?_, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨k, hk, rfl⟩ := (hSt' _).1 ht
    obtain ⟨k', hk', hyk'⟩ := Set.mem_iUnion₂.mp (hcov hyU)
    have hyk : (⟨y 0, y 1⟩ : ℂ) ∈ lt k := by
      have := (lift y hyV _ _ (Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _
        (hjoin k' hk')) (hjoin k hk))).1 ⟨hk', hyk'⟩
      exact this.2.1
    exact (hchim k y hy).2 ⟨hyk, (hB k hk).le⟩
  · intro p hp
    obtain ⟨hpu, hpU, hpB⟩ := (hV p).1 hp
    obtain ⟨k, hk, hpk⟩ := Set.mem_iUnion₂.mp (hcov hpU)
    exact Set.mem_iUnion₂.mpr ⟨ι k, (hSt' _).2 ⟨k, hk, rfl⟩,
      (hchim k p hpu).2 ⟨hpk, (hpB k hk).le⟩⟩
  · intro t ht t' ht' p hp hpt hpt'
    obtain ⟨k, hk, rfl⟩ := (hSt' _).1 ht
    obtain ⟨k', hk', rfl⟩ := (hSt' _).1 ht'
    obtain ⟨hpu, hpU, -⟩ := (hV p).1 hp
    have hz := ((hchim k p hpu).1 hpt).1
    have hz' := ((hchim k' p hpu).1 hpt').1
    exact ((lift p hp k k' (hglue k hk k' hk' _ hpU hz hz')).1 ⟨hk, hz⟩).2.2
  · intro t ht p hp hpt t' htt'
    obtain ⟨hpu, hpU, hpB⟩ := (hV p).1 hp
    -- one crossing out of the star stays in the star
    have one : ∀ a b, tstep p a b → a ∈ St' → b ∈ St' := by
      intro a b h ha
      obtain ⟨k, hk, rfl⟩ := (hSt' _).1 ha
      obtain ⟨k', rfl, hl⟩ := hdown p k b hpu h (hpB k hk)
      have hz := (hlmem _ _ _ hl).1
      exact (hSt' _).2 ⟨k', hcl k hk _ hpU hz k' (Relation.EqvGen.rel _ _ hl), rfl⟩
    have chain : ∀ a b, Relation.EqvGen (tstep p) a b →
        (a ∈ St' → b ∈ St') ∧ (b ∈ St' → a ∈ St') := by
      intro a b h
      induction h with
      | rel a b h => exact ⟨one a b h, one b a (htsymm p a b h)⟩
      | refl => exact ⟨id, id⟩
      | symm _ _ _ ih => exact ⟨ih.2, ih.1⟩
      | trans _ _ _ _ _ ih₁ ih₂ => exact ⟨ih₂.1 ∘ ih₁.1, ih₁.2 ∘ ih₂.2⟩
    exact (chain t t' htt').1 ht
  · intro t ht
    obtain ⟨k, hk, rfl⟩ := (hSt' _).1 ht
    obtain ⟨k', hk', hyk'⟩ := Set.mem_iUnion₂.mp (hcov hyU)
    have hyk₀ : (⟨y 0, y 1⟩ : ℂ) ∈ lt k₀ :=
      ((lift y hyV _ _ (hjoin k' hk')).2 ⟨hk', hyk'⟩).2.1
    exact ((lift y hyV _ _ (hjoin k hk)).1 ⟨hk₀, hyk₀⟩).2.2

end QOU.Core.ChimneyStar
