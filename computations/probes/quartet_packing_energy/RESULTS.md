# Does the model's own energy prefer packing quartets? Results

Run after PREREGISTRATION.md (commit 22a22acd4a5). Output is in `packing_energy.out.json`. The model's own b and w, computed by the evaluator, agree with the preregistered constants to 20 digits. AME2020 is loaded only by an import and is not used.

Deviation from the preregistration: `closable_cells._exact_max_pack` did not return at A = 8, where two candidate cells share sites. The probe uses a plain exact branch and bound instead, with the same definition: the maximum number of vertex-disjoint four-label tetrahedra.

M = e·u_b + F + T + H + n_cl·w₄ (MeV, strong part plus cells, no Coulomb), with w₄ = 6.3509 MeV.

| A | P0 contacts / n_cl / M | G2 contacts / n_cl / M | preferred | n_q |
|---|---|---|---|---|
| 4 | 6 / 1 / 27.150 | 6 / 1 / 27.150 | tie | 1 |
| 8 | 18 / 1 / 54.144 | 18 / 2 / 61.394 | G2 | 2 |
| 12 | 32 / 1 / 86.496 | 31 / 3 / 99.719 | G2 | 3 |
| 16 | 48 / 2 / 130.749 | 45 / 4 / 140.990 | G2 | 4 |
| 20 | 63 / 3 / 176.461 | 60 / 5 / 184.991 | G2 | 5 |
| 24 | 79 / 3 / 216.675 | 74 / 6 / 225.034 | G2 | 6 |
| 28 | 96 / 4 / 267.409 | 89 / 7 / 267.907 | G2 | 7 |
| 32 | 114 / 6 / 318.753 | 105 / 8 / 313.111 | P0 | 8 |
| 36 | 132 / 8 / 371.307 | 122 / 9 / 361.260 | P0 | 9 |
| 40 | 150 / 10 / 422.203 | 138 / 10 / 406.202 | P0 | 10 |

- P1 (n_cl(G2) = n_q; n_cl(P0) = n_q only at A = 4 and 40): **hit**.
- P2 (G2 preferred at A = 8 to 28): **hit**. The margin falls from 13.2 MeV at A = 12 to 0.5 MeV at A = 28.
- P3 (P0 preferred at A = 36 and 40): **hit**.
- P4 (the preferred placement has n_q cells everywhere except A = 36): **missed**. At A = 32, P0 is preferred by 5.6 MeV, and it has 6 of 8 cells.

**Verdict: the premise fails at A = 32 and A = 36.** Of these two placements, the model's strong energy prefers quartet packing for light N = Z nuclei, A ≤ 28. From A = 32 on it prefers maximal contacts. At A = 32 and A = 36 that placement holds fewer than n_q complete cells. So "a nucleus packs n_q quartets" is not a consequence of the model's strong energy, even against this one alternative.

Two further readings, not predicted:
1. Up to A = 28 the production placement is not the one its own energy, with the cell term switched on, prefers between these two. So production's max-contact rule and the cell term are in tension for light nuclei.
2. The crossover comes from contacts against cells. From A = 32 the packing greedy loses about 9 to 12 contacts to gain 1 to 2 cells.

Limits: this compares two placement rules and does not maximise over all placements. Coulomb and the shell term are excluded, and only N = Z is tested. Nothing is wired.
