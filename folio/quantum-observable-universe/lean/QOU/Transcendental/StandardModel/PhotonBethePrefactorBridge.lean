import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Complex.Basic
import QOU.StandardModel.PhotonModeNorm

/-!
# The Bethe prefactor `2α/(3π)` from the mode norm and the density bridge: the archimedean step

The algebra is `QOU.StandardModel.PhotonModeNorm`: the vacuum variance `2ω ⟨Q²⟩ = 1` and the
assembly `3π · e² T ρ N = 2αω` over any commutative ring. This module instantiates it over `ℂ`
with the real `π` and a real frequency `ω > 0`, which is what makes `2ω` and `4πω` regular.

The three inputs: the mode norm (proved, `two_omega_vacuum_variance`); the transverse trace
`3T = 2` (proved on a cubic shell, `PhotonModeLatticeTrace.three_avg_zz`, PR 14420); the mode
density `2π²ρ = ω²`, a **named bridge premise**. Its heat transform is
`QOU.Archimedean.PhotonModeDensityHeat.heat_transform_mode_density`, equal to the `d = 3` value
`(4πt)^{−3/2}` of the lattice local CLT (PR 14465); the converse (Karamata) and the identification
of the photon modes with the characters of the aether lattice (bean `qou-joo1`) are not proved.

Archimedean step: T3 bethe_prefactor_of_bridge (real `π` and `ω > 0` make the scalars regular).
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PhotonBethePrefactorBridge

open Real

/-- **The Bethe prefactor from the mode norm and the density bridge.** Let `A` be a complex
algebra with `[Q, P] = i`, `φ` a vacuum for the real frequency `ω > 0`, `T` the transverse trace
(`3T = 2`, PR 14420) and `ρ` a mode density with `2π²ρ = ω²` (the bridge premise). Then
`3π · (4πα) T ρ ⟨Q²⟩ = 2αω`. -/
theorem bethe_prefactor_of_bridge {A : Type*} [Ring A] [Algebra ℂ A] {Q P : A} {φ : A → ℂ}
    (α ω : ℝ) (hω : 0 < ω) (T ρ : ℂ)
    (hφ : QOU.StandardModel.PhotonModeNorm.IsVacuum (ω : ℂ) Complex.I Q P φ)
    (hQP : Q * P - P * Q = Complex.I • (1 : A)) (hT : 3 * T = 2)
    (hρ : 2 * (π : ℂ) ^ 2 * ρ = (ω : ℂ) ^ 2) :
    3 * (π : ℂ) * ((4 * π * α) * T * ρ * φ (Q * Q)) = 2 * α * ω := by
  have hi : Complex.I * Complex.I = -1 := Complex.I_mul_I
  have hreg2 : IsLeftRegular (2 * (ω : ℂ)) :=
    (isRegular_of_ne_zero (by exact_mod_cast (by positivity : (2 * ω : ℝ) ≠ 0))).left
  have hN := QOU.StandardModel.PhotonModeNorm.two_omega_vacuum_variance hφ hi hQP hreg2
  have hreg : IsLeftRegular (4 * (π : ℂ) * ω) :=
    (isRegular_of_ne_zero (by exact_mod_cast (by positivity : (4 * π * ω : ℝ) ≠ 0))).left
  exact QOU.StandardModel.PhotonModeNorm.bethe_prefactor_assembly (α : ℂ) (π : ℂ) (ω : ℂ)
    _ T _ ρ rfl hT hN hρ hreg

end PhotonBethePrefactorBridge
end QOU.Archimedean
