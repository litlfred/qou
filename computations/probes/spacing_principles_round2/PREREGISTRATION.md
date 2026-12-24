# Preregistration, round 2: can d = 3a be derived? (bean qou-djv9)

Written 2026-12-19 before any code in this directory ran. Owner asked "Also d=3a" after round 1
(`computations/probes/spacing_principles/`), where only the control P7 (d = ⟨r⟩₂, the existing Reading
`SpacingIsPairDensityMean`) gave 3a and the volume rules were excluded by π² ∉ ℚ (now proved in Lean).

## Literature (first)

* EXAFS "apparent bond length": the mean distance ⟨|x_i − x_j|⟩ exceeds the distance |⟨x_i⟩ − ⟨x_j⟩|
  between mean positions, by the perpendicular spread (Fornasini et al., J. Phys. Condens. Matter 2001;
  Jensen's inequality for the norm). Not held in the library; used as a definition.
* Least squares: the constant d minimising ⟨(r − d)²⟩ is ⟨r⟩ (any textbook).
* Differential entropy of a density, h = −∫ρ ln ρ; e^h is its "entropy volume" (Cover–Thomas ch. 8).
* Corpus: no block states a harmonic bond law in the separation (grep "harmonic", "stiffness" in
  nuclear-interactions: only quadrupole shape stiffness). Prior bond-length negatives: PR 12063, 12152, 12349
  (bean qou-mbfv): Morse, Fermi-pressure and cluster-expansion routes give no d = 3/2 λ̄_π.

## Candidate principles (fixed now, none added afterwards)

ρ₂ = e^{−r/a}/(8πa³) (unit mass), radial law p(s) = s² e^{−s/a}/(2a³). FCC cell volume d³/√2.

| id | principle | equation |
|---|---|---|
| R1 | harmonic bond: d is the rest length minimising the mean spring energy over ρ₂ | d = argmin ⟨(r − d)²⟩₂ |
| R2 | self-consistency: two nucleons smeared (each Y_a) about sites d apart have mean separation d | f(d) = d, f(D) = E\|D + y\|, y ~ ρ₂ |
| R3 | cell volume = entropy volume of ρ₂ | d³/√2 = exp(−∫ρ₂ ln ρ₂) |

## Tests (exact sympy; floats only for display)

* T1 R1: closed-form minimiser.
* T2 R2: closed form of f(D) − D; whether it has a root D ≥ 0.
* T3 R3: closed form of d/a; whether it equals 3.

## Verdicts fixed now

* R1 gives 3a by construction (least squares = mean). Verdict: it moves the Reading from "d is the mean" to
  "the bond is harmonic in the separation"; that premise is not in the corpus, so R1 is a second Reading,
  not a derivation. Recorded as a Lean class with the reduction proved, no instance.
* R2: if f(D) − D > 0 for every D ≥ 0, R2 has no solution, and P7 is identified as the separation of two
  nucleons smeared about ONE point (f(0) = 3a). Structural (scope b, invariant: strict Jensen for the norm
  of a non-degenerate spherical law), proved in Lean if feasible.
* R3: d = 3a or not, from the closed form; excluded by an exact inequality if not.
* Not allowed afterwards: adding a candidate, mixing two, or ranking by closeness to 3a or to data.
