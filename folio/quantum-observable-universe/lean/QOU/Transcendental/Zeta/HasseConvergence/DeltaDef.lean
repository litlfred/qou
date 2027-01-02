import QOU.Core.NewtonDifference
import QOU.Core.NewtonDifferencePower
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
# `HasseConvergence`, step 1 of 4: `delta_def`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseConvergence.lean`.

Archimedean step: T1 delta_def
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-- The complex power sequences `k ↦ (k+1)^{−s}`: the realisation of
`QOU.Core.NewtonDifferencePower.PowerSequence` over `ℂ`. -/
noncomputable instance powerSequence : QOU.Core.NewtonDifferencePower.PowerSequence ℂ where
  seq s k := ((k : ℂ) + 1) ^ (-s)
  seq_zero s := by simp
  seq_at_zero k := by simp
  seq_shift s k := by
    have hx : ((k : ℂ) + 1) ≠ 0 := by norm_cast
    show ((k : ℂ) + 1) ^ (-(s - 1)) = ((k : ℂ) + 1) * ((k : ℂ) + 1) ^ (-s)
    rw [show -(s - 1) = 1 + -s by ring, Complex.cpow_add _ _ hx, Complex.cpow_one]

/-- The `n`-th forward difference of `k ↦ (k+1)^{−s}` at `0`. -/
noncomputable abbrev delta (n : ℕ) (s : ℂ) : ℂ := QOU.Core.NewtonDifferencePower.delta n s

/-- **Realisation lemma**: `Δ_n(s)` is the forward difference of `k ↦ (k+1)^{−s}`. -/
theorem delta_def (n : ℕ) (s : ℂ) :
    delta n s = QOU.Core.NewtonDifference.fwdDiff n fun k : ℕ => ((k : ℂ) + 1) ^ (-s) := rfl

end QOU.Transcendental.Zeta.HasseConvergence
