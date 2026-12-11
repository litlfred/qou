# Preregistration: symmetry-term readings as Conditional comparison rows

Committed before any residual is computed. Scope (a). Nothing Derived, nothing rebaselined, no AME value enters a derivation
(AME2020 is the comparison side). mpmath only, no float64 arithmetic. Shell term handled as in `pauli_ladder_conditional.py`.

## Question (owner, 2026-12-06 18:54Z)
Can the candidate origins of the symmetry term be wired as Conditional rows with a conjecture of origin, and does that update accuracy?

## Readings and what exists (read from main 489948f23)
| id | reading | conjecture of origin | compiled Lean class? | enough to wire? |
|---|---|---|---|---|
| R0 | Pauli ladder, cost d(N-Z)^2/8 + odd-even step, d = 8 eps_F/(3A) | `conj:pauli-ladder-fermi-spacing`, class `PauliLadderFermiSpacing.FermiSpacing` | yes (no instance) | ALREADY WIRED (`binding_pauli_ladder`, `q_beta_pauli_ladder`). Baseline for this probe. |
| R1 | ladder with T(T+1) in place of T^2 (classical Casimir, linear-in-T part) | same spacing, plus claim that the occupied level sum is the T(T+1) Casimir shape | no new class | wire as column only if a class "kinetic part of symmetry energy is d*T(T+1)/2" is compiled; the T^2 vs T(T+1) difference is a one-body linear term, so it needs the odd-even step accounted for (R0 already includes the mean-field step) |
| R2 | q-Casimir [T]_q[T+1]_q at a_kin | q-deformed Casimir of U_q(sl2) | no | comparison column, expected NEGATIVE (x3 at A 57-150, x22 at A>150 in the q-deformation audit); wire only as labelled negative |
| R3 | G2: block-dependent braid coefficient T(T+1) from the convention-D trace evaluated block by block at level 3A | ledger gap G2 | no | NO. Block-by-block evaluation at 3A not done; no coefficient exists to wire. |
| R4 | SU(4) supermultiplet two-coupling, kappa on Casimir, mu on S(S+1)-T(T+1), mu/kappa = -0.786 | `SU4PlusSpinIsospinSplit` | yes (no instance) | NO. Scale g not derived (N-14 gap 122x short); wiring needs a number. A scale chosen to match AME is a fit. |

## Predictions (written before running)
- P1: R1 changes composite beta Q by under 5 percent relative to R0 median |dQ|/Q (it differs from R0 by a linear one-body term that cancels in A-only parts and shifts Q by one unit of a_kin per beta step).
- P2: R2 has worse binding error than R0 at A >= 57 (median |dB|/B), better or equal at A 17-56.
- P3: no reading of R1/R2 beats a decoy null (same functional form with the coefficient drawn from 200 log-uniform decoys in [0.1, 10] x a_kin, scored on the same nuclei) by more than the decoy 95th percentile at fixed shape; i.e. shape alone is not evidence.
- Scoring set: 2542 AME2020 nuclei A >= 2 (production set, binding); composite beta- Q set as `composite_beta_error_split`.
- Reported: median and mean |dB|/B and |dQ|/Q by band, ACCURACY row Conditional only, decoy percentile.

## Not done / blockers stated in advance
R3 and R4 are not wired (reasons in the table). If R1's Lean class cannot be compiled sorry-free, R1 is reported as a scope-(a) probe only.
