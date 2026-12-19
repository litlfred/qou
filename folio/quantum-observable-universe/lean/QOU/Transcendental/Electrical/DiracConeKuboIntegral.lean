import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The angular and degeneracy arithmetic behind `σ₀ = e²/(4ħ)` for the Dirac cone

The conditional class `MathlibExt.Electrical.DiracConeAbsorbance.DiracConeKubo`
states `4 ħ σ₀ = e²`. The Kubo integral that would give it has three pieces: the
interband matrix element squared, `|⟨+|vₓ|−⟩|² = v² sin²θ`; the angular average
of `sin²θ` over the cone; and the count of cones (two valleys, two spins).

This file proves the two pieces that are plain arithmetic and integration:

* the angular average `(∫₀^{2π} sin²θ dθ)/(2π) = 1/2`;
* four cones of `e²/(16ħ)` each give `e²/(4ħ)`.

It does **not** derive the per-cone value `e²/(16ħ)`: that needs the golden-rule
delta function resolved in the radial variable, which is a premise here, not a
result. It proves nothing about graphene.
-/

namespace QOU.Transcendental.Electrical.DiracConeKuboIntegral

open intervalIntegral Real

/-- The angular integral of `sin²θ` over a full turn is `π`. -/
theorem angular_integral_sin_sq : ∫ θ in (0 : ℝ)..(2 * π), sin θ ^ 2 = π := by
  rw [integral_sin_sq]
  simp [sin_two_pi]

/-- The angular average of `sin²θ` over the cone is `1/2`. -/
theorem angular_average_sin_sq :
    (∫ θ in (0 : ℝ)..(2 * π), sin θ ^ 2) / (2 * π) = 1 / 2 := by
  rw [angular_integral_sin_sq]
  field_simp

/-- Four cones (two valleys, two spins) of per-cone conductivity `e²/(16ħ)` give
`e²/(4ħ)`. The per-cone value is a premise, not derived here. -/
theorem four_cones (e ħ : ℝ) (hħ : ħ ≠ 0) :
    4 * (e ^ 2 / (16 * ħ)) = e ^ 2 / (4 * ħ) := by
  field_simp
  ring

end QOU.Transcendental.Electrical.DiracConeKuboIntegral
