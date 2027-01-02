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
# `HasseConvergence`, step 2 of 9: `hasSum_hasse_neg_nat`

Split from `QOU.Transcendental.Zeta.HasseConvergence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseConvergence.lean`, which holds step 1.

Archimedean step: T2 hasSum_hasse_neg_nat
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

open HasseNewton in
/-- **At `s = −m` the Hasse series converges to `(1 − 2^{1+m}) ζ(−m)`**: its terms vanish for
`n > m` (the Newton filtration), and the finite sum is `H(m)`. -/
theorem hasSum_hasse_neg_nat (m : ℕ) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n (-(m : ℂ)))
      ((1 - 2 ^ (m + 1)) * riemannZeta (-(m : ℂ))) := by
  rw [HasseNegativeIntegers.one_sub_two_pow_mul_riemannZeta_neg_nat, H]
  have := hasSum_sum_of_ne_finset_zero (s := range (m + 1)) (L := SummationFilter.unconditional ℕ)
    (f := fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n (-(m : ℂ))) (fun n hn => by
      rw [Finset.mem_range, not_lt] at hn
      simp only [delta_neg_nat, d_eq_zero_of_lt (show m < n by omega), Rat.cast_zero, mul_zero])
  convert this using 1
  push_cast
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [delta_neg_nat]

end QOU.Transcendental.Zeta.HasseConvergence
