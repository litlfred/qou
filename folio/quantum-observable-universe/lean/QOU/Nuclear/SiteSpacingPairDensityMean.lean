import Mathlib.Tactic

/-!
# The site spacing is three smearing ranges: `d = 3a`, so `2d = 3λ̄_π`

Preregistration `computations/probes/one_density_spacing/PREREGISTRATION.md` (bean `qou-mbfv`);
exact checks in `spacing_probe.py` beside it.

`SitePackedCharge` (`QOU/Nuclear/CoulombSiteSum.lean`) assumes two lengths: the smearing range `a`
with `2a = λ̄_π` (owner-ruled `CrossingStrandBondRangeHypothesis` read at two strands) and the
nearest-neighbour spacing `d` with `2d = 3λ̄_π`, which the corpus states without derivation
(`ℓ_bond` in `observations/alpha-decay-gamow-tunneling.md`). The site sum's pair potential
`(1/r)[1 − e^{−r/a}(1 + r/2a)]` is the Coulomb potential of the pair-folded density
`ρ₂ = Y_a * Y_a = e^{−r/a}/(8πa³)` (probe T1, T3, exact). Its radial moments
`M n = ∫₀^∞ rⁿ e^{−r/a} dr = n!·a^{n+1}` form a divided-power tower, `M (n+1) = (n+1)·a·M n`
(proved over `ℝ` in `QOU/Transcendental/Nuclear/PairDensityMomentsReal.lean`).

* `SpacingIsPairDensityMean` (class, **no instance**): the Reading that the spacing is the mean
  separation of that one density, `d·M 2 = M 3` (the `4π` and the normalisation cancel).
* `spacing_eq_three_range` (proved, any commutative ring, given the tower and `M 2` regular):
  `d = 3a`.
* `two_spacing_eq` (proved): with the range premise, `2d = 3λ̄_π`, the `spacing` field of
  `SitePackedCharge`. So that field is no longer a separate premise: it follows from the range
  and the mean-separation Reading.

The mean is a choice among functionals of the same density: its mode and `⟨1/r⟩⁻¹` are `2a = λ̄_π`
and its r.m.s. is `2√3·a` (probe T4). Only the mean gives `3/2`. No measured number appears.
-/

namespace QOU.Nuclear.SiteSpacingPairDensityMean

variable {R : Type*} [CommRing R]

/-- The radial moments of `e^{−r/a}` form a divided-power tower: `M (n+1) = (n+1)·a·M n`. -/
def IsExpMomentTower (a : R) (M : ℕ → R) : Prop :=
  ∀ n : ℕ, M (n + 1) = ((n : R) + 1) * a * M n

theorem moment_three {a : R} {M : ℕ → R} (h : IsExpMomentTower a M) : M 3 = 3 * a * M 2 := by
  have := h 2
  norm_num at this
  linear_combination this

/-- **Reading (no instance).** The nearest-neighbour site spacing is the mean separation of the
pair-folded charge density whose Coulomb potential the site sum uses: `d·M₂ = M₃`, with
`Mₙ` the radial moments of `e^{−r/a}` and `2a = λ̄_π`. -/
class SpacingIsPairDensityMean (R : Type*) [CommRing R] where
  /-- the pion length `λ̄_π` (CAL-3) -/
  lamPi : R
  /-- smearing range of one site charge -/
  a : R
  /-- nearest-neighbour site spacing -/
  d : R
  /-- radial moments `Mₙ = ∫₀^∞ rⁿ e^{−r/a} dr` of the pair-folded density -/
  moment : ℕ → R
  range : 2 * a = lamPi
  spacing_is_mean : d * moment 2 = moment 3

/-- Under the Reading, the spacing is three smearing ranges. -/
theorem spacing_eq_three_range [h : SpacingIsPairDensityMean R]
    (ht : IsExpMomentTower h.a h.moment) (hr : IsRegular (h.moment 2)) : h.d = 3 * h.a := by
  apply hr.right
  simp only
  rw [h.spacing_is_mean, moment_three ht]

/-- Under the Reading, `2d = 3λ̄_π`: the `spacing` field of `SitePackedCharge`. -/
theorem two_spacing_eq [h : SpacingIsPairDensityMean R]
    (ht : IsExpMomentTower h.a h.moment) (hr : IsRegular (h.moment 2)) :
    2 * h.d = 3 * h.lamPi := by
  rw [spacing_eq_three_range ht hr, ← h.range]
  ring

end QOU.Nuclear.SiteSpacingPairDensityMean
