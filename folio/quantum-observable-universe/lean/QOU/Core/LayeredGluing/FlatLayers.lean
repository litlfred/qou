import QOU.Core.LayeredGluing.Slope

/-!
# Flat layers are single hinges

Let the angles of all layers be nonnegative, and let every layer have positive angles or be flat, with the angles `π`, `0`, `0` in some order. If two layers that
follow each other are flat, then the next layer is flat too, and so all layers are flat. If this is not the case, then a flat layer lies between two
different letters, its number is `0`, its two neighbours have positive angles, and the numbers of the neighbours are equal.

One layer may be a fold (`P`). Its number is a quarter turn, and nothing is asked of its angles. For a cyclic word `P` is empty.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 7 (domino effect).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

/-- **A flat layer is a single hinge.** -/
theorem flat_isolated {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {π : R} {W : Fin m → R} {P : Fin m → Prop} (hone : ∀ i j, P i → P j → i = j) (hP : ∀ i, P i → 2 * W i = π)
    (hσ : ∀ i j : Fin m, Relation.ReflTransGen (fun a b => σ a = b) i j)
    (hn : ∀ i j, 0 ≤ layerAngle σ w π W i j)
    (hd : ∀ i, ¬ P i → (∀ j, 0 < layerAngle σ w π W i j) ∨ (layerAngle σ w π W i 1 = 0 ∨ layerAngle σ w π W i 1 = π) ∧
      (layerAngle σ w π W i 2 = 0 ∨ layerAngle σ w π W i 2 = π))
    (hne : ∃ i, ∀ j, 0 < layerAngle σ w π W i j) {i : Fin m} (hPi : ¬ P i) (hi : ¬ ∀ j, 0 < layerAngle σ w π W i j) :
    W i = 0 ∧ w (σ.symm i) ≠ w i ∧ W (σ.symm i) = W (σ i) ∧ (∀ j, 0 < layerAngle σ w π W (σ i) j) ∧
      (∀ j, 0 < layerAngle σ w π W (σ.symm i) j) ∧ ¬ P (σ i) ∧ ¬ P (σ.symm i) := by
  have h0 : ∀ i, layerAngle σ w π W i 0 = π - 2 * W i := fun i => rfl
  have h1 := fun i => (layerAngle_eq (σ := σ) (w := w) π W i).2.1
  have h2 := fun i => (layerAngle_eq (σ := σ) (w := w) π W i).2.2
  have hW0 : ∀ i, 0 ≤ 2 * W i := fun i => by linarith [hn i 1, hn i 2, h1 i, h2 i]
  have hW1 : ∀ i, 2 * W i ≤ π := fun i => by linarith [hn i 0, h0 i]
  let F : Fin m → Prop := fun i => 2 * W i = 0 ∨ 2 * W i = π
  have hF : ∀ i, F i → ¬ ∀ j, 0 < layerAngle σ w π W i j := fun i hf hp => by
    have a := hp 0; have b := hp 1; have c := hp 2
    rw [h0] at a; rw [h1] at b; rw [h2] at c
    rcases hf with h | h <;> linarith
  have hF' : ∀ i, (¬ ∀ j, 0 < layerAngle σ w π W i j) → F i := fun i hp => by
    by_cases hi : P i
    · exact .inr (hP i hi)
    obtain ⟨a, b⟩ := (hd i hi).resolve_left hp
    have h3 := h1 i; have h4 := h2 i
    have h5 := hW0 i; have h6 := hW1 i
    show 2 * W i = 0 ∨ 2 * W i = π
    rcases a with a | a <;> rcases b with b | b
    · exact .inl (by linarith)
    · exact .inr (by linarith)
    · exact .inr (by linarith)
    · exact .inl (by linarith)
  -- a flat layer makes its two neighbours flat, in all cases but one
  have hstep : ∀ i, ¬ P i → F i → F (σ i) ∧ F (σ.symm i) ∨ W i = 0 ∧ w (σ.symm i) ≠ w i ∧ W (σ.symm i) = W (σ i) := by
    intro i hPi hi
    obtain ⟨a, b⟩ := (hd i hPi).resolve_left (hF i hi)
    have a0 := hW0 (σ.symm i); have a1 := hW1 (σ.symm i); have c0 := hW0 (σ i); have c1 := hW1 (σ i)
    rw [h1] at a; rw [h2] at b
    show (2 * W (σ i) = 0 ∨ 2 * W (σ i) = π) ∧ (2 * W (σ.symm i) = 0 ∨ 2 * W (σ.symm i) = π) ∨ _
    cases hp : w (σ.symm i) <;> cases hq : w i <;> simp only [hp, hq, slopeTerm, cond_true, cond_false] at a b
    · rcases b with b | b
      · exact .inl ⟨.inl (by linarith), .inl (by linarith)⟩
      · exact .inl ⟨.inr (by linarith), .inr (by linarith)⟩
    · rcases hi with h | h
      · exact .inr ⟨by linarith, by simp, by rcases a with a | a <;> rcases b with b | b <;> linarith⟩
      · rcases a with a | a
        · exact .inl ⟨.inl (by linarith), .inr (by linarith)⟩
        · exact .inl ⟨.inr (by linarith), .inl (by linarith)⟩
    · rcases hi with h | h
      · exact .inr ⟨by linarith, by simp, by rcases a with a | a <;> rcases b with b | b <;> linarith⟩
      · rcases a with a | a
        · exact .inl ⟨.inr (by linarith), .inl (by linarith)⟩
        · exact .inl ⟨.inl (by linarith), .inr (by linarith)⟩
    · rcases a with a | a
      · exact .inl ⟨.inl (by linarith), .inl (by linarith)⟩
      · exact .inl ⟨.inr (by linarith), .inr (by linarith)⟩
  have hnext : ∀ i, F i → F (σ i) → ¬ P (σ i) → F (σ (σ i)) := fun i h3 h4 h => by
    refine (hstep _ h h4).elim And.left fun ⟨_, _, e⟩ => ?_
    rw [Equiv.symm_apply_apply] at e
    show 2 * W _ = 0 ∨ 2 * W _ = π
    rw [← e]; exact h3
  have hprev : ∀ i, F i → F (σ i) → ¬ P i → F (σ.symm i) := fun i h3 h4 h => by
    refine (hstep _ h h3).elim And.right fun ⟨_, _, e⟩ => ?_
    show 2 * W _ = 0 ∨ 2 * W _ = π
    rw [e]; exact h4
  -- two flat layers in a row make all layers flat: go away from the fold
  have hpair : ∀ i, F i → F (σ i) → False := by
    intro i h3 h4
    obtain ⟨j, hj⟩ := hne
    refine hF j ?_ hj
    by_cases hfold : ∀ p, P p → F (σ p)
    · have h5 : F j ∧ F (σ j) := by
        clear hj
        induction hσ i j with
        | refl => exact ⟨h3, h4⟩
        | @tail j k _ e ih =>
          subst e
          refine ⟨ih.2, ?_⟩
          by_cases hp : P (σ j)
          · exact hfold _ hp
          · exact hnext j ih.1 ih.2 hp
      exact h5.1
    · push_neg at hfold
      obtain ⟨p, hp, hp'⟩ := hfold
      have h5 : F j ∧ F (σ j) := by
        clear hj
        induction hσ j i using Relation.ReflTransGen.head_induction_on with
        | refl => exact ⟨h3, h4⟩
        | @head j k e _ ih =>
          subst e
          have hP' : ¬ P (σ j) := fun h => hp' (hone _ _ h hp ▸ ih.2)
          have := hprev _ ih.1 ih.2 hP'
          rw [Equiv.symm_apply_apply] at this
          exact ⟨this, ih.1⟩
      exact h5.1
  have hi' := hF' i hi
  have h3 := (hstep i hPi hi').resolve_left fun h => hpair i hi' h.1
  have h4 : ∀ j, 0 < layerAngle σ w π W (σ i) j := by
    by_contra h; exact hpair i hi' (hF' _ h)
  have h5 : ∀ j, 0 < layerAngle σ w π W (σ.symm i) j := by
    by_contra h
    exact hpair _ (hF' _ h) (by rwa [Equiv.apply_symm_apply])
  exact ⟨h3.1, h3.2.1, h3.2.2, h4, h5, fun h => hF _ (.inr (hP _ h)) h4, fun h => hF _ (.inr (hP _ h)) h5⟩

/-- **The last two angles of a fold are positive** if its two neighbours have numbers strictly between `0` and a quarter turn. -/
theorem fold_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {π : R}
    {W : Fin m → R} {p : Fin m} (hp : 2 * W p = π) (h1 : 0 < W (σ p) ∧ 2 * W (σ p) < π) (h2 : 0 < W (σ.symm p) ∧ 2 * W (σ.symm p) < π) :
    0 < layerAngle σ w π W p 1 ∧ 0 < layerAngle σ w π W p 2 := by
  obtain ⟨-, a, b⟩ := layerAngle_eq (σ := σ) (w := w) π W p
  obtain ⟨c, d⟩ := h1
  obtain ⟨e, f⟩ := h2
  rw [a, b]
  cases w (σ.symm p) <;> cases w p <;> simp only [slopeTerm, cond_true, cond_false] <;> constructor <;> linarith

/-- **The last two angles of a fold are positive**, if all other layers are as in `flat_isolated`: a flat layer is not next to a fold. -/
theorem fold_pos_of_flat {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool}
    {π : R} {W : Fin m → R} {P : Fin m → Prop} (hone : ∀ i j, P i → P j → i = j) (hP : ∀ i, P i → 2 * W i = π)
    (hσ : ∀ i j : Fin m, Relation.ReflTransGen (fun a b => σ a = b) i j)
    (h0 : ∀ i j, 0 ≤ layerAngle σ w π W i j)
    (hd : ∀ i, ¬ P i → (∀ j, 0 < layerAngle σ w π W i j) ∨ (layerAngle σ w π W i 1 = 0 ∨ layerAngle σ w π W i 1 = π) ∧
      (layerAngle σ w π W i 2 = 0 ∨ layerAngle σ w π W i 2 = π))
    (hne : ∃ i, ∀ j, 0 < layerAngle σ w π W i j) {h p : Fin m} (hh : ¬ P h) (hp : P p) :
    0 < layerAngle σ w π W p 1 ∧ 0 < layerAngle σ w π W p 2 := by
  have iso := fun {i : Fin m} => flat_isolated (i := i) hone hP hσ h0 hd hne
  have hbd : ∀ k, (∀ l, 0 < layerAngle σ w π W k l) → 0 < W k ∧ 2 * W k < π := fun k hk => by
    obtain ⟨a, b, c⟩ := layerAngle_eq (σ := σ) (w := w) π W k
    have := hk 0; have := hk 1; have := hk 2
    constructor <;> linarith
  have hfix : σ p ≠ p := fun e => by
    have : ∀ x, Relation.ReflTransGen (fun a b => σ a = b) p x → x = p := fun x hx => by
      induction hx with
      | refl => rfl
      | tail _ e' ih => rw [ih, e] at e'; exact e'.symm
    exact hh (this h (hσ p h) ▸ hp)
  have a : ¬ P (σ p) := fun a => hfix (hone _ _ a hp)
  have b : ¬ P (σ.symm p) := fun b => hfix (by rw [Equiv.apply_eq_iff_eq_symm_apply]; exact (hone _ _ b hp).symm)
  refine fold_pos (hP p hp) (hbd _ ?_) (hbd _ ?_)
  · by_contra hf
    exact (iso a hf).2.2.2.2.2.2 (by rwa [Equiv.symm_apply_apply])
  · by_contra hf
    exact (iso b hf).2.2.2.2.2.1 (by rwa [Equiv.apply_symm_apply])

end QOU.Core.LayeredGluing
