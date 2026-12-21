import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.GridDefectBracket
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Core.KashaevLevelProduct

/-!
# `EulerMaclaurinFirst`, step 5 of 5: `cell_defect_sub_midpoint_le`

Split from `QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cell_defect_sub_midpoint_le
-/


namespace QOU.Knot

open Real MeasureTheory


/-- **Midpoint refinement of the per-cell Euler–Maclaurin bracket (`qou-shrp`):**
The trapezoidal average `(h²/4)·(f'(a) + f'(a + h))` of the two endpoint envelopes
approximates the cell defect within half the bracket width `(h²/4)·(f'(a) - f'(a + h))`. -/
theorem cell_defect_sub_midpoint_le {f f' : ℝ → ℝ} {a h : ℝ} (hh : 0 < h)
    (hderiv : ∀ x ∈ Set.Icc a (a + h), HasDerivAt f (f' x) x)
    (hanti : AntitoneOn f' (Set.Icc a (a + h))) :
    |(∫ u in a..(a + h), (f (a + h) - f u)) - h ^ 2 / 4 * (f' a + f' (a + h))|
      ≤ h ^ 2 / 4 * (f' a - f' (a + h)) := by
  have hbr := cell_defect_bracket hh hderiv hanti
  rw [abs_sub_le_iff]
  constructor <;> linarith [hbr.1, hbr.2]


end QOU.Knot
