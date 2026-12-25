import QOU.Transcendental.SimplexGluing.HalfTwists
import QOU.Transcendental.SimplexGluing.PillowMap

/-!
# SimplexGluing: one half twist of the pillowcase for each letter of a word

* `wordTwist Ψ ℓ m`: the half twists of the letters `ℓ 1`, …, `ℓ m`, one after the other. The letter `i` moves the
  corners while `i - 1 ≤ t ≤ i`.
* `word_twist`: the end of `wordTwist Ψ ℓ m` takes the curves of the slope `wordSlope ℓ m k` to those of the slope `k`.

Archimedean step: T3 `word_twist`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The half twists of a word**, one after the other. -/
def wordTwist (Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ) (ℓ : ℕ → Bool) : ℕ → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ
  | 0, _ => Equiv.refl _
  | m + 1, t => (wordTwist Ψ ℓ m t).trans (Ψ (ℓ (m + 1)) (t - m))

/-- **The half twists of a word change the slope to `wordSlope`.** -/
theorem word_twist {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) (ℓ : ℕ → Bool) (m : ℕ) :
    Continuous (fun p : ℝ × Pillowcase ℝ => wordTwist Ψ ℓ m p.1 p.2) ∧
      Continuous (fun p : ℝ × Pillowcase ℝ => (wordTwist Ψ ℓ m p.1).symm p.2) ∧
        (∀ t ≤ 0, ∀ z, wordTwist Ψ ℓ m t z = z) ∧
          (∀ t, (m : ℝ) ≤ t → ∀ z, (wordTwist Ψ ℓ m t z).IsCorner ↔ z.IsCorner) ∧
            ∀ t, (m : ℝ) ≤ t → ∀ (k : ℤ × ℤ) (z z' : Pillowcase ℝ),
              Pillowcase.slopeSetoid ℝ k.1 k.2 (wordTwist Ψ ℓ m t z) (wordTwist Ψ ℓ m t z') ↔
                Pillowcase.slopeSetoid ℝ (wordSlope ℓ m k).1 (wordSlope ℓ m k).2 z z' := by
  -- The end of one twist.
  have hend : ∀ b t, 1 ≤ t → (∀ z, (Ψ b t z).IsCorner ↔ z.IsCorner) ∧ ∀ (k : ℤ × ℤ) (z z' : Pillowcase ℝ),
      Pillowcase.slopeSetoid ℝ k.1 k.2 (Ψ b t z) (Ψ b t z') ↔
        Pillowcase.slopeSetoid ℝ (shearSlope b k).1 (shearSlope b k).2 z z' := by
    intro b t ht
    let f : ℝ × ℝ ≃ ℝ × ℝ := if b then
        ⟨fun x => (x.1 + x.2, x.2), fun x => (x.1 - x.2, x.2), fun x => Prod.ext (by dsimp only; ring) rfl,
          fun x => Prod.ext (by dsimp only; ring) rfl⟩
      else ⟨fun x => (x.1, x.1 + x.2), fun x => (x.1, x.2 - x.1), fun x => Prod.ext rfl (by dsimp only; ring),
          fun x => Prod.ext rfl (by dsimp only; ring)⟩
    have hf : ∀ x, Ψ b t (Pillowcase.mk x) = Pillowcase.mk (f x) := fun x => by
      rw [hΨ.shear b t ht]; cases b <;> rfl
    obtain ⟨T, -, -, hc, hT, hk⟩ := exists_pillow_map f (by cases b <;> (simp [f]; constructor <;> fun_prop))
      (by cases b <;> (simp [f]; constructor <;> fun_prop))
      (fun {x y} h => by
        cases b
        · simpa [f] using h.linear 1 0 1 1
        · simpa [f] using h.linear 1 1 0 1)
      (fun {x y} h => by
        cases b
        · simpa [f, sub_eq_add_neg, add_comm] using h.linear 1 0 (-1) 1
        · simpa [f, sub_eq_add_neg] using h.linear 1 (-1) 0 1)
      (fun x => by
        rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
        obtain ⟨x, y⟩ := x
        cases b
        · constructor
          · rintro ⟨m, n, e⟩
            obtain ⟨e1, e2⟩ := Prod.mk.inj_iff.1 (show (x, x + y) = ((m : ℝ), (n : ℝ)) from e)
            exact ⟨m, n - m, Prod.ext e1 (by push_cast; linarith)⟩
          · rintro ⟨m, n, e⟩
            obtain ⟨e1, e2⟩ := Prod.mk.inj_iff.1 e
            exact ⟨m, m + n, Prod.ext e1 (by push_cast; change x + y = _; rw [e1, e2])⟩
        · constructor
          · rintro ⟨m, n, e⟩
            obtain ⟨e1, e2⟩ := Prod.mk.inj_iff.1 (show (x + y, y) = ((m : ℝ), (n : ℝ)) from e)
            exact ⟨m - n, n, Prod.ext (by push_cast; linarith) e2⟩
          · rintro ⟨m, n, e⟩
            obtain ⟨e1, e2⟩ := Prod.mk.inj_iff.1 e
            exact ⟨m + n, n, Prod.ext (by push_cast; change x + y = _; rw [e1, e2]) e2⟩)
    have hTΨ : ∀ z, Ψ b t z = T z := by rintro ⟨x⟩; exact (hf x).trans (hT x).symm
    refine ⟨fun z => by rw [hTΨ]; exact hc z, fun k z z' => ?_⟩
    rw [hTΨ, hTΨ]
    refine hk (shearSlope b k) k (fun x => ?_) z z'
    cases b
    · change (k.1 : ℝ) * x.1 + k.2 * (x.1 + x.2) = ((k.1 + k.2 : ℤ) : ℝ) * x.1 + k.2 * x.2
      push_cast; ring
    · change (k.1 : ℝ) * (x.1 + x.2) + k.2 * x.2 = k.1 * x.1 + ((k.1 + k.2 : ℤ) : ℝ) * x.2
      push_cast; ring
  induction m with
  | zero => exact ⟨continuous_snd, continuous_snd, fun _ _ _ => rfl, fun _ _ _ => Iff.rfl, fun _ _ _ _ _ => Iff.rfl⟩
  | succ m ih =>
    obtain ⟨i1, i2, i3, i4, i5⟩ := ih
    have ct : Continuous fun p : ℝ × Pillowcase ℝ => p.1 - m := continuous_fst.sub continuous_const
    refine ⟨?_, ?_, fun t ht z => ?_, fun t ht z => ?_, fun t ht k z z' => ?_⟩
    · exact (hΨ.continuous _).comp (ct.prodMk i1)
    · exact i2.comp (continuous_fst.prodMk ((hΨ.continuous_symm _).comp (ct.prodMk continuous_snd)))
    · change Ψ _ (t - m) (wordTwist Ψ ℓ m t z) = z
      have : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      rw [hΨ.start _ _ (by linarith), i3 t ht]; rfl
    · push_cast at ht
      exact ((hend _ _ (by linarith)).1 _).trans (i4 t (by linarith) z)
    · push_cast at ht
      exact ((hend _ _ (by linarith)).2 k _ _).trans (i5 t (by linarith) _ z z')

end QOU.Core.SimplexGluing
