/-
# ħ-derivative reading of `⟨4₁⟩_N` carries `Vol/ħ²`

Archimedean step: T3 `tendsto_hbar_derivative_kashaev`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md` and
`docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`. No measured value enters;
nothing is wired.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.MassTheory.KashaevCarrierBridge.Instance
import QOU.Transcendental.MassTheory.KashaevCarrier.HbarDerivative

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology QOU.Knot.FigureEightVolume

theorem tendsto_hbar_derivative_kashaev :
    Tendsto (fun N : ℕ =>
      (Real.log (kashaev (N + 1)) - Real.log (kashaev N)) * ((N : ℝ) * (N + 1) / (2 * Real.pi))
        / (N : ℝ) ^ 2) atTop (𝓝 (VOL_4_1 / (2 * Real.pi) / (2 * Real.pi))) :=
  (kashaevAsymptotic_kashaev).tendsto_hbar_derivative

end QOU.Transcendental.MassTheory.KashaevCarrier
