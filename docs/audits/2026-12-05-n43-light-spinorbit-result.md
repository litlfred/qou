# N43 light-nucleus spin-orbit test: result (issue #12176)

Preregistration: computations/probes/n43_light_spinorbit/PREREGISTRATION.md (pushed before the run). Probe: n43_probe.py, mpmath, 40 digits. Nothing wired; no model number changed.

## Finding
The model's own single-particle l.s splitting at A = 5, from hbar_omega(A) of computations/nuclear_shell_term.py and a p-shell value (3/2)|C| hbar_omega:

| A | hbar_omega (MeV) | C = q0 - 1 (production) | C = (q0 - 1)/2 |
|---|---|---|---|
| 5 | 17.373 | 2.866 MeV | 1.433 MeV |
| 6 | 16.349 | 2.697 | 1.349 |
| 7 | 15.530 | 2.562 | 1.281 |

Comparison boundary, 5He 3/2- to 1/2- = 1.20 MeV: r = 2.39 for C = q0 - 1 (REJECTED by the preregistered rule, r > 2) and r = 1.19 for C = (q0 - 1)/2 (SUPPORTED, 0.75 to 1.25).

## What this does and does not say
- Scope (a), one data point. At A = 5 the production strength is about twice too large and half of it lands inside the window. This is the same factor 1/2 N43 asks for, so the premise has support here, but the factor itself is still underived (the Dirac-oscillator audit gives -2 hbar Omega, a different number).
- Nothing was tuned: both candidates and both thresholds were frozen before the run.
- 5He is a broad resonance and the one-particle reading ignores the 4He core's response; 6Li and 7Li state splittings (2.12, 2.05, 0.47 MeV) are many-body and NOT EVALUABLE with a mean-field strength. They were not scored.
- Coulomb column: not applicable, the model's l.s has no Coulomb term.
- Contrast with the literature table (Pieper-Wiringa): two-body force alone gives 0.50, 0.38, 0.34, 1.06 of the state splittings, so a universal 1/2 is not what many-body states show. The 5He match is a single-particle statement and does not contradict that.
- The model package could not be imported in this container (qou_substrate ImportError, E_CROSS_MP), so the probe re-implements the one formula from nuclear_shell_term.py with CAL-3 and m_p constants; it agrees with that file's hbar_omega expression.

## Next
Derive the factor 1/2 (what supplies (q0 - 1)/2) rather than adopt it; until then the production C = -(q0 - 1) in nuclear_shell_term.py stays, and changing it to the half value is an owner call.
