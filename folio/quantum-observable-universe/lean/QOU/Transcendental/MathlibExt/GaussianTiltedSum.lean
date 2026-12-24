/-
  THE TILTED GAUSSIAN SUM: `∑_{n∈ℤ} e^{−an² + 2Ln} = e^{L²/a}·√(π/a)·(1 + tiny)`.

  Step 10 produced a summand of the form `e^{−au² + 2Lu}` — a Gaussian with a
  linear tilt, the tilt being `2L = 2·log(2 sin θ_k)`, which does not vanish
  because `⌊5N/6⌋` is not exactly `5N/6`.  This file evaluates that sum.

  Completing the square is the whole idea: `−au² + 2Lu = L²/a − a(u − L/a)²`,
  so a tilt is a SHIFT of the Gaussian's centre by `L/a`, plus an overall
  factor `e^{L²/a}`.  And `GaussianThetaBound` was proved uniformly in the
  shift — which is exactly why it was stated that way.  Nothing new is needed
  analytically; the tilt costs one line of algebra and an already-uniform
  estimate.

  Sizes, for the Kashaev application: `L ≈ 4.52/N` and `a ≈ √3π/N`, so
  `L²/a ≈ 3.75/N → 0` and the tilt factor `e^{L²/a} → 1`.  Meanwhile
  `√(π/a) = √(N/√3) = √N·3^{−1/4}`.  **So the model sum tends to `c_σ·√N`, and
  the tilt contributes nothing in the limit** — but it had to be carried, since
  before taking the limit it is a genuine `1 + O(1/N)` factor.

  -- Ref: [leitner2026] QOU/MathlibExt/GaussianThetaBound.lean
  -- Ref: [leitner2026] QOU/Knot/KashaevRatioExpansion.lean
-/
import QOU.Transcendental.MathlibExt.GaussianThetaBound
import QOU.Transcendental.MathlibExt.GaussianThetaBound.AbsTsumGaussianSubSqrtLe

/-!
# GaussianTiltedSum

Whole-line tilted discrete Gaussian sum via completion of the square.

Archimedean step: T3 `exp_quadratic_eq`. The remaining 4 statement(s) of this file are one per module in the `GaussianTiltedSum/` chain; import `QOU.Transcendental.MathlibExt.GaussianTiltedSum.TsumTiltedGaussianPos` for all of them.

-/

namespace MathlibExt

open Real

/-- **Completing the square.**  A linear tilt is a shift of the centre plus a
constant factor. -/
theorem exp_quadratic_eq {a L u : ℝ} (ha : a ≠ 0) :
    Real.exp (-a * u ^ 2 + 2 * L * u)
      = Real.exp (L ^ 2 / a) * Real.exp (-a * (u - L / a) ^ 2) := by
  rw [← Real.exp_add]
  congr 1
  field_simp
  ring


end MathlibExt
