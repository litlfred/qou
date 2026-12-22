import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.SetIntegralSQEq
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.ParametricIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral.VolFigureEightSeriesEqDoubleIntegral
import QOU.Core.ZagierCaseCCertificate

/-!
# `ZagierCaseCDifferentialEquation`, step 13 of 14: `zagierC_ode`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zagierC_ode
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section
attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

/-- **Zagier's case-C differential equation for `F`** (proved, no hypothesis): for every
    `x < 1/9`, with `F′ = F1Z`, `F″ = F2Z` (`hasDerivAt_FZ`, `hasDerivAt_F1Z`),
    `x(1−x)(1−9x)F″ + (1−20x+27x²)F′ + (9x−3)F = −2`. -/
theorem zagierC_ode {x : ℝ} (hx : x < 1 / 9) :
    x * (1 - x) * (1 - 9 * x) * F2Z x + (1 - 20 * x + 27 * x ^ 2) * F1Z x + (9 * x - 3) * FZ x = -2 := by
  have i0 := (cont_RF_on hx).integrableOn_compact (μ := volume) isCompact_SQ
  have i1 := (cont_RxF_on hx).integrableOn_compact (μ := volume) isCompact_SQ
  have i2 := (cont_RxxF_on hx).integrableOn_compact (μ := volume) isCompact_SQ
  unfold FZ F1Z F2Z
  rw [← MeasureTheory.integral_const_mul, ← MeasureTheory.integral_const_mul,
    ← MeasureTheory.integral_const_mul]
  have j1 : IntegrableOn (fun a : ℝ × ℝ => x * (1 - x) * (1 - 9 * x) * RxxF a.2 a.1 x +
      (1 - 20 * x + 27 * x ^ 2) * RxF a.2 a.1 x) SQ :=
    (i2.const_mul _).add (i1.const_mul _)
  rw [← MeasureTheory.integral_add (i2.const_mul _) (i1.const_mul _),
    ← MeasureTheory.integral_add j1 (i0.const_mul _)]
  have hfun : (fun p : ℝ × ℝ => x * (1 - x) * (1 - 9 * x) * RxxF p.2 p.1 x +
      (1 - 20 * x + 27 * x ^ 2) * RxF p.2 p.1 x + (9 * x - 3) * RF p.2 p.1 x) =
      fun p => DxR p.2 p.1 x := by
    funext p; rw [DxR]
  have hD : IntegrableOn (fun p : ℝ × ℝ => DxR p.2 p.1 x) SQ := by
    rw [← hfun]; exact j1.add (i0.const_mul _)
  calc _ = ∫ p in SQ, DxR p.2 p.1 x :=
        setIntegral_congr_fun measurableSet_SQ (fun p _ => by rw [DxR])
    _ = ∫ t in (0 : ℝ)..1, ∫ s in (0 : ℝ)..1, DxR s t x := setIntegral_SQ_eq (g := fun s t => DxR s t x) hD
    _ = -2 := by have h := integral_DxR hx; exact h

end

end QOU.Transcendental.Volumes.ZagierC
