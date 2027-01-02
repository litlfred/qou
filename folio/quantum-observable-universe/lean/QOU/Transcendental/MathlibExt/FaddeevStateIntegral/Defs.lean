import QOU.Transcendental.MathlibExt.FaddeevIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormNomeLtOne
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormDualNomeLtOne
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfNeZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricModular.EulerCubeInversion
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.Analytic.IsolatedZeros

/-!
# `FaddeevStateIntegral`: definitions

The overview is in `FaddeevStateIntegral.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)
open MathlibExt.JacobiTripleProductAnalytic (jacobiTripleProduct)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

noncomputable section


variable {b w : ℂ}

/-- The Gaussian of the inversion relation. -/
def gauss (b w : ℂ) : ℂ :=
  exp (Real.pi * I * (w ^ 2 - (b + b⁻¹) * w + (b ^ 2 + b⁻¹ ^ 2 + 3) / 6))

end

end Complex.Faddeev
