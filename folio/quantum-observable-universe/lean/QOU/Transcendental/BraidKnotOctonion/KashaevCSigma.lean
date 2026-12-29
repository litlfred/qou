/-
  `hc`, DERIVED.

  `OneLoopPrefactorInvariance` proves the algebra downstream of the saddle from
  a hypothesis

      hc : c² · |cot θ| = (2 sin θ)²

  and its header records that nobody had derived that hypothesis from the
  analytic theorems.  This file derives it.

  The whole content is that the asymptotics of steps 7–19 produce the constant
  in a specific SHAPE:

      c_σ(θ) = (2 sin θ) · |cot θ|^{−1/2}
                  ↑              ↑
      Stirling factor      Gaussian width

  the first from step 7's `log(2N sin θ_{k*})`, the second from steps 12–19's
  `√(π/a)` at `a = π|cot θ|/N`.  Square that and multiply by `|cot θ|` and the
  Hessian cancels: `hc` is not a coincidence about `4₁`, it is the statement
  that `c_σ` is a Stirling factor over a square-rooted Hessian, which is what
  every Laplace-method constant is.

  `stirling_mul_gaussWidth` is the link back to the analysis — the exact
  identity showing the two ingredients combine to `c_σ·N^{3/2}`.

  -- Ref: [leitner2026] QOU/OneLoopPrefactorInvariance.lean
  -- Ref: [leitner2026] QOU/Knot/KashaevAsymptoticBounds.lean

Archimedean step: T2 cSigma_saddle (the one-loop constant 3^{-1/4} at the saddle).

Archimedean step: T3 `cSigma_sq_mul_abs_cot`. The remaining 7 statement(s) of this file are one per module in the `KashaevCSigma/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.CSigmaPowFourMulSqAbsCotDivTwo` for all of them.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevAsymptoticBounds
import QOU.Transcendental.BraidKnotOctonion.KashaevAsymptoticBounds.KashaevBoundsOfModel
import QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance

namespace QOU.Knot.FigureEightVolume

open Real

/-- **The one-loop constant, in the shape the asymptotics produce it.**
Stirling factor over the square root of the Hessian. -/
noncomputable def cSigma (θ : ℝ) : ℝ :=
  2 * Real.sin θ / Real.sqrt |Real.cos θ / Real.sin θ|

/-- **`hc`, derived.**  The Hessian cancels between the two ingredients.

This is the hypothesis `OneLoopPrefactorInvariance` assumed; it is an identity
for the `c_σ` the analysis actually produces, at any angle where `cot θ ≠ 0`.
Nothing about `4₁` enters. -/
theorem cSigma_sq_mul_abs_cot {θ : ℝ} (hcot : Real.cos θ / Real.sin θ ≠ 0) :
    cSigma θ ^ 2 * |Real.cos θ / Real.sin θ| = (2 * Real.sin θ) ^ 2 := by
  have habs : 0 < |Real.cos θ / Real.sin θ| := abs_pos.mpr hcot
  unfold cSigma
  rw [div_pow, Real.sq_sqrt habs.le]
  field_simp

/-! ### The other hypothesis, `hτ`

`c_σ` is defined by the asymptotics, while the 1-loop invariant `τ` is defined by
the gluing equations of an ideal triangulation. So `|τ| = |cot θ*|/2` compares two
independent constructions. It is `norm_oneLoop_figureEight` in
`KashaevCSigma/NormOneLoopFigureEight.lean`. -/

end QOU.Knot.FigureEightVolume
