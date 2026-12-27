import QOU.Transcendental.Observations.HeliumHartree.EnergyOrbital

/-!
# `HeliumHartree`, step 10 of 10: `helium_hartree`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 helium_hartree
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder
variable {c : ℝ}

/-- **`prop:helium-scale-balance`, from the integrals.** Let `φ_s` be the `1s` orbital of scale `s`.

1. `φ_s²` is a probability density and the repulsion integral over `ℝ³ × ℝ³` converges to `5/(8s)`.
2. The energy of two electrons in `φ_s` is `2τ/s² - (2Z - 5/8)κ/s`.
3. It is at least `-(Z - 5/16)² κ²/(2τ)` for every `s > 0`, with equality at
   `s = 4τ / ((2Z - 5/8)κ)` when this is positive. -/
theorem helium_hartree {τ κ Z : ℝ} (hτ : 0 < τ) (hκ : 0 < κ) :
    (∀ s : ℝ, 0 < s → ∫ x, orbital s⁻¹ x ^ 2 = 1 ∧
      Integrable (fun p : E3 × E3 => orbital s⁻¹ p.1 ^ 2 * orbital s⁻¹ p.2 ^ 2 / ‖p.1 - p.2‖) ∧
      ∫ p : E3 × E3, orbital s⁻¹ p.1 ^ 2 * orbital s⁻¹ p.2 ^ 2 / ‖p.1 - p.2‖ = 5 / 8 / s) ∧
    (∀ s : ℝ, 0 < s → energy τ κ Z (orbital s⁻¹) = 2 * τ / s ^ 2 - (2 * Z - 5 / 8) * κ / s) ∧
    (∀ s : ℝ, 0 < s → -(Z - 5 / 16) ^ 2 * (κ ^ 2 / (2 * τ)) ≤ energy τ κ Z (orbital s⁻¹)) ∧
    (5 / 16 < Z → energy τ κ Z (orbital (4 * τ / ((2 * Z - 5 / 8) * κ))⁻¹) =
      -(Z - 5 / 16) ^ 2 * (κ ^ 2 / (2 * τ))) := by
  have form : ∀ s : ℝ, 0 < s →
      energy τ κ Z (orbital s⁻¹) = 2 * τ / s ^ 2 - (2 * Z - 5 / 8) * κ / s := fun s hs => by
    rw [energy_orbital τ κ Z hs, heliumEnergy, scaleEnergy, Ring.inverse_eq_inv']
    field_simp
  refine ⟨fun s hs => ?_, form, fun s hs => ?_, fun hZ => ?_⟩
  · have hc : 0 < s⁻¹ := inv_pos.2 hs
    exact ⟨(orbital_normalised hc).2, (orbital_repulsion hc).1, by
      rw [(orbital_repulsion hc).2, div_eq_mul_inv (5 / 8 : ℝ)]⟩
  · rw [form s hs, ← sub_nonneg]
    have : 2 * τ / s ^ 2 - (2 * Z - 5 / 8) * κ / s - -(Z - 5 / 16) ^ 2 * (κ ^ 2 / (2 * τ)) =
        (2 * τ / s - (Z - 5 / 16) * κ) ^ 2 / (2 * τ) := by field_simp; ring
    rw [this]; positivity
  · have h : 0 < 2 * Z - 5 / 8 := by linarith
    rw [form _ (by positivity)]
    have h' : Z - 5 / 16 ≠ 0 := by linarith
    field_simp; ring

end QOU.Observations.HeliumHartree
