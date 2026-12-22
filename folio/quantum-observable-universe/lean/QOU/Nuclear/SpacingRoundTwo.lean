import Mathlib.Tactic
import QOU.Nuclear.SiteSpacingPairDensityMean

/-!
# Round 2 of the site-spacing principles (bean `qou-djv9`)

Preregistration `computations/probes/spacing_principles_round2/PREREGISTRATION.md`; exact checks in
`probe.py` beside it. Three candidate principles for the spacing `d` in terms of the smearing range `a`:

* **R1, harmonic bond.** `d` is the rest length minimising the mean spring energy `⟨(r − d)²⟩` over the
  pair-folded density. Its normal equation is `d·M₂ = M₃`, the same equation as the mean-separation
  Reading, so it gives `d = 3a` (`spacing_eq_three_range_of_harmonic`). It is a second Reading: no block
  of the corpus states a harmonic bond law in the separation. `SpacingIsHarmonicRestLength` has no
  instance.
* **R2, self-consistency.** Two nucleons smeared about sites `D` apart have mean separation
  `f(D) = D + a·e^{−x}(4(eˣ − 1) − x)/x`, `x = D/a` (probe T2, exact). The excess is positive for every
  `x > 0` (`QOU.Transcendental.Nuclear.SpacingRoundTwoReal.mean_separation_excess_pos`; the algebraic
  step is `four_mul_sub_one_sub_pos` below), so `f(d) = d` has no solution. Its limit at `D → 0` is
  `3a`: the mean-separation Reading is the separation of two nucleons smeared about one point.
* **R3, entropy volume.** Cell volume `d³/√2` equal to the entropy volume `8πe³a³` of the pair-folded
  density gives `d³ = 8√2·π·e³·a³`, about `8.94³·a³`, never `27a³`
  (`QOU.Transcendental.Nuclear.SpacingRoundTwoReal.entropy_cell_ne_three`).

No measured number appears.
-/

namespace QOU.Nuclear.SpacingRoundTwo

open QOU.Nuclear.SiteSpacingPairDensityMean

section Harmonic

variable {R : Type*} [CommRing R]

/-- **Reading (no instance).** The spacing is the rest length of a harmonic bond averaged over the
pair-folded density: the derivative of `⟨(r − d)²⟩ = M₄ − 2d·M₃ + d²·M₂` (up to the common
normalisation) in `d` vanishes, `2·(d·M₂ − M₃) = 0`. -/
class SpacingIsHarmonicRestLength (R : Type*) [CommRing R] (lamPi a d : R) (moment : ℕ → R) :
    Prop where
  range : 2 * a = lamPi
  normal_equation : 2 * (d * moment 2 - moment 3) = 0

variable {lamPi a d : R} {moment : ℕ → R}

/-- With `2` regular, the harmonic rest-length Reading is the mean-separation Reading. -/
theorem mean_of_harmonic [h : SpacingIsHarmonicRestLength R lamPi a d moment]
    (h2 : IsRegular (2 : R)) : SpacingIsPairDensityMean R lamPi a d moment where
  range := h.range
  spacing_is_mean := by
    have h0 := h.normal_equation
    have : d * moment 2 - moment 3 = 0 := h2.left (by simpa using h0)
    exact sub_eq_zero.mp this

/-- Under the harmonic rest-length Reading, the spacing is three smearing ranges. -/
theorem spacing_eq_three_range_of_harmonic [SpacingIsHarmonicRestLength R lamPi a d moment]
    (h2 : IsRegular (2 : R)) (ht : IsExpMomentTower a moment) (hr : IsRegular (moment 2)) :
    d = 3 * a := by
  haveI := mean_of_harmonic (lamPi := lamPi) (a := a) (d := d) (moment := moment) h2
  exact spacing_eq_three_range (lamPi := lamPi) ht hr

end Harmonic

section Excess

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Algebraic step of R2: if `E ≥ 1 + x` and `x > 0` then `4(E − 1) − x > 0`. -/
theorem four_mul_sub_one_sub_pos {x E : R} (hx : 0 < x) (hE : 1 + x ≤ E) :
    0 < 4 * (E - 1) - x := by
  linarith

end Excess

end QOU.Nuclear.SpacingRoundTwo
