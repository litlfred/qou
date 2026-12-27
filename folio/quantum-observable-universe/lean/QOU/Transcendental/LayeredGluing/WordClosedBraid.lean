import QOU.Transcendental.LayeredGluing.WordBundle
import QOU.Transcendental.SimplexGluing.StraightBundle
import QOU.Transcendental.SimplexGluing.WordTwist

/-!
# LayeredGluing: the layered triangulation of a cyclic word triangulates the complement of a closed braid

* `word_closed_braid`: let `w` be a cyclic word with both letters. Do the half twists of its letters one after the other. The four corners of the pillowcase
  run through a closed braid in the product of the pillowcase and the circle, and the glued space of the layered triangulation is the complement of this
  closed braid. The corner `(0, 0)` does not move.

**Why.** The glued space is the bundle with the linear map of the word as its monodromy (`word_bundle`). The half twist of a letter ends at a shear
(`HalfTwists.shear`), and the shears of the word multiply to the inverse of this linear map. So the half twists straighten the bundle
(`exists_straight_bundle`).

Archimedean step: T3 `word_closed_braid`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer (closed 3-braids with their axis).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open SimplexGluing QOU.Observations.MappingTori

/-- **The layered triangulation of a cyclic word with both letters triangulates the complement of a closed braid** in the product of a sphere and the
circle. The strands are the tracks of the corners under the half twists of the letters, and one strand is constant. -/
theorem word_closed_braid {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) {n : ℕ} {w : Fin (n + 1) → Bool}
    (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) :
    Nonempty (Glue.Space (Glue.ofGluing (layered (finRotate (n + 1)) w)) ℝ 2 ≃ₜ
      OffTracks (fun t => wordTwist Ψ (fun i => w (lay n (i - 1))) (n + 1) ((n + 1 : ℕ) * t)) Pillowcase.IsCorner) ∧
    ∀ t, wordTwist Ψ (fun i => w (lay n (i - 1))) (n + 1) t (Pillowcase.mk (0, 0)) = Pillowcase.mk (0, 0) := by
  let ℓ : ℕ → Bool := fun i => w (lay n (i - 1))
  let w' : ℕ → Bool := fun i => w (lay n i)
  obtain ⟨T, hT, ⟨Φ⟩⟩ := word_bundle hR hL
  obtain ⟨c1, c2, c3, c4, -⟩ := word_twist hΨ ℓ (n + 1)
  have hℓ : ∀ m, ℓ (m + 1) = w' m := fun _ => rfl
  -- The end of the half twists.
  have fin : ∀ (m : ℕ) (t : ℝ), (m : ℝ) ≤ t → ∀ x, wordTwist Ψ ℓ m t (Pillowcase.mk x) = Pillowcase.mk ((wordEquiv w' m).symm x) := by
    intro m
    induction m with
    | zero => exact fun _ _ _ => rfl
    | succ m ih =>
      intro t ht x
      push_cast at ht
      change Ψ (ℓ (m + 1)) (t - m) (wordTwist Ψ ℓ m t (Pillowcase.mk x)) = Pillowcase.mk ((letterEquiv (w' m)).symm ((wordEquiv w' m).symm x))
      rw [ih t (by linarith), hΨ.shear _ _ (by linarith), hℓ]
      cases w' m
      · exact congrArg Pillowcase.mk (Prod.ext rfl (add_comm _ _))
      · rfl
  have m0 : (0 : ℝ) < (n + 1 : ℕ) := Nat.cast_pos.2 n.succ_pos
  have fin1 : ∀ t : ℝ, 1 ≤ t → ∀ x, wordTwist Ψ ℓ (n + 1) ((n + 1 : ℕ) * t) (Pillowcase.mk x) = Pillowcase.mk ((wordEquiv w' (n + 1)).symm x) :=
    fun t ht x => fin (n + 1) _ (le_mul_of_one_le_right m0.le ht) x
  have cm : Continuous fun p : ℝ × Pillowcase ℝ => (((n + 1 : ℕ) : ℝ) * p.1, p.2) := (continuous_const.mul continuous_fst).prodMk continuous_snd
  obtain ⟨Θ, -⟩ := exists_straight_bundle (F := fun t => wordTwist Ψ ℓ (n + 1) ((n + 1 : ℕ) * t)) (P := Pillowcase.IsCorner) (c1.comp cm) (c2.comp cm)
    (fun t ht => Equiv.ext fun z => c3 _ (mul_nonpos_of_nonneg_of_nonpos m0.le ht) z)
    (fun t ht => Equiv.ext fun z => by
      obtain ⟨x, rfl⟩ := Quot.exists_rep z
      exact (fin1 t ht x).trans (fin1 1 le_rfl x).symm)
    (fun z => c4 _ (by rw [mul_one]) z) T fun z => by
      obtain ⟨x, hx⟩ := Quot.exists_rep z.1
      change wordTwist Ψ ℓ (n + 1) ((n + 1 : ℕ) * 1) (T z).1 = z.1
      rw [hT z x hx.symm, fin1 1 le_rfl, Equiv.symm_apply_apply]
      exact hx
  refine ⟨⟨Φ.trans Θ⟩, ?_⟩
  -- The first corner stays.
  have fix : ∀ b t, Ψ b t (Pillowcase.mk (0, 0)) = Pillowcase.mk (0, 0) := fun b t => by
    have := hΨ.fixed b t 0 (by simp)
    cases b <;> exact this
  have all : ∀ (m : ℕ) t, wordTwist Ψ ℓ m t (Pillowcase.mk (0, 0)) = Pillowcase.mk (0, 0) := by
    intro m
    induction m with
    | zero => exact fun _ => rfl
    | succ m ih => exact fun t => (congrArg _ (ih t)).trans (fix _ _)
  exact all (n + 1)

end QOU.Core.LayeredGluing
