import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.KnotRateRelations.LinearRelationIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.RationalIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.IrrationalIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.Fig8LinearRelationIffRate
import QOU.Transcendental.MassTheory.KnotRateRelations.Fig8IrrationalIffRate
import QOU.Transcendental.MassTheory.KnotRateRelations.FiveTwoLinearRelationIffRate

/-!
# Exact growth rates of the 4₁ and 5₂ towers, and what a relation with `π` would make them

Owner request (2026-12-04): state the "circle-only growth rate" restatement for `5₂` as well,
be exact about the rates, and formalize everything.

**Exact rates.** For a knot `K` with Kashaev tower `⟨K⟩_N`, the exact growth rate is the limit
`lim (2π/N)·log‖⟨K⟩_N‖ = Vol(K)` (the volume conjecture):

* `4₁`: proved unconditionally (`tendsto_log_kashaev_vol`), with an explicit band at every
  `N ≥ 36` (`log_kashaev_sub_vol_band`).
* `5₂`: proved from Ohtsuki's cited asymptotic (A) and the cited triangulation (D)
  (`volume_conjecture_five_two_wired`); both stay named classes with no instance.

**Rate relations are exact equivalences** (`linear_relation_iff_tendsto`, a limit is unique): for
rationals `a, b, c` with `c ≠ 0`,

  `a + bπ + c·Vol(K) = 0  ⟺  (2π/N)·log‖⟨K⟩_N‖ → −a/c − (b/c)·π`,

and `Vol(K) ∈ ℚ ⟺` the rate is a rational number. So each small rung (irrationality, linear
independence from `1, π`) is **exactly** a statement about the rate of the folded-tetrahedra
tower: a relation holds if and only if the rate is built from the circle data `1, π` alone.
For `4₁` this is unconditional (`fig8_linear_relation_iff_rate`, `fig8_irrational_iff_rate`); for
`5₂` it is conditional on Ohtsuki (A) and (D) (`fiveTwo_linear_relation_iff_rate`,
`fiveTwo_irrational_iff_rate`). Nothing here proves any relation holds or fails.

Archimedean step: T2 fiveTwo_irrational_iff_rate

The other archimedean statements of this file are a chain of modules under
`KnotRateRelations/`, one each (`qou-lean-rules` §7e).
-/

namespace QOU.Archimedean.KnotRateRelations

open Real Filter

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
