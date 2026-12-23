import QOU.Transcendental.MathlibExt.LaplaceTest.Decay
import QOU.Transcendental.MathlibExt.LaplaceTest.CompSub

/-!
# Weil's form for an arbitrary set of zeros

For a multiplicity function `m` on `ℂ` the form is `Σ_ρ m(ρ) F(ρ) conj(F(1 - conj ρ))`. The
modules of this directory show that it converges for every test function when `m` lives in a
vertical strip and has polynomial growth, and that it takes a negative value as soon as `m` has a
point off the line `Re s = 1/2`.

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 norm_mul_reflect_le
-/

set_option autoImplicit false

namespace WeilForm

open LaplaceTest Complex ComplexConjugate

/-- The term at `ρ` of Weil's form for the multiplicity function `m` and the transform `F`. -/
noncomputable def term (m : ℂ → ℕ) (F : ℂ → ℂ) (ρ : ℂ) : ℂ :=
  (m ρ : ℂ) * (F ρ * conj (F (1 - conj ρ)))

/-- Reflection in the line `Re s = 1/2` negates the distance from it. -/
theorem re_reflect (ρ : ℂ) : (1 - conj ρ).re - 1 / 2 = -(ρ.re - 1 / 2) := by simp; ring

/-- Reflection in the line `Re s = 1/2` preserves the distance to `1/2`. -/
theorem dist_reflect (ρ : ℂ) : ‖(1 - conj ρ) - 1 / 2‖ = ‖ρ - 1 / 2‖ := by
  rw [show (1 - conj ρ) - 1 / 2 = -conj (ρ - 1 / 2) by
    simp only [map_sub, map_div₀, map_one, map_ofNat]; ring, norm_neg, norm_conj]

/-- On a vertical strip about the line `Re s = 1/2`, the product `F(ρ) F(1 - conj ρ)` decays faster
than every power. -/
theorem norm_mul_reflect_le {F : ℂ → ℂ} (hF : IsLaplace F) (B : ℝ) (k : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ ρ : ℂ, |ρ.re - 1 / 2| ≤ B →
      ‖F ρ‖ * ‖F (1 - conj ρ)‖ ≤ (1 + ‖ρ - 1 / 2‖ ^ k)⁻¹ * C := by
  have hc : IsLaplace fun z => F (z + 1 / 2) := by simpa using hF.comp_sub (-(1 / 2))
  obtain ⟨C₂, hC₂⟩ := hc.decay B k
  obtain ⟨C₃, hC₃⟩ := hc.bounded B
  refine ⟨|C₂| * |C₃|, by positivity, fun ρ hρ => ?_⟩
  have h1 := hC₂ (ρ - 1 / 2) (by simpa using hρ)
  have h2 := hC₃ ((1 - conj ρ) - 1 / 2) (by
    rw [show ((1 - conj ρ) - 1 / 2).re = (1 - conj ρ).re - 1 / 2 by simp, re_reflect, abs_neg]
    exact hρ)
  rw [sub_add_cancel] at h1 h2
  have h3 : ‖F ρ‖ ≤ (1 + ‖ρ - 1 / 2‖ ^ k)⁻¹ * |C₂| := by
    rw [inv_mul_eq_div, le_div_iff₀ (by positivity), mul_comm]; exact h1.trans (le_abs_self _)
  rw [← mul_assoc]
  exact mul_le_mul h3 (h2.trans (le_abs_self _)) (norm_nonneg _) (by positivity)

end WeilForm
