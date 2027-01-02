import QOU.Transcendental.MathlibExt.KhesinClosed.FluxIntegral.CurlSmul

/-!
# The flux of the field through a small loop: `deriv_chart`

One step towards `integral_fluxDens`; see `FluxIntegral.lean`.

Archimedean step: T2 deriv_chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [T2Space M] [IsManifold I ∞ M] in
-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- The velocity of a curve in the chart. -/
lemma deriv_chart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {b : ℝ → M} {t : ℝ}
    (hb : MDifferentiableAt 𝓘(ℝ, ℝ) I b t) (hbk : b t ∈ k.source) :
    deriv (fun t => k (b t)) t = mfderiv I 𝓘(ℝ, R3) k (b t) (vel b t) :=
  ((hk.mdiff hbk).hasMFDerivAt.comp t hb.hasMFDerivAt).hasFDerivAt.hasDerivAt.deriv

end

end MathlibExt.KhesinClosed
