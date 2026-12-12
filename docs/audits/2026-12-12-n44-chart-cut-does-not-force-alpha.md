# N44: the colour-k chart-cut factor does not supply the slot ansatz (2026-12-12)

Lead from `2026-12-11-n-table-relabel-recount.md`: the per-interface factor $\tau(P_k) = [k+1]_q/[2]_q^k$ has "the shape" of N44's ansatz $s_k = z_D\alpha^k$ with $(q+q^{-1})s_4 = 1$.

## Literature first
$\tau(P_k)$ is the Ocneanu–Jones ribbon trace of the Jones–Wenzl projector (Jones 1987; Turaev 1994 ch. I); no published statement makes it geometric in $k$.

## Check (exact formula, evaluated at the proton $q_0 = 1.1099785827513808$; a numerical illustration, no value enters a statement)
| k | $\tau(P_k)$ | $\tau(P_{k+1})/\tau(P_k)$ |
|---|---|---|
| 1 | 1.0000 | 0.7527 |
| 2 | 0.7527 | 0.6715 |
| 3 | 0.5054 | 0.6317 |
| 4 | 0.3193 | 0.6085 |
| 5 | 0.1943 | 0.5936 |
| 6 | 0.1153 | 0.5834 |

The ratio is not constant, so $\tau(P_k)$ is not of the form $c\,\alpha^k$: $[k+1]/[2]^k$ is a difference of two geometric series ($q^{k+1}$ and $q^{-(k+1)}$ over $[2]^k$), and has no single ratio.

The N44 ansatz fixes $\alpha^4 = 1/([2]_q z_D)$, i.e. $\alpha \approx 0.9492$ at $q_0$; no ratio above is near it.

## Verdict (scope (a), not (b))
The chart-cut factor alone does not give N44's multiplicative slot ansatz and does not force $\alpha$. This constrains this route only; it does not exclude a different derivation of the few-cell interpolation. N44 stays a counted choice.
