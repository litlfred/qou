import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.ParametricIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral.VolFigureEightSeriesEqDoubleIntegral
import QOU.Core.ZagierCaseCCertificate

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Zagier's case-C family: the creative-telescoping certificate

`F(x) = ∫₀¹∫₀¹ R(s,t,x) ds dt`, `R = (1+u)/Q`, `u = st + s²t²`,
`c = 9st(1−s³)(1−t³)`, `Q = (1+u)² − c·x`.

**Proved here (no hypothesis), for every `x < 1/9`:**
* `Q > 0` on `[0,1]²` (closed-form bound: `0 ≤ c ≤ 9`, `(1+u)² ≥ 1`);
* the certificate identity `𝒟ₓR = ∂ₛA + ∂ₜB` with explicit polynomials
  `a, b ∈ ℤ[s,t,x]`, `A = a/(12Q²)`, `B = b/(12Q²)`, where
  `𝒟ₓ = x(1−x)(1−9x)∂ₓ² + (1−20x+27x²)∂ₓ + (9x−3)` is applied to `R` using
  its closed-form `x`-derivatives `∂ₓR = (1+u)c/Q²`, `∂ₓ²R = 2(1+u)c²/Q³`;
* `∫₀¹∫₀¹ 𝒟ₓR ds dt = −2`: the boundary terms have the rational
  antiderivative `G(t) = (−21t³(t²+t+1) − 7t + 1)/(12(t²+t+1))`, and
  `G(1) − G(0) = −2`.

The algebra (polynomials, certificate identity, closed-form bounds, the rational
functions and their boundary values) lives in `QOU.Core.ZagierCaseCCertificate`.

Archimedean step: T3 zagierC_ode

The certificate was found by solving a linear system over `ℚ` (726 unknowns,
ansatz degrees ≤ 10 in `s,t`, ≤ 2 in `x`); Lean re-checks it by `ring`.

Archimedean step: T3 `cont_QF`. The remaining 13 statement(s) of this file are one per module in the `ZagierCaseCDifferentialEquation/` chain; import `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.FZZero` for all of them.

-/

namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set


noncomputable section


/-! ## The integrated identity `∫₀¹∫₀¹ 𝒟ₓR ds dt = −2` -/


lemma cont_QF (x : ℝ) : Continuous fun p : ℝ × ℝ => QF p.1 p.2 x := by
  unfold QF uF cF; fun_prop


lemma measurableSet_SQ : MeasurableSet SQ := measurableSet_Icc.prod measurableSet_Icc



end

end QOU.Transcendental.Volumes.ZagierC
      (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
