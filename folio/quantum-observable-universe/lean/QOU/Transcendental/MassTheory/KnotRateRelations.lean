import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.VolumeConjectureFiveTwoCLiTwoExt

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

Archimedean step: T2 linear_relation_iff_tendsto (the marker formerly named `fig8_linear_relation_iff_rate`, now in the chain)

The other archimedean statements of this file are one per module in the `KnotRateRelations/` chain; import `QOU.Transcendental.MassTheory.KnotRateRelations.FiveTwoIrrationalIffRate` for all of them.
-/

namespace QOU.Archimedean.KnotRateRelations
open Real Filter

/-- **A relation fixes the rate, exactly.** For any sequence `s → v`, a linear relation
`a + bπ + c·v = 0` (`c ≠ 0`) holds iff `s → −a/c − (b/c)·π`. -/
theorem linear_relation_iff_tendsto {s : ℕ → ℝ} {v : ℝ} (hs : Tendsto s atTop (nhds v))
    {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * v = 0 ↔
      Tendsto s atTop (nhds (-(a : ℝ) / c - ((b : ℝ) / c) * π)) := by
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc
  have key : (a : ℝ) + (b : ℝ) * π + (c : ℝ) * v = 0 ↔ v = -(a : ℝ) / c - ((b : ℝ) / c) * π := by
    constructor
    · intro h; field_simp; linear_combination h
    · intro h; rw [h]; field_simp; ring
  rw [key]
  constructor
  · intro h; rwa [← h]
  · intro h; exact tendsto_nhds_unique hs h

end QOU.Archimedean.KnotRateRelations
