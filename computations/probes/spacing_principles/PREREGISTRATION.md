# Preregistration: does any principle other than "the mean" force the site spacing d = 3a? (bean qou-djv9)

Written 2026-12-19 before any code in this directory ran. Thread "Derive the unbonded-contact binding weight"
(second task, bean qou-djv9).

## Question

`SpacingIsPairDensityMean` (`QOU/Nuclear/SiteSpacingPairDensityMean.lean`, no instance) reduces the site spacing
to one Reading: d is the mean separation ⟨r⟩ of the pair-folded density ρ₂ = Y_a * Y_a = e^{−r/a}/(8πa³), so
d = 3a and 2d = 3λ̄_π (with the owner-ruled range 2a = λ̄_π). That file already lists the other functionals of
ρ₂ (mode 2a, ⟨1/r⟩⁻¹ 2a, rms 2√3a, median). This probe asks a different question: is there a **principle**
that fixes d from the one density without naming a moment of ρ₂, and does any such principle give 3a?

## Literature (first)

* Wigner–Seitz cell of FCC: volume d³/√2 (Conway–Sloane). Packing fraction π/(3√2) (Hales, `library/arxiv-0902.0350v1`).
* Participation (inverse-overlap) volume V = 1/∫ρ² of a normalised density: standard localisation measure
  (inverse participation ratio; Bell–Dean 1970, Thouless 1974). Not held in the library; used as a definition.
* Hydrogen 1s: ⟨r⟩ = (3/2)a₀, the same Γ(4)/Γ(3) ratio as d = 3a.
* `scripts/library-question-scan.py "lattice spacing smeared charge Yukawa range Wigner-Seitz participation volume
  nucleon size close packing"`: top hits are lattice EFT and NN-potential papers; none fixes a lattice spacing
  from a smearing range. Nothing on point.

## Candidate principles (fixed now, none added afterwards)

Single-nucleon density ρ₁ = Y_a(r) = e^{−r/a}/(4πa² r) (unit mass); pair density ρ₂ as above; FCC cell volume
v = d³/√2; Wigner–Seitz ball radius r_ws = (3v/(4π))^{1/3}.

| id | principle | equation |
|---|---|---|
| P1 | cell volume = participation volume of ρ₁ | d³/√2 = 1/∫ρ₁² |
| P2 | cell volume = participation volume of ρ₂ | d³/√2 = 1/∫ρ₂² |
| P3 | touching balls: half-spacing = ⟨r⟩ of ρ₁ | d/2 = ⟨r⟩₁ |
| P4 | Wigner–Seitz ball radius = ⟨r⟩ of ρ₁ | r_ws = ⟨r⟩₁ |
| P5 | Wigner–Seitz ball radius = ⟨r⟩ of ρ₂ | r_ws = ⟨r⟩₂ |
| P6 | stationary nearest-neighbour pair energy of the site-sum potential (1/r)[1 − e^{−r/a}(1 + r/2a)] | dU/dr = 0 at r = d |
| P7 | half-spacing = ⟨r⟩ of ρ₂ / 2 (the existing Reading, control) | d = ⟨r⟩₂ |

## Tests (exact, sympy, no floats in the computation; floats only for display)

* T1 each candidate's d/a in closed form.
* T2 for P1, P2, P4, P5 (volume and Wigner–Seitz rules): whether d/a is rational. Expected d/a ∝ π^{1/3}·2^{1/6},
  so d = 3a would need π√2 (or π²) rational.
* T3 P6: whether U'(r) has a positive root.

## Verdicts fixed now

* A candidate other than P7 gives exactly d = 3a **and** uses only corpus premises (one density, the owner-ruled
  range, FCC sites) → it is a derivation candidate; written as a Lean class with the reduction proved, and
  reported to the owner. Still not wired.
* No candidate other than P7 gives 3a → scope (a) negative for this list; P7 stays a Reading. The volume and
  Wigner–Seitz rules (P1, P2, P4, P5) are excluded **structurally** (scope b) if T2 shows d = 3a forces π²
  rational (Legendre: π² is irrational), proved in Lean with that as a cited hypothesis.
* Not allowed afterwards: adding a candidate, mixing two candidates, or ranking by closeness to 3a or to data.
  The heavy mirror pairs want d ≈ 1.37–1.45 λ̄_π (audit 2026-12-07); that is never an input here.
