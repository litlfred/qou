import QOU.Transcendental.MassTheory.FigureEightConeVolume.ConeLength
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2Series
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv

/-!
# The derivative of the figure-eight cone volume is minus the longitude length

`coneVolume θ = Cl₂(ψ+θ) + Cl₂(ψ−θ)` is the value at the critical point `ψ` of the potential of the
coloured Jones polynomial at `M² = e^{iθ}`. By criticality the derivative of `ψ` drops out, and
`d(coneVolume)/dθ = −ℓ(θ)`, the Schläfli formula on this path.

Archimedean step: T3 `hasDerivAt_coneVolume`
-/

set_option autoImplicit false

namespace QOU.Mass.FigureEightConeVolume

open Real ClausenFunctionMathlibFiller

/-- `Cl₂(ψ+θ) + Cl₂(ψ−θ)` with `cos ψ = cos θ − 1/2`. -/
noncomputable def coneVolume (θ : ℝ) : ℝ :=
  Cl_2 (coneAngle θ + θ) + Cl_2 (coneAngle θ - θ)

/-- For `0 < θ < 2π/3` the derivative of `coneVolume` is `−ℓ(θ)`. -/
theorem hasDerivAt_coneVolume {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 2 * π / 3) :
    HasDerivAt coneVolume (-coneLength θ) θ := by
  obtain ⟨hcos, hlt, hπ, hsum, hlen⟩ := coneLength_eq_log_sub_log h0 h1
  have hψ : 0 < coneAngle θ := h0.trans hlt
  have hne1 : cos θ - 1 / 2 ≠ -1 := fun h => by
    rw [← hcos, ← cos_pi] at h
    exact hπ.ne (injOn_cos ⟨hψ.le, hπ.le⟩ ⟨pi_pos.le, le_rfl⟩ h)
  have hne2 : cos θ - 1 / 2 ≠ 1 := fun h => by linarith [cos_le_one θ]
  have hd : HasDerivAt coneAngle
      (-(1 / √(1 - (cos θ - 1 / 2) ^ 2)) * (-sin θ)) θ :=
    (hasDerivAt_arccos hne1 hne2).comp θ ((hasDerivAt_cos θ).sub_const (1 / 2))
  have hA := HasDerivAt.comp (h := fun t => coneAngle t + t) θ (QOU.Knot.hasDerivAt_Cl_2_series (θ := coneAngle θ + θ)
    (by linarith) (by linarith)) (hd.add (hasDerivAt_id θ))
  have hB := HasDerivAt.comp (h := fun t => coneAngle t - t) θ (QOU.Knot.hasDerivAt_Cl_2_series (θ := coneAngle θ - θ)
    (by linarith) (by linarith)) (hd.sub (hasDerivAt_id θ))
  refine (hA.add hB).congr_deriv ?_
  generalize -(1 / √(1 - (cos θ - 1 / 2) ^ 2)) * (-sin θ) = d
  rw [hlen]
  linear_combination (-d) * hsum

end QOU.Mass.FigureEightConeVolume
