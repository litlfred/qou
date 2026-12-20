import QOU.Transcendental.MassTheory.KnotRateRelations.FiveTwoLinearRelationIffRate
import QOU.Transcendental.MassTheory.KnotRateRelations
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.VolumeConjectureFiveTwoCLiTwoExt

/-!
# `KnotRateRelations`, step 7 of 7: `fiveTwo_irrational_iff_rate`

Split from `QOU.Transcendental.MassTheory.KnotRateRelations` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KnotRateRelations.lean`, which holds step 1.

Archimedean step: T2 fiveTwo_irrational_iff_rate
-/

namespace QOU.Archimedean.KnotRateRelations
open Real Filter
/-! ## 5₂: conditional on Ohtsuki (A) and the triangulation (D) -/

open QOU.Archimedean.FiveTwoOhtsukiBridge _root_.BlochWignerLobachevsky

/-- **5₂, exact (conditional).** `Vol(5₂)` is irrational iff the `5₂` rate is not rational. -/
theorem fiveTwo_irrational_iff_rate
    (Li₂ : ℂ → ℂ) (kashaev : ℕ → ℂ) (y ζ ω : ℂ) (vol : ℝ)
    [OhtsukiAsymptotic kashaev y ζ ω]
    [FiveTwoTriangulation ((starRingEnd ℂ) (1 / y)) vol]
    (hbw : IsKummerAtOhtsukiArgs Li₂ y) (hone : (Li₂ 1).im = 0)
    (hζ : ζ = ohtsukiSum Li₂ y / (2 * (Real.pi : ℂ) * Complex.I)) :
    Irrational vol ↔
      ¬ ∃ r : ℚ, Tendsto (fun N : ℕ => (2 * π / N) * Real.log ‖kashaev N‖) atTop
        (nhds (r : ℝ)) :=
  irrational_iff_tendsto (volume_conjecture_five_two_wired Li₂ kashaev y ζ ω vol hbw hone hζ)

end QOU.Archimedean.KnotRateRelations
