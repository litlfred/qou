import QOU.Transcendental.Zeta.HasseConvergence.HasSumHasseZeta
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
# `HasseConvergence`, step 6 of 9: `hasseConvergesEverywhere`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseConvergence.lean`, which holds step 1.

Archimedean step: T2 hasseConvergesEverywhere
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-- **The Hasse–Sondow series converges for every complex `s`**: choose `k` with
`Re s + k > 1`; the tail from `k` on is Euler's transform of an absolutely summable sequence
(`hasSum_hasse_tail`), and the first `k` terms are a finite sum. -/
theorem hasseConvergesEverywhere : HasseConvergesEverywhere := fun s => by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 - s.re)
  refine (summable_nat_add_iff k).1 ?_
  refine ((hasSum_hasse_tail k (s := s) (by linarith)).summable.mul_left ((1 / 2 : ℂ) ^ k)).congr
    fun j => ?_
  rw [show j + k + 1 = (j + 1) + k by omega, pow_add]; ring

end QOU.Transcendental.Zeta.HasseConvergence
