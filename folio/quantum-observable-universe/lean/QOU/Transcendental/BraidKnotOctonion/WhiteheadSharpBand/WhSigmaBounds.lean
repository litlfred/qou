import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.NegTwoMulDivLePsi

/-!
# `WhiteheadSharpBand`, step 8 of 24: `whSigma_bounds`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 whSigma_bounds
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ### The discrete log-ratio -/

/-- The half-angle `σ_M = (M+1)h/2 = π/4 + h/4`. -/
noncomputable def whSigma (M : ℕ) : ℝ := ((M : ℝ) + 1) * (π / ((2 * M + 1 : ℕ) : ℝ)) / 2

/-- The offset `t_k = (2k+1−M)h/2`. -/
noncomputable def whOffset (M k : ℕ) : ℝ :=
  (2 * (k : ℝ) + 1 - M) * (π / ((2 * M + 1 : ℕ) : ℝ)) / 2

/-- The global curvature constant `κ_N = sin 2σ / sin²σ`. -/
noncomputable def whCurv (M : ℕ) : ℝ := Real.sin (2 * whSigma M) / Real.sin (whSigma M) ^ 2

theorem whSigma_bounds (M : ℕ) : π / 4 ≤ whSigma M ∧ whSigma M ≤ π / 2 := by
  have hsum : 2 * whSigma M = π / 2 + π / ((2 * M + 1 : ℕ) : ℝ) / 2 := by
    have h0 := QOU.Core.WhiteheadBand.half_sum_shift M π (π / ((2 * M + 1 : ℕ) : ℝ))
      (by push_cast; exact mul_div_cancel₀ π (by positivity))
    unfold whSigma; linarith
  have hpi := Real.pi_pos
  have hN : (1:ℝ) ≤ ((2 * M + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : 1 ≤ 2 * M + 1)
  have h : π / ((2 * M + 1 : ℕ) : ℝ) ≤ π := div_le_self hpi.le hN
  have h0 : 0 ≤ π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
