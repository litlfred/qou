import QOU.Transcendental.MathlibExt.Polylog.Clausen.CosSeriesEqJonquiereShape
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BernoulliFunLowDegree

/-!
# `Clausen`, step 5 of 10: `sin_series_eq_jonquiere_shape`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Clausen.lean`, which holds step 1.

Archimedean step: T2 sin_series_eq_jonquiere_shape
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **Odd values in Jonquière shape.** For `k ≥ 1`, `K ≥ 1`,
`Σ_{n≥1} sin(2πn/K)/n^{2k+1} = (−1)^k/2 · (−(2π)^{2k+1}/(2k+1)! · B_{2k+1}(1/K))`;
the bracket is `QOU.Infra.Clausen.jonquiereWrongParity (2k+1) K (B_{2k+1}(1/K))`. -/
theorem sin_series_eq_jonquiere_shape {k K : ℕ} (hk : k ≠ 0) (hK : 1 ≤ K) :
    HasSum (fun n : ℕ => Real.sin (n * (2 * π / K)) / (n : ℝ) ^ (2 * k + 1))
      ((-1 : ℝ) ^ k / 2 *
        (-((2 * π) ^ (2 * k + 1) / ((2 * k + 1)! : ℝ)) * bernoulliFun (2 * k + 1) (1 / K))) := by
  have hK' : (1 : ℝ) ≤ K := by exact_mod_cast hK
  have hθ : 2 * π / K ∈ Icc 0 (2 * π) :=
    ⟨by positivity, div_le_self (by positivity) hK'⟩
  have h := hasSum_sin_div_pow_odd hk hθ
  have hx : 2 * π / K / (2 * π) = 1 / K := by
    have : (2 * π) ≠ 0 := by positivity
    field_simp
  rw [hx] at h
  convert h using 1
  rw [pow_succ]
  ring

end Polylog.Clausen
