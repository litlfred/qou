import QOU.Transcendental.MathlibExt.KhesinClosed.FlatOrbit
import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMeasure
import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# The flux of the field through a small loop: `cdens_eq_zero`

One step towards `integral_fluxDens`; see `FluxIntegral.lean`.

Archimedean step: T2 cdens_eq_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

lemma cdens_eq_zero {z : Circle} (h : 0 < (z : ℂ).re) : cdens z = 0 := by
  rw [cdens, max_eq_left (by linarith)]; ring

end

end MathlibExt.KhesinClosed
