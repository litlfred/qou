import Mathlib.Tactic
import QOU.Nuclear.SiteSpacingPairDensityMean

/-!
# The one-density premises leave the spacing ratio `d/a` free (bean `qou-djv9`)

Audit `docs/audits/2026-12-19-spacing-principles.md` §Round 3. Two preregistered rounds
(`computations/probes/spacing_principles/`, `…_round2/`) tried ten principles for the site spacing `d`
in terms of the smearing range `a`; only the mean-separation Reading gives `d = 3a`.

This file proves why no derivation from the one density can exist without a further choice: two
Readings of the **same** density, under the **same** premises (the range `2a = λ̄_π` and the
exponential moment tower of `ρ₂`), give different spacings.

* `SpacingIsPairDensityMode` (class, **no instance**): `d` is the mode of the radial law
  `s²e^{−s/a}` of `ρ₂`, whose stationarity condition is `d·(2a − d) = 0`.
* `spacing_eq_two_range` (proved): with `d` regular, `d = 2a`.
* `mean_and_mode_differ` (proved, any nontrivial commutative ring with `a` regular): `3a ≠ 2a`.
* `one_density_does_not_fix_spacing` (proved): no `d` satisfies both Readings. So the premises shared
  by both do not determine `d/a`; `d = 3a` is the choice of one functional (the mean) of the density.

No measured number appears.
-/

namespace QOU.Nuclear.SpacingRatioFree

open QOU.Nuclear.SiteSpacingPairDensityMean

variable {R : Type*} [CommRing R]

/-- **Reading (no instance).** The spacing is the mode of the radial law `s²e^{−s/a}` of the
pair-folded density: `d/ds (s²e^{−s/a}) = e^{−s/a}·s·(2a − s)/a` vanishes at `s = d`. -/
class SpacingIsPairDensityMode (R : Type*) [CommRing R] (lamPi a d : R) : Prop where
  range : 2 * a = lamPi
  stationary : d * (2 * a - d) = 0

variable {lamPi a d : R}

/-- Under the mode Reading, with `d` regular, the spacing is two smearing ranges. -/
theorem spacing_eq_two_range [h : SpacingIsPairDensityMode R lamPi a d] (hd : IsRegular d) :
    d = 2 * a := by
  have h0 : d * (2 * a - d) = d * 0 := by rw [mul_zero]; exact h.stationary
  have := hd.left h0
  exact (sub_eq_zero.mp this).symm

/-- The two Readings name different lengths whenever `a` is regular. -/
theorem mean_and_mode_differ [Nontrivial R] (ha : IsRegular a) : 3 * a ≠ 2 * a := by
  intro h
  have h1 : a * 1 = a * 0 := by linear_combination h
  exact one_ne_zero (ha.left h1)

/-- **No-go.** With the moment tower, `M₂` regular, `a` regular and `d` regular, no spacing satisfies
both the mean and the mode Reading of the one density. The premises the two Readings share (range and
density) therefore do not fix `d/a`. -/
theorem one_density_does_not_fix_spacing [Nontrivial R] {moment : ℕ → R}
    (ht : IsExpMomentTower a moment) (hr : IsRegular (moment 2)) (ha : IsRegular a)
    (hd : IsRegular d) :
    ¬ (SpacingIsPairDensityMean R lamPi a d moment ∧ SpacingIsPairDensityMode R lamPi a d) := by
  rintro ⟨hmean, hmode⟩
  have h3 : d = 3 * a := spacing_eq_three_range (lamPi := lamPi) ht hr
  have h2 : d = 2 * a := spacing_eq_two_range (lamPi := lamPi) hd
  exact mean_and_mode_differ ha (h3.symm.trans h2)

end QOU.Nuclear.SpacingRatioFree
