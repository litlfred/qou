import QOU.Core.LayeredGluing.Slope

/-!
# Flat layers are single hinges

Let the angles of all layers be nonnegative, and let every layer have positive angles or be flat, with the angles `π`, `0`, `0` in some order. If two layers that
follow each other are flat, then the next layer is flat too, and so all layers are flat. If this is not the case, then a flat layer lies between two
different letters, its number is `0`, its two neighbours have positive angles, and the numbers of the neighbours are equal.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 7 (domino effect).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

/-- **A flat layer is a single hinge.** -/
theorem flat_isolated {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {π : R} {W : Fin m → R} (hσ : ∀ i j : Fin m, Relation.ReflTransGen (fun a b => σ a = b) i j)
    (hn : ∀ i j, 0 ≤ layerAngle σ w π W i j)
    (hd : ∀ i, (∀ j, 0 < layerAngle σ w π W i j) ∨ (layerAngle σ w π W i 1 = 0 ∨ layerAngle σ w π W i 1 = π) ∧
      (layerAngle σ w π W i 2 = 0 ∨ layerAngle σ w π W i 2 = π))
    (hne : ∃ i, ∀ j, 0 < layerAngle σ w π W i j) {i : Fin m} (hi : ¬ ∀ j, 0 < layerAngle σ w π W i j) :
    W i = 0 ∧ w (σ.symm i) ≠ w i ∧ W (σ.symm i) = W (σ i) ∧ (∀ j, 0 < layerAngle σ w π W (σ i) j) ∧
      ∀ j, 0 < layerAngle σ w π W (σ.symm i) j := by
  have h0 : ∀ i, layerAngle σ w π W i 0 = π - 2 * W i := fun i => rfl
  have h1 := fun i => (layerAngle_eq (σ := σ) (w := w) π W i).2.1
  have h2 := fun i => (layerAngle_eq (σ := σ) (w := w) π W i).2.2
  have hW0 : ∀ i, 0 ≤ 2 * W i := fun i => by linarith [hn i 1, hn i 2, h1 i, h2 i]
  have hW1 : ∀ i, 2 * W i ≤ π := fun i => by linarith [hn i 0, h0 i]
  let F : Fin m → Prop := fun i => 2 * W i = 0 ∨ 2 * W i = π
  have hF : ∀ i, F i ↔ ¬ ∀ j, 0 < layerAngle σ w π W i j := fun i => by
    constructor
    · intro hf hp
      have a := hp 0; have b := hp 1; have c := hp 2
      rw [h0] at a; rw [h1] at b; rw [h2] at c
      rcases hf with h | h <;> linarith
    · intro hp
      obtain ⟨a, b⟩ := (hd i).resolve_left hp
      have h3 := h1 i; have h4 := h2 i
      have h5 := hW0 i; have h6 := hW1 i
      show 2 * W i = 0 ∨ 2 * W i = π
      rcases a with a | a <;> rcases b with b | b
      · exact .inl (by linarith)
      · exact .inr (by linarith)
      · exact .inr (by linarith)
      · exact .inl (by linarith)
  -- a flat layer makes the next one flat, in all cases but one
  have hstep : ∀ i, F i → F (σ i) ∨ W i = 0 ∧ w (σ.symm i) ≠ w i ∧ W (σ.symm i) = W (σ i) := by
    intro i hi
    obtain ⟨a, b⟩ := (hd i).resolve_left ((hF i).1 hi)
    have a0 := hW0 (σ.symm i); have a1 := hW1 (σ.symm i); have c0 := hW0 (σ i); have c1 := hW1 (σ i)
    rw [h1] at a; rw [h2] at b
    show (2 * W (σ i) = 0 ∨ 2 * W (σ i) = π) ∨ _
    cases hp : w (σ.symm i) <;> cases hq : w i <;> simp only [hp, hq, slopeTerm, cond_true, cond_false] at a b
    · rcases b with b | b
      · exact .inl (.inl (by linarith))
      · exact .inl (.inr (by linarith))
    · rcases hi with h | h
      · exact .inr ⟨by linarith, by simp, by rcases a with a | a <;> rcases b with b | b <;> linarith⟩
      · rcases a with a | a
        · exact .inl (.inl (by linarith))
        · exact .inl (.inr (by linarith))
    · rcases hi with h | h
      · exact .inr ⟨by linarith, by simp, by rcases a with a | a <;> rcases b with b | b <;> linarith⟩
      · rcases a with a | a
        · exact .inl (.inr (by linarith))
        · exact .inl (.inl (by linarith))
    · rcases a with a | a
      · exact .inl (.inl (by linarith))
      · exact .inl (.inr (by linarith))
  -- two flat layers in a row make all layers flat
  have hpair : ∀ i, F i → F (σ i) → False := by
    intro i h3 h4
    have h5 : ∀ j, F j ∧ F (σ j) := fun j => by
      induction hσ i j with
      | refl => exact ⟨h3, h4⟩
      | @tail j k _ e ih =>
        subst e
        refine ⟨ih.2, (hstep _ ih.2).elim id fun ⟨_, _, h⟩ => ?_⟩
        rw [Equiv.symm_apply_apply] at h
        show 2 * W _ = 0 ∨ 2 * W _ = π
        rw [← h]
        exact ih.1
    obtain ⟨j, hj⟩ := hne
    exact (hF j).1 (h5 j).1 hj
  have hi' := (hF i).2 hi
  have h3 := (hstep i hi').resolve_left (hpair i hi')
  refine ⟨h3.1, h3.2.1, h3.2.2, ?_, ?_⟩
  · by_contra h; exact hpair i hi' ((hF _).2 h)
  · by_contra h
    exact hpair _ ((hF _).2 h) (by rwa [Equiv.apply_symm_apply])

end QOU.Core.LayeredGluing
