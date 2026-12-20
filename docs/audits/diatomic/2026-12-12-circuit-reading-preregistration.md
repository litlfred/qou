# H2 sub-Planck circuit reading: preregistration (2026-12-12, issue 13793)

Committed and pushed before the probe `fsh-guts/retired-probes/diatomic/computations/probes/h2_circuit_reading_probe.py (retired 2026-12-12, branch cat/cat-harness/fsh-guts)` is written or run. Scope (a), Conditional readings. Targets: rho = r_e/a0 = 1.40112, kappa = k a0^2/E_h = 0.369194 (NIST WebBook H2, owner-supplied page).

## Derived pieces available (read first)
E_h = m_e c^2 alpha^2 (alpha derived, Conditional); molecular energy unit E_mol = E_h/[2]_q^2 (h2-molecular-binding.py); facet capacitor ratios (tet-oct C = eps a/sqrt2, tet-tet 3 eps a/(2 sqrt2); audit 2026-12-05-facet-capacitor-model); Kron conductance stiffening and HookSumElasticity (stiffening of folded strands, no length); E0 = m_e/(q(q-1)) only if the electron weight is q(q-1) (a missing choice, audit 2026-12-04).

## Dimensional mapping (electromechanical analogy)
Spring constant k <-> 1/C, mass mu <-> inductance L, displacement x <-> charge, so omega = 1/sqrt(LC) = sqrt(k/mu). A true electromagnetic LC with L ~ mu0 l, C ~ eps0 l has omega = c/l and no mass ratio, so it cannot carry sqrt(m_e/mu); the nuclear mass must be the inertia. Hence the circuit supplies stiffness k = 1/C_eff only, with units E_h/a0^2.

## Free choices (counted before running)
F1 the length scale of the capacitor gap/spacing (facet audit: the fold fixes area and angle but not the gap, so unfixed);
F2 how many facets/plates and their area (not fixed for a two-proton plus two-electron strand set);
F3 the quantisation condition of the shared electron pair (L = hbar versus hbar_q);
F4 where E_mol = E_h/[2]_q^2 enters (an overall energy factor, or the Coulomb coupling).
A reading with F1 or F2 open derives nothing. So the only scorable variants are those with F1 and F2 closed by the baseline electrostatics (Bohr ring, which already is a Coulomb capacitor network) and F3 = hbar.

## Variants scored (no selection; both reported)
- V0 baseline: Bohr ring model (prior probe): r_e 1.1007, k 0.8747.
- V1: V0 with every energy divided by [2]_q^2 (geometry fixed).
- V2: V0 with the Coulomb coupling e^2 -> e^2/[2]_q^2 (all lengths scale).

## Predictions
- C1. F1 and F2 cannot be closed from the corpus, so the true circuit reading derives neither rho nor kappa; the free-choice count is 4, against the baseline's 0 (it uses only alpha, hbar).
- C2. V1 and V2 both miss rho or kappa by more than 20 percent, so neither beats the baseline on both targets. No variant is selected for its score.
