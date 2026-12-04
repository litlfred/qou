import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian

/-!
# The per-loop plane as a Reeb plane: a named hypothesis for the flat `a₀`

Bean `qou-l4t2`. Owner card (2026-12-04 ~19:38Z): *"Flat a0 + named Reeb-plane class"*.
Clause A stays `a₀ = 1/(4π)`. This file names the hypothesis under which that flat value is
consistent with the corpus q-Laplacian. It has **no instance** and nothing is wired.

**Anisotropic heat kernel (proved).** With diffusion weights `w₁, w₂ > 0` along the two axes
(`∂ₜ = w₁∂₁² + w₂∂₂²`), the kernel mass is `M = 4πt·√(w₁w₂)` (`anisoMass_eq`), so the leading
coefficient is `a₀ = 1/(4π√(w₁w₂))` (`anisoLeadingCoeff_eq`).

* The corpus horizontal q-heat (`prop:q-gaussian-solves-q-heat`) has `w₁ = w₂ = q⁻²`, which
  gives `a₀ = q²/(4π)` (`aniso_horizontal`).
* The corpus Peter–Weyl block puts the Reeb direction at weight `1`
  (`QOU.Core.QWalkDoobTransform.walkSymbol_jm`: the Reeb Laplacian is the q-walk).

**`PerLoopPlaneReeb` (hypothesis, no instance).** Both axes of the per-loop plane carry
weight `1`: the angle is the Reeb circle (weight 1 by the corpus), and the radius is not
rescaled. Under it, `a₀ = 1/(4π)` (`leadingCoeff_of_reeb`), which is Clause A. So Clause A is
consistent with the corpus q-Laplacian **given** this hypothesis. Whether the radial weight is
`1` is the open part; nothing in the corpus fixes it yet.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PerLoopPlane

open Real MeasureTheory HeatKernelLeadingCoeffGaussian

/-- Anisotropic Gaussian mass: `∫ exp(−x²/(4w₁t)) exp(−y²/(4w₂t))`. -/
noncomputable def anisoMass (w₁ w₂ t : ℝ) : ℝ :=
  ∫ p : ℝ × ℝ, Real.exp (-(1 / (4 * w₁ * t)) * p.1 ^ 2) *
    Real.exp (-(1 / (4 * w₂ * t)) * p.2 ^ 2)

/-- **`M = 4πt√(w₁w₂)`.** -/
theorem anisoMass_eq {w₁ w₂ t : ℝ} (h₁ : 0 < w₁) (h₂ : 0 < w₂) (ht : 0 < t) :
    anisoMass w₁ w₂ t = 4 * π * t * Real.sqrt (w₁ * w₂) := by
  unfold anisoMass
  have hp := integral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun x : ℝ => Real.exp (-(1 / (4 * w₁ * t)) * x ^ 2))
    (fun y : ℝ => Real.exp (-(1 / (4 * w₂ * t)) * y ^ 2))
  rw [Measure.volume_eq_prod, hp, integral_gaussian, integral_gaussian,
    ← Real.sqrt_mul (by positivity)]
  have e : π / (1 / (4 * w₁ * t)) * (π / (1 / (4 * w₂ * t))) =
      (4 * π * t) ^ 2 * (w₁ * w₂) := by
    field_simp
  rw [e, Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]

/-- The anisotropic leading coefficient `t / M`. -/
noncomputable def anisoLeadingCoeff (w₁ w₂ t : ℝ) : ℝ := t / anisoMass w₁ w₂ t

/-- **`a₀ = 1/(4π√(w₁w₂))`.** -/
theorem anisoLeadingCoeff_eq {w₁ w₂ t : ℝ} (h₁ : 0 < w₁) (h₂ : 0 < w₂) (ht : 0 < t) :
    anisoLeadingCoeff w₁ w₂ t = 1 / (4 * π * Real.sqrt (w₁ * w₂)) := by
  unfold anisoLeadingCoeff
  rw [anisoMass_eq h₁ h₂ ht]
  have : 0 < Real.sqrt (w₁ * w₂) := Real.sqrt_pos.mpr (by positivity)
  have : π ≠ 0 := pi_ne_zero
  field_simp

