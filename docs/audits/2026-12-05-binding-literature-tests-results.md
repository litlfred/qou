# Results of the four literature-lead tests (PR 12177, issue 12176)

Preregistered before running: `computations/probes/binding_lit_tests/PREREGISTRATION.md` (pushed first). Script: `computations/probes/binding_lit_tests/t1_t2_t3_t4.py` (mpmath, 40 digits). Nothing wired; no measured value enters any Lean class; no test was chosen against a binding target.

## T1. q-Casimir of a Young shape (gaps 4, 5, 6): PASS on the three structural criteria, scope (a)
Object: sum of `[c(b)]_q` over box contents (the Jucys-Murphy central element of the Hecke algebra), shapes (a+T/2, a+T/2, a-T/2, a-T/2) with S = 0, q0 = 1.1099785827513808. T odd needs A = 2 mod 4 and is not in the preregistered grid.

| A | T | classical D | q-deformed D | R = D_q / D_1 |
|---|---|---|---|---|
| 8 | 2 | 6 | 6.0218 | 1.0036 |
| 8 | 4 | 16 | 16.1310 | 1.0082 |
| 12 | 2 | 6 | 6.0546 | 1.0091 |
| 12 | 4 | 16 | 16.2189 | 1.0137 |
| 16 | 2 | 6 | 6.1534 | 1.0256 |
| 16 | 4 | 16 | 16.4835 | 1.0302 |
| 24 | 2 | 6 | 6.5539 | 1.0923 |
| 24 | 4 | 16 | 17.5565 | 1.0973 |
| 40 | 2 | 6 | 8.2444 | 1.3741 |
| 40 | 4 | 16 | 22.0848 | 1.3803 |

(i) classical limit error under 4e-11 at q = 1 + 1e-6; (ii) R >= 1 everywhere; (iii) R nondecreasing in A. All hold. What this says: the Hecke-algebra deformation of the symmetry term points the same way as the classical term and grows with A (about 0.4 % at A = 8, 38 % at A = 40). That is a direction, not a size. It does not show that the asymmetry gap closes: the earlier character table puts the needed factor at about 2 in the light band, where R is under 1.05, and about 1.2 in the heavy band, where R is large. So the deformation is largest where the classical term already nearly suffices and smallest where it does not. I did not compare against any coefficient (preregistered). The identification of this central element with the U_q(su4) Casimir through Schur-Weyl duality is the hypothesis carried by the Lean class, not a result.

Lean: `QOU/Nuclear/UqSU4CasimirOfYoungShape.lean`, class only, no instance, with the classical-limit lemmas `qNat_one`, `qInt_one`, `qInt_negSucc`. Compiled with `lean -DautoImplicit=false -s 65536` against the restored cache, exit 0, no `sorry`; it imports only Mathlib, so the snapshot-staleness caveat does not apply.

## T2. One independent 3N contact: PASS
Counts of independent spin-isospin-invariant contact operators per site, from the weight multiset of Lambda^k(C^2 tensor C^2): k = 1: 1; k = 2: 2 (irreps (S,T) = (1,0) and (0,1)); k = 3: 1 ((1/2,1/2)); k = 4: 1 (singlet); k = 5, 6: 0. Matches the prediction (2, 1, 1, 0, 0). Consequence for gap 3 and gap 1: a model with free separate weights for edge, triangle and tetrahedron terms has at most 2, 1, 1 independent contact parameters at one site, so any fourth free weight or any k = 5 term is not independent. This is a constraint on the parameter count, not a closure of the edge-share rule.

## T3. Spin-orbit shortfall (gap 7): H1, a constant factor 1/2 is not supported by the literature
From the recorded fractions 0.50, 0.38, 0.34: max/min = 1.47 (> 1.33), mean 0.41 (outside [0.45, 0.55]). So H0 fails and H1 (state-dependent missing piece) holds. Model side: not evaluable; the model does not expose splittings for 5He, 6Li, 7Li, only a lattice Dirac coefficient. Consequence: the premise of N43 that the model needs a universal factor 1/2 should not be read as a literature fact. The fractions are the reviewer's readings of the held Pieper-Wiringa tables and should be re-checked against the table before use.

## T4. Open XXZ boundary energy, gapped regime (gap 8): PASS on structure, no binding content
H = -sum e_j (Temperley-Lieb, loop weight q + 1/q, q = q0), Sz = 0 sector, exact diagonalisation: E0 = -4.7515, -7.5153, -10.2867, -13.0615 for N = 4, 6, 8, 10. d(N) = E0(N+2) - E0(N) = -2.76374, -2.77136, -2.77486; convergence ratio 0.459 < 0.7, so finite-size corrections shrink geometrically as expected for a gapped chain. Surface energy per the preregistered definition 0.809 (N = 6) and 0.813 (N = 8). The e_s(10) = e_s(8) value is an artefact of defining the bulk slope from d(8), not a second measurement. Procedure note: my first Hamiltonian (an XXZ form with a boundary term) was a transcription slip that gave E0 = 0 to 40 digits; I replaced it with the TL form the preregistration named as equivalent, before looking at any result that mattered. Caveat from the preregistration stands: no theorem links trace binding to chain energy, so this cannot change a binding number.

## What follows
- T1: the Schur-Weyl identification (Jucys-Murphy element equals the U_q(su4) Casimir on A strands) is the first thing to prove or refute; until then the deformation factor above is conditional.
- T2: could become a Lean theorem `SiteContactCount` (finite rep-theory count); not done here.
- T3: ask for the model's own 5He and 6Li spin-orbit splittings before any test of N43.
- T4: next step needs a theorem linking the Jones-Markov trace to the open-chain ground energy.
