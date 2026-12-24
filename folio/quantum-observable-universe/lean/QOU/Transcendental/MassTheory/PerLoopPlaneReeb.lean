import QOU.Transcendental.MassTheory.PerLoopPlaneReeb.EqFlatOfReeb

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

The earlier steps of this file are a chain of modules under `PerLoopPlaneReeb/`, one
archimedean step each (issue #12834).

Archimedean step: T3 leadingCoeff_of_fibreLine
-/
set_option autoImplicit false

namespace QOU.Archimedean
namespace PerLoopPlane

open Real MeasureTheory HeatKernelLeadingCoeffGaussian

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

end PerLoopPlane
end QOU.Archimedean
