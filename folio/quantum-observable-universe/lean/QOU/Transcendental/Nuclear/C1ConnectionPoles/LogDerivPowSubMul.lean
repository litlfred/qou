import QOU.Transcendental.Nuclear.C1ConnectionPoles.IntegralInvSubOutside
import QOU.Transcendental.Nuclear.C1ConnectionPoles
import Mathlib.Tactic
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Integral.CircleIntegral
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum.AnalyticOrderAtEqOfFinsetFactorisation
import QOU.Core.ZPowAnnulusMajorant
import QOU.Core.QThetaPairing

/-!
# `C1ConnectionPoles`, step 6 of 11: `logDeriv_pow_sub_mul`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logDeriv_pow_sub_mul
-/

namespace QOU.QBeta.C1Poles
section ArgumentPrinciple
open Metric

/-- `logDeriv` of `(· − a)^m · u` splits as `m/(z−a) + logDeriv u`. -/
theorem logDeriv_pow_sub_mul (u : ℂ → ℂ) (a : ℂ) (m : ℕ) (z : ℂ)
    (hz : z ≠ a) (hu : DifferentiableAt ℂ u z) (hun : u z ≠ 0) :
    logDeriv (fun w => (w - a) ^ m * u w) z = m * (z - a)⁻¹ + logDeriv u z := by
  have hsub : DifferentiableAt ℂ (fun w : ℂ => w - a) z := by fun_prop
  have hsubne : (z - a) ≠ 0 := sub_ne_zero.mpr hz
  have hpow : DifferentiableAt ℂ (fun w : ℂ => (w - a) ^ m) z := hsub.pow m
  have hpowne : ((z - a) ^ m) ≠ 0 := pow_ne_zero _ hsubne
  rw [logDeriv_fun_mul z hpowne hun hpow hu, logDeriv_fun_pow hsub m]
  congr 1
  rw [logDeriv_apply]
  have : deriv (fun w : ℂ => w - a) z = 1 := by
    simpa using (hasDerivAt_id z).sub_const a |>.deriv
  rw [this, one_div]

end ArgumentPrinciple
end QOU.QBeta.C1Poles
