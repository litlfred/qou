import QOU.Transcendental.Zeta.HasseConvergence.HasSumAlternatingZeta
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
# `HasseConvergence`, step 5 of 9: `hasSum_hasse_zeta`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseConvergence.lean`, which holds step 1.

Archimedean step: T2 hasSum_hasse_zeta
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-- **Hasse–Sondow identity for `Re s > 1`** (Hasse 1930; Sondow 1994):
`Σ_n 2^{−n−1} Σ_{k ≤ n} (−1)^k C(n,k) (k+1)^{−s} = (1 − 2^{1−s}) ζ(s)`. Euler's transform of the
absolutely convergent alternating series `Σ_k (−1)^k (k+1)^{−s}`. -/
theorem hasSum_hasse_zeta {s : ℂ} (hs : 1 < s.re) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) := by
  have h := hasSum_hasse_tail 0 (s := s) (by simpa using hs)
  simp only [add_zero] at h
  convert h using 1
  rw [← (hasSum_alternating_zeta hs).tsum_eq]
  refine tsum_congr fun i => ?_
  simp only [tailTerm, QOU.Core.NewtonDifference.fwdDiff_zero, CharP.cast_eq_zero, add_zero]
  rw [Complex.cpow_neg, div_eq_mul_inv]
  push_cast
  rfl

end QOU.Transcendental.Zeta.HasseConvergence
