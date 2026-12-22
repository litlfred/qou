import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import BraidKnotOctonion.NeumannZagierParity
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `FigureEightComplexVolume`, step 2 of 4: `a₂_re`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 a₂_re
-/


namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real


@[simp] theorem a₂_re : a₂.re = 0 := rfl


end QOU.Knot.FigureEightComplexVolume
