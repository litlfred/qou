/-
# The finite sum is the corpus `kashaev`

Archimedean step: T3 `kashaevSum_eq_kashaev`.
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

theorem kashaevSum_eq_kashaev (N : ℕ) : kashaevSum N = kashaev N := by
  rw [kashaev_eq_sum]
  rfl

end QOU.Transcendental.MassTheory.KashaevCarrier
