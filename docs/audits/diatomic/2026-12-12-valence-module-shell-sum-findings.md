# Findings: quantum-dimension shell sums (issue #13867)

Preregistration committed first (same directory). Probe `computations/probes/diatomic_valence_shell_sum_probe.py`, output `2026-12-12-valence-module-shell-sum-output.json`. Scope (a), nothing wired.

| n | C_n(q0) | 2n^2 | rel dev |
|---|---|---|---|
| 1 | 2.0000 | 2 | 0 |
| 2 | 8.0874 | 8 | 1.09 % |
| 3 | 18.528 | 18 | 2.94 % |
| 4 | 33.779 | 32 | 5.56 % |
| 5 | 54.506 | 50 | 9.01 % |

- P1 (dev < 3 % for n = 1..5): FAILED at n = 4 and 5. My threshold was too tight; the deviation grows like n^2 times a q-correction.
- P2 (ratio deviation < 0.1): held, 0.041 to 0.051. The q-capacity does not supply a shift of size 1/r = 0.576 per period, so it does not give the period factor.
- Lean (`ValenceShellCapacity`, lean-direct exit 0, no sorry): `qint_three`, `shellCap_two` (n = 2 deviation is 2P(P+4)), `qint_one_point`, `shellCap_classical` (capacity 2n^2 at q = 1). Every algebraic assertion above is proved; the numeric table and P1-P3 verdicts are computed, not proved.
- P3 (non-integer): held by inspection (8.087, 18.53, 33.78); an integer closing rule would be a new input.

Meaning. The q-valence capacities are the classical shell capacities with a small q-correction (n = 2 deviation is 2P(P+4) with P the Reeb pressure). They do not explain the period factor (p̄-1)/r, which stays underived. Negative for this route; no row, no Lean class added.
