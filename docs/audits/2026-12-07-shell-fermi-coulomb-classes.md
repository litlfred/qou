# Shell, Fermi and Coulomb conditional classes: what derives and what stays a Reading (2026-12-07)

Thread "Derive the shell, Fermi and Coulomb classes". Inventory rows A4, A11, A12, A13, C3 of
`/mnt/project-files/mass-binding-conditionals-2026-12-07/inventory.md`. Bean `qou-mbfv`. No number moves.

## Literature (first)

* Fourier pair: the normalised Yukawa `Y_a = e^{−r/a}/(4πa²r)` has transform `1/(1+a²k²)`; its self-convolution
  is the exponential (Slater 1s) density `e^{−r/a}/(8πa³)`, transform `1/(1+a²k²)²`.
* Hydrogen 1s: `⟨r⟩ = (3/2)a₀` for `|ψ|² ∝ e^{−2r/a₀}`, the same `Γ(4)/Γ(3) = 3`.
* Fermi gas level density `g(ε_F) = 3N/(2ε_F)` (Bohr–Mottelson I, §2-1); the spacing `8ε_F/(3A)` for doubly
  occupied levels of one species is the textbook value.
* FCC nuclear models (Cook; Dallacasa) put nearest neighbours at about 2.0 fm. Comparison only.

## A13 / C3: the site spacing d (classes `SitePackedCharge`, `OneDensity`)

Preregistered (`computations/probes/one_density_spacing/PREREGISTRATION.md`, committed before the probe ran).
Exact sympy results (`spacing.witness.json`):

| Test | Result |
|---|---|
| T1 `Y_a * Y_a = e^{−r/a}/(8πa³)` | holds |
| T2 unit mass, `⟨r⟩ = 3a` | holds |
| T3 Coulomb potential of that density = the site sum's pair potential `(1/r)[1 − e^{−r/a}(1 + r/2a)]` | holds |
| T4 other functionals of the same density | mode `2a`, `⟨1/r⟩⁻¹ = 2a`, rms `2√3·a`, median the root of `e^{−x}(1 + x + x²/2) = 1/2`, `x = r/a` |

Verdict (fixed in the preregistration): **reduction, scope (a).** The site sum already builds its pair potential
from the pair-folded density `ρ₂ = Y_a * Y_a`. Its mean radius is exactly `3a`, and with the owner-ruled range
`2a = λ̄_π` that is `d = (3/2)λ̄_π`. So the two lengths of `SitePackedCharge` become one premise beyond the range:
"the spacing is the mean separation of `ρ₂`" (Reading). The choice of the mean is the open part: the mode and
`⟨1/r⟩⁻¹` give `d = λ̄_π` instead. The heavy mirror pairs want `d ≈ 1.37–1.45 λ̄_π`; that number was not used.
`c_fcc = (3/(4π√2))^{1/3}·(3/2)` is the FCC ball at the same `d`, so `OneDensity`'s core coefficient reduces the same way.

Lean (sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound`):
* `QOU/Nuclear/SiteSpacingPairDensityMean.lean`: `SpacingIsPairDensityMean` (Reading, no instance); `two_spacing_eq`:
  `2d = 3λ̄_π` in any commutative ring, given the moment tower `M(n+1) = (n+1)·a·M n` and `M 2` regular.
  `tower_of_closed_form`, `moment_two_regular_of_closed_form`: the closed form gives both hypotheses.
* `QOU/Transcendental/Nuclear/PairDensityMomentsReal.lean`: over ℝ, `Mₙ = n!·a^{n+1}` (its one theorem).
  Archimedean step T3 `Real.integral_rpow_mul_exp_neg_mul_Ioi`.

## A11: `FermiSpacing`

`QOU/Nuclear/FermiSpacingFromWeylCount.lean` (sorry-free, division-free, any commutative ring): a count `N = C·k³`
with energy `ε = u·k²` obeys `2εN' = 3N`; with `A/4` levels per species and `d = 1/N'` this is `d·(3A) = 8ε`, the
class's `spacing_eq`. The numerals 3 and 8 are forced by dimension 3, quadratic dispersion and two spin states.
What stays a premise: one `ε` for all nuclei (true when the density is `A`-independent, the A13 question; the
producer reads `ε_F` at `r₀ = c_fcc·λ̄_π`) and `correction_eq` (the missing binding is the ladder energy).

## A4 `ShellTerm` and A12 `PairBonus`

Both were attacked today with negatives, merged: #12646 (spin-orbit 1/2, no universal half; Thomas profile
negative; N43) and #12654 (pairing: corpus BCS and the exact orbit tower, both negative on the A-shape). No new
route here. The one new link: the shell well's surface range `λ̄_π/2` is the same `a` as the charge smearing, and
now `d = 3a`, so the one-density column rests on the owner-ruled range plus the mean-separation Reading.

## Finding: the "no instance" classes are satisfiable by trivial data

`PairBonus`, `OneDensity` and `SitePackedCharge` carry their lengths and corrections as free fields, so each has a
trivial instance over ℚ (checked with lean-direct: `P = 0`, `correction = 0`; or `lamPi = 2, a = 1, d = 3`
with zero pair sums). `FermiSpacing` and `ShellTerm` have the same shape. "No instance" therefore does not mark an
open state: the conjecture's content (that the scored row's numbers are these fields) lives in the producer, not
in Lean. The fix is to make the lengths and the correction parameters of the class, fixed to the corpus
definitions, so that only the Reading is a field (the pattern of `qou-lean-rules` §"The carrier must assert
something").

**Applied (owner card 2026-12-07 07:46Z, "Do all of these").** All five classes now take their lengths,
energies and corrections as class parameters and are `Prop`-valued, so an instance is a claim about the
numbers a row uses, not a choice of them: `PairBonus R P correction`, `FermiSpacing R epsF spacing correction`,
`OneDensity K lamPi a core coulombRadius shellRadius ladderRadius`, `SitePackedCharge R lamPi d a pairSum mirror`,
`ShellTerm F lam q range spinOrbit shellEnergy depth placeBinding binding` (and the new
`SpacingIsPairDensityMean R lamPi a d moment`). Every theorem under them still checks, sorry-free.
`sitePackedCharge_of_mean` builds `SitePackedCharge` from the mean-separation Reading, so its `spacing` and
`range` fields are no longer separate premises.
