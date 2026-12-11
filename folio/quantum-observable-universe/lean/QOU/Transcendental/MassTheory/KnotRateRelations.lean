import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge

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

Archimedean step: T2 fig8_linear_relation_iff_rate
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

/-- **Rationality of the limit, exactly.** `v ∈ ℚ` iff the rate tends to a rational. -/
theorem rational_iff_tendsto {s : ℕ → ℝ} {v : ℝ} (hs : Tendsto s atTop (nhds v)) :
    (∃ r : ℚ, v = r) ↔ ∃ r : ℚ, Tendsto s atTop (nhds (r : ℝ)) := by
  constructor
  · rintro ⟨r, rfl⟩; exact ⟨r, hs⟩
  · rintro ⟨r, hr⟩; exact ⟨r, tendsto_nhds_unique hs hr⟩

theorem irrational_iff_tendsto {s : ℕ → ℝ} {v : ℝ} (hs : Tendsto s atTop (nhds v)) :
    Irrational v ↔ ¬ ∃ r : ℚ, Tendsto s atTop (nhds (r : ℝ)) := by
  rw [← rational_iff_tendsto hs]
  unfold Irrational
  constructor
  · rintro h ⟨r, hr⟩; exact h ⟨r, hr.symm⟩
  · rintro h ⟨r, hr⟩; exact h ⟨r, hr.symm⟩

/-! ## 4₁: unconditional -/

open QOU.Knot.FigureEightVolume in
/-- **4₁, exact.** `a + bπ + c·Vol(4₁) = 0` iff the folded-tetrahedra tower grows at the
circle-only rate `−a/c − (b/c)π`. -/
theorem fig8_linear_relation_iff_rate {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 = 0 ↔
      Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N)) atTop
        (nhds (-(a : ℝ) / c - ((b : ℝ) / c) * π)) :=
  linear_relation_iff_tendsto tendsto_log_kashaev_vol hc

open QOU.Knot.FigureEightVolume in
/-- **4₁, exact.** `Vol(4₁)` is irrational iff the rate of the tower is not a rational number. -/
theorem fig8_irrational_iff_rate :
    Irrational VOL_4_1 ↔
      ¬ ∃ r : ℚ, Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N)) atTop
        (nhds (r : ℝ)) :=
  irrational_iff_tendsto tendsto_log_kashaev_vol

/-! ## 5₂: conditional on Ohtsuki (A) and the triangulation (D) -/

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
