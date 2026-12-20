import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `FigureEightVolumeLiterature`, step 1 of 2: `log_kashaev_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeLiterature` so that each module
carries one archimedean step (owner card 2026-12-11, "Core moves, then split per precedent").

Archimedean step: T2 log_kashaev_nonneg
-/

namespace QOU.Knot.FigureEightVolume

/-- `log ⟨4₁⟩_N ≥ 0` for `N ≥ 1` — sorry-free glue from the `kashaev_ge_one` floor. -/
theorem log_kashaev_nonneg (N : ℕ) (hN : 1 ≤ N) : 0 ≤ Real.log (kashaev N) :=
  Real.log_nonneg (kashaev_ge_one N hN)

end QOU.Knot.FigureEightVolume
