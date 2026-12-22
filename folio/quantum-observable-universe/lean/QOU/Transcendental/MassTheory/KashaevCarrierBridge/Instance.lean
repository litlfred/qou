/-
# `⟨4₁⟩_N` satisfies the leading asymptotic

Archimedean step: T3 `kashaevAsymptotic_kashaev`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md` and
`docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`. No measured value enters;
nothing is wired.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology QOU.Knot.FigureEightVolume

/-- **Instance.** `⟨4₁⟩_N` satisfies the leading asymptotic with `b = Vol(4₁)/2π`
(from `tendsto_log_kashaev_constant`). -/
theorem kashaevAsymptotic_kashaev : KashaevAsymptotic kashaev (VOL_4_1 / (2 * Real.pi)) := by
  refine ⟨fun N hN => kashaev_pos N hN, -(Real.log 3 / 4),
    fun N => Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * Real.pi)
      - 3 / 2 * Real.log N - (-(Real.log 3 / 4)), ?_, fun N _ => ?_⟩
  · simpa using tendsto_log_kashaev_constant.sub_const (-(Real.log 3 / 4))
  · ring

end QOU.Transcendental.MassTheory.KashaevCarrier
