import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.KnotRateRelations.LinearRelationIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.RationalIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.IrrationalIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.Fig8LinearRelationIffRate
import QOU.Transcendental.MassTheory.KnotRateRelations.Fig8IrrationalIffRate

/-!
# `fiveTwo_linear_relation_iff_rate`

One link of `QOU.Transcendental.MassTheory.KnotRateRelations`:
Exact growth rates of the 4₁ and 5₂ towers, and what a relation with `π` would make them.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 fiveTwo_linear_relation_iff_rate
-/

namespace QOU.Archimedean.KnotRateRelations
open Real Filter
open QOU.Archimedean.FiveTwoOhtsukiBridge _root_.BlochWignerLobachevsky

/-- **5₂, exact (conditional).** Under Ohtsuki's asymptotic and the triangulation, a relation
`a + bπ + c·Vol(5₂) = 0` holds iff the `5₂` tower grows at the circle-only rate. -/
theorem fiveTwo_linear_relation_iff_rate
    (Li₂ : ℂ → ℂ) (kashaev : ℕ → ℂ) (y ζ ω : ℂ) (vol : ℝ)
    [OhtsukiAsymptotic kashaev y ζ ω]
    [FiveTwoTriangulation ((starRingEnd ℂ) (1 / y)) vol]
    (hbw : IsKummerAtOhtsukiArgs Li₂ y) (hone : (Li₂ 1).im = 0)
    (hζ : ζ = ohtsukiSum Li₂ y / (2 * (Real.pi : ℂ) * Complex.I))
    {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * vol = 0 ↔
      Tendsto (fun N : ℕ => (2 * π / N) * Real.log ‖kashaev N‖) atTop
        (nhds (-(a : ℝ) / c - ((b : ℝ) / c) * π)) :=
  linear_relation_iff_tendsto
    (volume_conjecture_five_two_wired Li₂ kashaev y ζ ω vol hbw hone hζ) hc

end QOU.Archimedean.KnotRateRelations
