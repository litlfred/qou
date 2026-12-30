import MathlibContrib.QuantumAlgebra.HopfAlgebras.EuclideanColeHopf

/-!
# `QOU.FluidDynamics.EuclideanColeHopf` (import shim)

This module moved to `MathlibContrib.QuantumAlgebra.HopfAlgebras.EuclideanColeHopf` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.FluidDynamics.EuclideanColeHopf` lines keep working.
-/

namespace QOU.FluidDynamics.EuclideanColeHopf
variable {K : Type*} [CommRing K]
/-- **Every item of the Euclidean Cole–Hopf page.** Let `2` and the density `r₀` be units, let the
jets of `ρ` and `u` be `r₀ … r₃` and `u₀ u₁ u₂`, and let `w = u − μ ρ_x/ρ`. With
`ρ_t = −(ρu)_x` and `u_t + u u_x = −2μ² ∂_x((√ρ)_xx/√ρ)`, the shifted velocity satisfies the viscous
Burgers equation `w_t + w w_x = μ w_xx`, and the density satisfies `ρ_t + (ρw)_x = −μ ρ_xx`. -/
theorem cole_hopf_every_item (μ r₀ r₁ r₂ r₃ u₀ u₁ u₂ : K) (h₂ : IsUnit (2 : K)) (h₀ : IsUnit r₀) :
    uT μ r₀ r₁ r₂ r₃ u₀ u₁ + u₀ * u₁ = -2 * μ ^ 2 *
      (r₃ * Ring.inverse (2 * r₀) - r₁ * r₂ * Ring.inverse (r₀ ^ 2)
        + r₁ ^ 3 * Ring.inverse (2 * r₀ ^ 3)) ∧
    wT μ r₀ r₁ r₂ r₃ u₀ u₁ u₂ + w μ r₀ r₁ u₀ * wX μ r₀ r₁ r₂ u₁ = μ * wXX μ r₀ r₁ r₂ r₃ u₂ ∧
    -(r₁ * u₀ + r₀ * u₁) + (r₁ * w μ r₀ r₁ u₀ + r₀ * wX μ r₀ r₁ r₂ u₁) = -μ * r₂ :=
  ⟨by unfold uT bohmJet; ring, sub_eq_zero.mp (burgers_of_euclidean_madelung μ r₀ r₁ r₂ r₃ u₀ u₁ u₂ h₂),
    density_of_shift μ r₀ r₁ r₂ u₀ u₁ h₀⟩

end QOU.FluidDynamics.EuclideanColeHopf

