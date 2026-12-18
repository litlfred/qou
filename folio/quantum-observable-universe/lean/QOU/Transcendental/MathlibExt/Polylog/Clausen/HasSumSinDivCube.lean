import QOU.Transcendental.MathlibExt.Polylog.Clausen.HasSumCosDivSq
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BernoulliFunLowDegree

/-!
# `Clausen`, step 3 of 10: `hasSum_sin_div_cube`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Clausen.lean`, which holds step 1.

Archimedean step: T2 hasSum_sin_div_cube
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **`Im Li₃(e^{iθ})`.** For `0 ≤ θ ≤ 2π`,
`Σ_{n≥1} sin(nθ)/n³ = π²θ/6 − πθ²/4 + θ³/12`. -/
theorem hasSum_sin_div_cube {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    HasSum (fun n : ℕ => Real.sin (n * θ) / (n : ℝ) ^ 3)
      (π ^ 2 * θ / 6 - π * θ ^ 2 / 4 + θ ^ 3 / 12) := by
  have h := hasSum_sin_div_pow_odd one_ne_zero hθ
  rw [show 2 * 1 + 1 = 3 from rfl, bernoulliFun_three] at h
  convert h using 1
  have : π ≠ 0 := Real.pi_ne_zero
  norm_num [Nat.factorial]
  field_simp
  ring

end Polylog.Clausen
