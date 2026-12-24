import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# The heat transform of the 3D photon mode density: the archimedean step

The ring-level facts are in `QOU.StandardModel.PhotonModeNorm`: the vacuum variance
`2ω ⟨Q²⟩ = 1` (the mode norm `1/(2ω)`) and the algebraic assembly
`3π · e² T ρ N = 2αω` of the Bethe prefactor. This file keeps what needs the real place.

1. `heat_transform_mode_density` (this module): the shell density `ρ(ω) = 4πω²/(2π)³ = ω²/(2π²)` has heat
   transform `∫₀^∞ ρ(ω) e^{−tω²} dω = (4πt)^{−3/2}`, the `d = 3` value of the leading heat-kernel
   coefficient `(4π)^{−d/2}` that the lattice local CLT (PR 14465, `LatticeLocalCLT`) reaches for
   `ℤᵈ`. So `ρ` is the density whose heat transform the lattice return kernel matches at large `t`.
2. `QOU.Archimedean.PhotonBethePrefactorBridge.bethe_prefactor_of_bridge`: over `ℂ`, a vacuum of `[Q, P] = i`, the transverse trace `3T = 2`
   and the density premise `2π²ρ = ω²` give `3π · (4πα) T ρ ⟨Q²⟩ = 2αω`, that is
   `G₀ = (2α/(3π)) ω`.

**Named bridge (premise, not proved here).** That the photon's mode density *is* `ρ` at small `ω`
is the converse of item 1: from the lattice heat-kernel limit to the density of states is the
Karamata (Hardy–Littlewood) Tauberian step, and that the photon modes are the characters of the
aether lattice `ℤ³` is the conjecture of bean `qou-joo1`. Both enter `bethe_prefactor_of_bridge`
only as the hypothesis `hρ` of item 2. No measured value appears.

Archimedean step: T3 heat_transform_mode_density (the Gamma integral, `Γ(3/2) = √π/2`).
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PhotonModeDensityHeat

open Real MeasureTheory Set

/-- **Heat transform of the 3D mode density.** For `t > 0`,
`∫₀^∞ (ω² / (2π²)) e^{−tω²} dω = (4πt)^{−3/2}`. -/
theorem heat_transform_mode_density {t : ℝ} (ht : 0 < t) :
    ∫ x in Ioi (0 : ℝ), x ^ (2 : ℝ) / (2 * π ^ 2) * exp (-t * x ^ (2 : ℝ)) =
      (4 * π * t) ^ (-(3 / 2) : ℝ) := by
  have hpi : 0 < π := pi_pos
  -- `Γ(3/2) = √π / 2`.
  have hΓ : Real.Gamma (3 / 2) = √π / 2 := by
    rw [show (3 / 2 : ℝ) = 1 / 2 + 1 by norm_num, Real.Gamma_add_one (by norm_num),
      Real.Gamma_one_half_eq]
    ring
  -- `∫₀^∞ ω² e^{−tω²} dω = t^{−3/2} √π / 4`, the Gamma integral.
  have hI : ∫ x in Ioi (0 : ℝ), x ^ (2 : ℝ) * exp (-t * x ^ (2 : ℝ)) =
      t ^ (-(3 / 2) : ℝ) * (√π / 4) := by
    rw [integral_rpow_mul_exp_neg_mul_rpow (by norm_num) (by norm_num) ht,
      show ((2 : ℝ) + 1) / 2 = 3 / 2 by norm_num, show -((2 : ℝ) + 1) / 2 = -(3 / 2) by norm_num, hΓ]
    ring
  simp_rw [div_mul_eq_mul_div, integral_div, hI]
  rw [mul_rpow (by positivity) ht.le, mul_rpow (by norm_num) hpi.le]
  -- `4^{−3/2} = 1/8`, `π^{−3/2} = 1/(π √π)`.
  have h4 : (4 : ℝ) ^ (-(3 / 2) : ℝ) = 1 / 8 := by
    rw [rpow_neg (by norm_num), show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← rpow_mul (by norm_num)]
    norm_num
  have hπ : π ^ (-(3 / 2) : ℝ) = 1 / (π * √π) := by
    rw [rpow_neg hpi.le, show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, rpow_add hpi, rpow_one,
      ← sqrt_eq_rpow]
    ring
  rw [h4, hπ]
  have hs : 0 < √π := sqrt_pos.mpr hpi
  field_simp
  rw [show √π ^ 2 = π from sq_sqrt hpi.le]
  ring

end PhotonModeDensityHeat
end QOU.Archimedean
