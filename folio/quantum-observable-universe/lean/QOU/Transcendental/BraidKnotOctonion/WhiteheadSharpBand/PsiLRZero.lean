import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.SinReflect

/-!
# `WhiteheadSharpBand`, step 4 of 24: `psiLR_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T1 psiLR_zero
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 3 — strong log-concavity with explicit constants -/

/-- The log-ratio function `ψ(s) = log sin(σ − s) − log sin(σ + s)`. -/
noncomputable def psiLR (σ s : ℝ) : ℝ :=
  Real.log (Real.sin (σ - s)) - Real.log (Real.sin (σ + s))

theorem psiLR_zero (σ : ℝ) : psiLR σ 0 = 0 := by
  simp [psiLR]

end QOU.Knot.FigureEightVolume
