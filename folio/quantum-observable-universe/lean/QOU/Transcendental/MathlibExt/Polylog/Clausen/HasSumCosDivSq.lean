import QOU.Transcendental.MathlibExt.Polylog.Clausen
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BernoulliFunLowDegree

/-!
# `Clausen`, step 2 of 10: `hasSum_cos_div_sq`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Clausen.lean`, which holds step 1.

Archimedean step: T2 hasSum_cos_div_sq
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-! ### `k = 1` explicitly -/

/-- **`Re Li₂(e^{iθ})`.** For `0 ≤ θ ≤ 2π`,
`Σ_{n≥1} cos(nθ)/n² = π²/6 − πθ/2 + θ²/4`. -/
theorem hasSum_cos_div_sq {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    HasSum (fun n : ℕ => Real.cos (n * θ) / (n : ℝ) ^ 2)
      (π ^ 2 / 6 - π * θ / 2 + θ ^ 2 / 4) := by
  have h := hasSum_cos_div_pow_even one_ne_zero hθ
  rw [show 2 * 1 = 2 from rfl, bernoulliFun_two] at h
  convert h using 1
  have : π ≠ 0 := Real.pi_ne_zero
  norm_num [Nat.factorial]
  field_simp
  ring

end Polylog.Clausen
