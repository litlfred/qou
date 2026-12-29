import QOU.Transcendental.Zeta.HasseConvergence.HasseConvergesEverywhere
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Core.NewtonDifference
import QOU.Transcendental.Core.EulerTransform
import QOU.Transcendental.Zeta.SondowBound
import QOU.Transcendental.Core.HasseControl
import MathlibExt.HasseNewtonZeta
import QOU.Transcendental.Zeta.HasseNegativeIntegers
import Mathlib.NumberTheory.LSeries.MellinEqDirichlet
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `HasseConvergence`, step 7 of 9: `differentiable_delta`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseConvergence.lean`, which holds step 1.

Archimedean step: T2 differentiable_delta
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-! ## The identity for all `s ≠ 1`, by analytic continuation -/

theorem differentiable_delta (n : ℕ) : Differentiable ℂ (delta n) := by
  change Differentiable ℂ fun s : ℂ =>
    QOU.Core.NewtonDifference.fwdDiff n fun k : ℕ => ((k : ℂ) + 1) ^ (-s)
  refine Differentiable.fun_sum fun k _ => (differentiable_const _).mul
    (differentiable_id.neg.const_cpow (Or.inl ?_))
  norm_cast

end QOU.Transcendental.Zeta.HasseConvergence
