import QOU.Core.LayeredGluing.Fan
import QOU.Core.LayeredGluing.PositiveAngles
import QOU.Transcendental.LayeredGluing.CriticalOfLabels
import QOU.Transcendental.LayeredGluing.ExistsMax
import QOU.Transcendental.LayeredGluing.LabelsOfCritical
import QOU.Transcendental.LayeredGluing.MaxInterior

/-!
# Every word with both letters has a critical angle structure

The volume has a maximum among the numbers of the layers with nonnegative angles (`exists_isBendMax`). There all angles are positive
(`pos_of_isBendMax`), so all slopes are zero, and `exists_labels` gives labels of the edges. So the angle structure is a critical point of the volume
in all directions, not only in those of the numbers of the layers.

Archimedean step: T3 `exists_isCritical`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, Theorem 1.1 and § 6.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.HyperbolicVolume.Angled QOU.Core.AngledGluing

/-- **A cyclic word with both letters** has an angle structure that is a critical point of the volume. -/
theorem exists_isCritical {n : ℕ} {w : Fin (n + 1) → Bool} (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) :
    ∃ W : Fin (n + 1) → ℝ, IsAngled (layered (finRotate (n + 1)) w) Real.pi (layeredAngle (finRotate (n + 1)) w Real.pi W) ∧
      IsCritical (layered (finRotate (n + 1)) w) (layeredAngle (finRotate (n + 1)) w Real.pi W) := by
  set σ := finRotate (n + 1)
  have hσ : ∀ i j : Fin (n + 1), Relation.ReflTransGen (fun a b => σ a = b) i j := finRotate_connected n
  -- two different letters that follow each other
  obtain ⟨h, hh⟩ : ∃ h, w (σ.symm h) ≠ w h := by
    by_contra hall
    simp only [not_exists, not_not] at hall
    obtain ⟨i, hi⟩ := hR
    obtain ⟨j, hj⟩ := hL
    have : ∀ j, w j = w i := fun j => by
      induction hσ i j with
      | refl => rfl
      | @tail a b _ e ih =>
        have := hall b
        rw [← e, Equiv.symm_apply_apply] at this
        rw [← e, ← this, ih]
    have := this j
    rw [hi, hj] at this
    exact Bool.false_ne_true this
  have hN : (0 : ℝ) < 4 * (n + 1) ^ 2 + 3 := by positivity
  obtain ⟨U, hU⟩ := exists_pos_layerAngle (w := w) (div_pos Real.pi_pos hN) hh
  rw [mul_div_cancel₀ _ hN.ne'] at hU
  obtain ⟨W, hW⟩ := exists_isBendMax (P := fun _ => False) (fun i j => (hU i j).le) fun _ h => h.elim
  have hpos := fun i => pos_of_isBendMax (fun _ _ h => h.elim) hσ hW (fun i _ => hU i) (fun i j => (hU i j).le) (fun _ h => h.elim) (i := i) id
  have hcrit : ∀ k, layerSlope σ w (logSines σ w W) k = 0 := fun k => by
    have hv : ∀ r : ℝ, r * layerSlope σ w (logSines σ w W) k ≤ 0 := fun r => by
      have := slope_nonpos hW (Pi.single k r) 0 (fun _ h => h.elim) fun i => .inl ⟨hpos i, rfl⟩
      simpa [Pi.single_apply, ite_mul, Finset.sum_ite_eq'] using this
    linarith [hv 1, hv (-1)]
  have hp := isAngled_layeredAngle hpos
  obtain ⟨ℓ, hℓ⟩ := exists_labels hpos (fun _ => rfl) (fun _ => rfl) fun i => by
    have := hcrit i
    simp only [layerSlope, slopeTerm, logSines] at this
    linarith
  exact ⟨W, hp, isCritical_of_exponents layered_wellFormed hp (fun _ _ => ℓ.holonomy_exponent (add_zero 0)) hℓ⟩

end QOU.Core.LayeredGluing
