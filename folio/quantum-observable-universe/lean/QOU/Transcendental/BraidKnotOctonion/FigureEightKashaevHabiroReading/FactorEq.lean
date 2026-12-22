import QOU.Transcendental.BraidKnotOctonion.FigureEightKashaevHabiroReading
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# `FigureEightKashaevHabiroReading`, step 2 of 3: `factor_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightKashaevHabiroReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 factor_eq
-/


namespace QOU.Transcendental.FigureEightKashaevHabiroReading

open Polynomial QCalculus.HabiroSeries QOU.Knot.FigureEightVolume


/-- One factor: `(1 - ζ^{-j})(1 - ζ^j) = 2 - 2 cos(2πj/N)`. -/
theorem factor_eq (N j : ℕ) :
    (1 - (zeta N)⁻¹ ^ j) * (1 - zeta N ^ j) =
      ((2 - 2 * Real.cos (2 * Real.pi * j / N) : ℝ) : ℂ) :=
  kashaev_factor_eq N j


end QOU.Transcendental.FigureEightKashaevHabiroReading
