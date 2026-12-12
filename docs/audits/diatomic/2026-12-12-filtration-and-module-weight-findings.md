# Filtration and module-weight leads: findings (issue 13867, PR 13868)

Scope (a), Conditional at most, nothing wired. Preregistration: `2026-12-12-filtration-and-module-weight-preregistration.md` (committed before running).

## Tait edge weights from the GS filtration (probe `diatomic_tait_filtration_probe.py`)
Network of PR 13817, bond average, A = 8..56. Arm F1 scales interface letters by the per-bond trace factor 0.395; arm F2 scales the interface letter of bond j by q^(-|j-k|) with the graph rebuilt per terminal bond k.

| arm / mode | max/min of G*A |
|---|---|
| F1 U | 6.42 |
| F1 S | 6.24 |
| F2 U | 6.64 |
| F2 S | 6.24 |

PA1 held (F1 not flat, > 2.0). PA2 held (F2 not flat, > 2.0). Reason: the NF is a product over independent bonds, so the terminal conductance is local to one bond and A-independent in structure. Filtration weights move the saturation level (S about 6.6 to 7.4), not the A-dependence. Negative for A-shape; the 0.395 factor does not enter a length.

## Quantum dimension of a valence module as period factor (probe `diatomic_module_weight_probe.py`)
f(p) = 1 + (p-1)/r with 1/r = 0.576.

| p | f(p) | [p]_q/[1]_q | dev | [2p-1]_q/[1]_q | dev |
|---|---|---|---|---|---|
| 1 | 1.0 | 1.0 | 0 | 1.0 | 0 |
| 2 | 1.5763 | 2.0109 | 0.276 | 3.0437 | 0.931 |
| 3 | 2.1526 | 3.0437 | 0.414 | 5.2204 | 1.425 |
| 4 | 2.7289 | 4.1097 | 0.506 | 7.6253 | 1.794 |
| 5 | 3.3052 | 5.2204 | 0.580 | 10.3635 | 2.136 |

PB1 held (no p >= 3 within 10%), PB2 held (arm 2p-1 misses > 30% at p = 5). The module dimension grows by about 1 per period, not 0.576. Negative: the quantum dimension of a valence module does not supply the period factor.

## Not run
Relabelling averages are exact only for A <= 5 and carry no A-scaling information; the cable rule (PR 13831) is not wired to the word. Bound weight W: channel-only form already Lean-proved to give one length per strand count (BoundKnotWeightLinear); atom-dependent W remains open.

In-sample only; the blind set was not used.