/-- The corpus horizontal q-heat, `w₁ = w₂ = q⁻²`: `a₀ = q²/(4π)`. -/
theorem aniso_horizontal {q t : ℝ} (hq : 0 < q) (ht : 0 < t) :
    anisoLeadingCoeff (q⁻¹ ^ 2) (q⁻¹ ^ 2) t = q ^ 2 / (4 * π) := by
  rw [anisoLeadingCoeff_eq (by positivity) (by positivity) ht, ← pow_two,
    Real.sqrt_sq (by positivity)]
  have : π ≠ 0 := pi_ne_zero
  field_simp

/-- **Mixed plane (corpus weights read literally).** One Reeb axis (weight `1`) and one
horizontal axis (weight `q⁻²`): `a₀ = q/(4π)`. This is what the corpus weights give if the
radial axis is horizontal. It is the alternative to `PerLoopPlaneReeb.radial_unrescaled`. -/
theorem aniso_mixed {q t : ℝ} (hq : 0 < q) (ht : 0 < t) :
    anisoLeadingCoeff 1 (q⁻¹ ^ 2) t = q / (4 * π) := by
  rw [anisoLeadingCoeff_eq one_pos (by positivity) ht, one_mul,
    Real.sqrt_sq (by positivity)]
  have : π ≠ 0 := pi_ne_zero
  field_simp

/-- **Hypothesis (no instance).** The per-loop plane is a Reeb plane: its angular axis is the
Reeb circle, which carries weight `1` in the corpus q-Laplacian, and its radial axis is not
rescaled. -/
class PerLoopPlaneReeb (wAngle wRadial : ℝ) : Prop where
  angle_is_reeb_weight : wAngle = 1
  radial_unrescaled : wRadial = 1

/-- **Under the Reeb-plane hypothesis, `a₀ = 1/(4π)` (Clause A).** -/
theorem leadingCoeff_of_reeb (wAngle wRadial t : ℝ) [h : PerLoopPlaneReeb wAngle wRadial]
    (ht : 0 < t) : anisoLeadingCoeff wAngle wRadial t = 1 / (4 * π) := by
  rw [h.angle_is_reeb_weight, h.radial_unrescaled,
    anisoLeadingCoeff_eq one_pos one_pos ht]
  simp

/-- Under the hypothesis the anisotropic coefficient is Clause A's flat coefficient. -/
theorem eq_flat_of_reeb (wAngle wRadial t : ℝ) [PerLoopPlaneReeb wAngle wRadial]
    (ht : 0 < t) : anisoLeadingCoeff wAngle wRadial t = flatLeadingCoeff := by
  rw [leadingCoeff_of_reeb wAngle wRadial t ht, flatLeadingCoeff, leadingCoeff_eq 1 one_pos]

/-- **Hypothesis (no instance), the alternative.** The per-loop plane is the fibre line of
`O(−1)` over Bring's curve. Its angle is the Reeb circle, with Dirac weight `1`, and its radius
`r∂_r` is a non-Reeb direction, with Dirac weight `q⁻¹`, so Laplacian weight `q⁻²`
(`QOU.Core.DiracHorizontalVerticalWeights.dirac_split`). Owner card ~19:57Z: *"Record both,
wire none"*. -/
class PerLoopPlaneFibreLine (q wAngle wRadial : ℝ) : Prop where
  angle_is_reeb_weight : wAngle = 1
  radial_dirac_weight : wRadial = q⁻¹ ^ 2

/-- **Under the fibre-line hypothesis, `a₀ = q/(4π)`.** -/
theorem leadingCoeff_of_fibreLine (q wAngle wRadial t : ℝ)
    [h : PerLoopPlaneFibreLine q wAngle wRadial] (hq : 0 < q) (ht : 0 < t) :
    anisoLeadingCoeff wAngle wRadial t = q / (4 * π) := by
  rw [h.angle_is_reeb_weight, h.radial_dirac_weight, aniso_mixed hq ht]

/-- The two hypotheses agree only at `q = 1` (for `q > 0`). -/
theorem reeb_fibreLine_agree_iff {q : ℝ} (hq : 0 < q) :
    PerLoopPlaneReeb 1 (q⁻¹ ^ 2) ↔ q = 1 := by
  constructor
  · intro h
    have h2 := h.radial_unrescaled
    have : q ^ 2 = 1 := by
      have hq0 : q ≠ 0 := hq.ne'
      field_simp at h2; linarith
    nlinarith [sq_nonneg (q - 1), sq_nonneg (q + 1)]
  · rintro rfl; exact ⟨rfl, by norm_num⟩

end PerLoopPlane
end QOU.Archimedean
