import QOU.Transcendental.Zeta.HasseConvergence.HasSumHasseNegNat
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
# `HasseConvergence`, step 3 of 9: `hasSum_hasse_tail`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseConvergence.lean`, which holds step 1.

Archimedean step: T2 hasSum_hasse_tail
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-- **The tail of the Hasse series** (Sondow's continuation formula). For `Re s + k > 1`,
`Σ_j 2^{−j−1} Δ_{j+k}(s) = Σ_i (−1)^i b_i(s)`, with `b_i(s)` absolutely summable. -/
theorem hasSum_hasse_tail (k : ℕ) {s : ℂ} (hk : 1 < s.re + k) :
    HasSum (fun j : ℕ => (1 / 2 : ℂ) ^ (j + 1) * delta (j + k) s)
      (∑' i, (-1 : ℂ) ^ i * tailTerm k s i) := by
  have hsum : Summable fun i : ℕ => ‖tailTerm k s i‖ := by
    have hp : Summable fun i : ℕ => ((i : ℝ) + 1) ^ (-(s.re + k)) :=
      ((Real.summable_one_div_nat_add_rpow 1 (s.re + k)).2 hk).congr fun i => by
        rw [abs_of_pos (by positivity), Real.rpow_neg (by positivity), one_div]
    exact (hp.mul_left _).of_nonneg_of_le (fun _ => norm_nonneg _)
      (norm_tailTerm_le k (by linarith) )
  convert QOU.Transcendental.Core.EulerTransform.hasSum_euler hsum using 2 with j
  rw [delta_def, QOU.Core.NewtonDifference.fwdDiff_add]
  refine congrArg (fun F : ℕ → ℂ => (1 / 2 : ℂ) ^ (j + 1) * QOU.Core.NewtonDifference.fwdDiff j F)
    (funext fun i => ?_)
  simp only [tailTerm]
  refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) k) (funext fun l => ?_)
  push_cast
  ring_nf

end QOU.Transcendental.Zeta.HasseConvergence
