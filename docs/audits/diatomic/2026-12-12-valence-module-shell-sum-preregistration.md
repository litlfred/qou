# Preregistration: quantum-dimension shell sums vs the period factor (issue #13867)

Stacked on PR 13851. Scope (a), Conditional at most, nothing wired, no measured value in a proof. Owner question 2026-12-12: quantum valence modules and electron-shell issues.

Object. Shell n capacity in q-form: C_n(q) = 2 * sum_{l=0}^{n-1} [2l+1]_q, with [m]_q = (q^m - q^-m)/(q - q^-1) at the proton pin q0. Classical value 2 n^2.

Predictions, fixed before the run.
- P1. rel dev |C_n(q0)/(2n^2) - 1| < 3 % for n = 1..5 (q0 is close to 1, so the q-capacity is near the integer).
- P2. The deviation of C_n from 2n^2 is far smaller than the period shift in the bond rule: 1/r = 0.576 per period step. Hence the q-valence capacity does not supply the period factor (p̄-1)/r, and the factor stays underived. Criterion: max deviation of C_n/C_{n-1} from the classical ratio is < 0.1 at n = 2..5.
- P3. The q-capacities are not integers, so they cannot give the integer period lengths 2, 8, 18, 32 by themselves; a rounding rule would be a new input.

Not claimed: any derivation of the period factor or of shell closings. Free choices: sum form, thresholds above. Empirical input: none.
