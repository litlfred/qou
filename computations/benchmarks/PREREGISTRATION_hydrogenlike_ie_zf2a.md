# Preregistration: hydrogen-like ions, IE(Z) / E_h ladder (bean qou-zf2a)

Committed 2026-12-19 before any comparison value was read into a script. Milestone qou-zfm0, rule in the milestone bean.
Coordinator dispatch 2026-12-19 (thread "Run zero-fit benchmarks"), on the owner's 2026-12-19 03:16Z ask to drain beans.

## Route (one route, fixed now)

1. Ladder. E_n(Z) = -Z^2 R / n^2, from prop:rydberg-scale-balance and prop:rydberg-content-ladder with the nuclear charge
   entering the degree -1 term linearly. **Stated input (Selected, not derived): kappa is proportional to Z**, i.e. the
   Coulomb coefficient of the scale balance scales with the nuclear charge. Status of the route: Selected (that input),
   otherwise as in zf1a.
2. Scale (O2 only). R_inf h c from the production witness `computations/master-atlas-80dps.witness.json`,
   key `observables/rydberg_form_c_eV` (Form C alpha, Conditional on conj:alpha-em-two-loop-bloch-schwinger).
3. Infinite nuclear mass. No reduced mass, no fine structure, no Lamb shift.

No other route is run.

## Observables (Z = 1 .. 10: H I, He II, Li III, ..., Ne X; the ground-state ionization energy)

- O1 (scale-free): r(Z) = IE(Z) / (Z^2 IE(1)) - 1. Prediction: 0 for every Z.
- O2 (Conditional scale): s(Z) = IE(Z) / (Z^2 R_inf,QOU h c) - 1. Prediction: 0 for every Z.
- O3 (sign): the route omits two corrections of known sign: the reduced mass (lowers IE by m_e/M, smaller for heavier
  nuclei, so it makes r(Z) > 0 for Z >= 2) and the Dirac term (raises IE by about (Z alpha)^2/4). Prediction: r(Z) > 0 for
  every Z = 2..10, and r(Z) increasing in Z for Z >= 2.

## Comparison target

NIST Atomic Spectra Database, ionization energies form,
https://physics.nist.gov/cgi-bin/ASD/ie.pl?spectra=H-Ne&units=1&format=1 (eV). For each element the row of the
hydrogen-like ion (charge Z - 1). Cited (NIST SRD 78), comparison only, never in Lean or proofs. Version and access date
recorded in the result.

## Pass tests (fixed now)

- O1, O2: |r(Z)|, |s(Z)| <= m_e/m_p + (Z alpha)^2 / 4 (alpha from Form C, m_p/m_e the CAL-2 pin), the size of the two
  corrections the route leaves out. For O2 the bar also adds |s(1)|, since the Form C scale itself carries its own miss.
- O3: all nine signs positive and the sequence increasing.

## What a pass does not show

Nothing about multi-electron ions, Lamb shifts or hyperfine structure. The Z scaling is the input, not a derivation.
