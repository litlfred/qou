import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The angular and degeneracy arithmetic behind `σ₀ = e²/(4ħ)` for the Dirac cone

The conditional class `MathlibExt.Electrical.DiracConeAbsorbance.DiracConeKubo`
states `4 ħ σ₀ = e²`. The Kubo integral that would give it has three pieces: the
interband matrix element squared, `|⟨+|vₓ|−⟩|² = v² sin²θ`; the angular average
of `sin²θ` over the cone; and the count of cones (two valleys, two spins).

This file proves the one archimedean piece:

* `∫₀^{2π} sin²θ dθ = π`, so the angular average is `1/2`.

The cone count is ring arithmetic and lives in `MathlibExt.Electrical.DiracConeCount`.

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

end QOU.Transcendental.Electrical.DiracConeKuboIntegral
