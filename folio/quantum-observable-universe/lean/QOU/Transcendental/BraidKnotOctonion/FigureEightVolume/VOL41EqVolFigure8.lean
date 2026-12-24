import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.KashaevPos

/-!
# `FigureEightVolume`, step 11 of 12: `VOL_4_1_eq_vol_figure_8`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T1 VOL_4_1_eq_vol_figure_8
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The figure-eight hyperbolic volume constant, EXACT:
    `Vol(4_1) = 2·Cl₂(π/3) = 6·Λ(π/3) ≈ 2.0299` — twice the Clausen value at
    the Thurston ideal-tetrahedron angle (2 regular ideal tetrahedra of shape
    `e^{iπ/3}`, each of volume `Cl₂(π/3)`).

    STATEMENT-REPAIR NOTE (2026-07-26, bean qou-yf47). This was previously
    the rational decimal `2.029883212819307250011597804990` — which, as of the
    2026-08-30 correction below, is now known to have been not merely truncated
    but WRONG from its 21st significant figure. The note is left with the value
    it actually carried; a historical record that silently adopts a later
    correction stops being a record. -/
noncomputable def VOL_4_1 : ℝ := 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)

/-- `VOL_4_1` agrees with the Clausen-filler volume carrier
    `Vol_figure_8 = 2·Cl₂(π/3)` definitionally. -/
theorem VOL_4_1_eq_vol_figure_8 : VOL_4_1 = ClausenFunctionMathlibFiller.Vol_figure_8 := rfl

end QOU.Knot.FigureEightVolume
