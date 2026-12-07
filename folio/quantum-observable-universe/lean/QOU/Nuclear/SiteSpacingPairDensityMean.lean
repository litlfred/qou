import Mathlib.Tactic
import QOU.Nuclear.CoulombSiteSum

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
(`tower_of_closed_form`; the closed form is proved over `ℝ` in
`QOU/Transcendental/Nuclear/PairDensityMomentsReal.lean`).

* `SpacingIsPairDensityMean` (class, **no instance**): the Reading that the spacing is the mean
  separation of that one density, `d·M 2 = M 3` (the `4π` and the normalisation cancel).
* `spacing_eq_three_range` (proved, any commutative ring, given the tower and `M 2` regular):
  `d = 3a`.
* `two_spacing_eq` (proved): with the range premise, `2d = 3λ̄_π`, the `spacing` field of
  `SitePackedCharge`; `sitePackedCharge_of_mean` builds that class from the Reading. So that field is no longer a separate premise: it follows from the range
  and the mean-separation Reading.

The mean is a choice among functionals of the same density: its mode and `⟨1/r⟩⁻¹` are `2a = λ̄_π`
its r.m.s. is `2√3·a`, and its median is the root `x` of `e^{−x}(1 + x + x²/2) = 1/2`, `x = r/a`
(probe T4). Only the mean gives `3/2`. No measured number appears.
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

/-- A closed form `M n = a^{n+1}·n!` is a divided-power tower. -/
theorem tower_of_closed_form {a : R} {M : ℕ → R}
    (h : ∀ n : ℕ, M n = a ^ (n + 1) * (n.factorial : R)) :
    IsExpMomentTower a M := by
  intro n
  rw [h, h, Nat.factorial_succ]
  push_cast
  ring

/-- Under the closed form, `M 2 = 2·a³` is regular when `a` and `2` are. -/
theorem moment_two_regular_of_closed_form {a : R} {M : ℕ → R}
    (h : ∀ n : ℕ, M n = a ^ (n + 1) * (n.factorial : R)) (ha : IsRegular a)
    (h2 : IsRegular (2 : R)) : IsRegular (M 2) := by
  rw [h]
  have : ((Nat.factorial 2 : ℕ) : R) = 2 := by norm_num [Nat.factorial]
  rw [this]
  exact (ha.pow _).mul h2

/-- **Reading (no instance).** The nearest-neighbour site spacing is the mean separation of the
pair-folded charge density whose Coulomb potential the site sum uses: `d·M₂ = M₃`, with
`Mₙ` the radial moments of `e^{−r/a}` and `2a = λ̄_π`. The lengths and moments are parameters. -/
class SpacingIsPairDensityMean (R : Type*) [CommRing R] (lamPi a d : R) (moment : ℕ → R) :
    Prop where
  range : 2 * a = lamPi
  spacing_is_mean : d * moment 2 = moment 3

variable {lamPi a d : R} {moment : ℕ → R}

/-- Under the Reading, the spacing is three smearing ranges. -/
theorem spacing_eq_three_range [h : SpacingIsPairDensityMean R lamPi a d moment]
    (ht : IsExpMomentTower a moment) (hr : IsRegular (moment 2)) : d = 3 * a := by
  apply hr.right
  simp only
  rw [h.spacing_is_mean, moment_three ht]

/-- Under the Reading, `2d = 3λ̄_π`: the `spacing` field of `SitePackedCharge`. -/
theorem two_spacing_eq [h : SpacingIsPairDensityMean R lamPi a d moment]
    (ht : IsExpMomentTower a moment) (hr : IsRegular (moment 2)) :
    2 * d = 3 * lamPi := by
  rw [spacing_eq_three_range (lamPi := lamPi) (d := d) ht hr, ← h.range]
  ring

open QOU.Nuclear.CoulombSiteSum in
/-- The Reading, the moment tower and the site-sum mirror law give `SitePackedCharge`: its
`spacing` and `range` fields are no longer separate premises. -/
theorem sitePackedCharge_of_mean [h : SpacingIsPairDensityMean R lamPi a d moment]
    (ht : IsExpMomentTower a moment) (hr : IsRegular (moment 2)) {pairSum : ℕ → R}
    {mirror : ℕ → ℕ → R}
    (hm : ∀ A Z : ℕ, (A * (A - 1 : R)) * mirror A Z = 2 * Z * pairSum A) :
    SitePackedCharge R lamPi d a pairSum mirror :=
  ⟨two_spacing_eq ht hr, h.range, hm⟩

end QOU.Nuclear.SiteSpacingPairDensityMean
