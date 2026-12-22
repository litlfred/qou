# Why the bond-rule unit carries lambda_C/alpha^2: findings (issue 13867, PR 13868)

Preregistration: `2026-12-12-extra-alpha-preregistration.md` (committed first). Scope (a), nothing wired. Unit correction per the length thread (PR 13879): the unit is the Hartree length hbar c/E_h, see `2026-12-12-unit-label-erratum.md`.

## Test A, dimensional reading (PA held)
k in lambda_C alpha^-k counts velocity ratios v_B/c = alpha. a0 = hbar/(m_e v_B) has one; an energy-set length hbar c/E_h with E_h = m_e v_B^2 has two. So k = 2 says the rule's step energy is E_h/(|Q| f), the same energy-unit freedom as the U-1 choice. alpha is one global constant, so no in-sample datum separates k = 1 from k = 2 beyond rescaling |Q| f by alpha. The extra 1/alpha is a unit-class choice, not derived. Negative for a derivation.

## Test B, labelled observation (PB held)
P/alpha = 1.49326 at the measured alpha (comparison boundary only), 0.449 percent from 3/2. For a log-uniform target in [0.5, 3] against the five fractions {1/2, 1, 3/2, 2, 3}, the chance of a hit this close is 2.5 percent. That is one look at one coincidence among many the length thread's control shows occur at chance (for instance (1/3) P [2]_q approx alpha to 0.1 percent). It is recorded as an observation, not a claim, not used in the rule, and no Lean class is written for it.

## Labelled observation: q-Bessel half-wavelength
pi/ln q = 30.11 lattice steps, and the Reeb-mode half-wave pi/theta = 30.08 (0.09 percent apart), from `2026-12-12-qbessel-dispersion-and-cable-strand-findings.md`. Observation only: a count of steps, with no length until a unit is chosen.

Result: the rule's alpha power is an energy-unit choice; nothing in-sample derives it.
