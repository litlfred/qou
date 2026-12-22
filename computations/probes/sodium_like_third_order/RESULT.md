# Sodium-like sequence, third-order 1/Z term: result

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md) (commit 28127efd3,
before the run). Witness: [`sodium-like-third-order.witness.json`](sodium-like-third-order.witness.json).
Scorer: [`score_sodium_third_order.py`](score_sodium_third_order.py), reading the
raw outputs of `../third_order_1overz/li_third_order.py --core ne` in [`runs/`](runs/).
No measured value enters the model; NIST ionisation energies enter only in the
comparison column.

## Coefficients

DeltaE3(nl) = E3(1s2 2s2 2p6 nl) - E3(1s2 2s2 2p6). Main basis N4 (rates
1, 1/2, 2, 1/3), partial waves L = 2..5, tail A zeta(4, L+3/2) + B zeta(5, L+3/2)
fitted to the last two increments.

| level | DeltaE3, L<=5 | tail | DeltaE3, extrapolated | DeltaE2 | DeltaE3/DeltaE2 |
|---|---|---|---|---|---|
| 3s | -1.32570 | +0.00275 | **-1.3229** | -2.71988 | 0.486 |
| 3p | -1.72185 | +0.00499 | **-1.7169** | -3.40101 | 0.505 |
| 3d | -3.16883 | +0.02078 | **-3.148** | -4.19939 | 0.750 |

Core E3 (1s2 2s2 2p6, N4, L<=5, extrapolated): -5.0453.

## Gates

- **G1 holds.** E2 from the third-order runs equals the second-order sodium code
  at N4 L2 to 20 digits for the core, 3s, 3p and 3d.
- **G2 holds.** Between N4 and N5 at the largest L both bases reach (L = 3),
  DeltaE3 changes by 9.0e-5 (3s), 8.0e-5 (3p) and 6.6e-5 (3d), against the
  0.01 bound. The N5 L4 runs did not finish in this session; the comparison is
  at L = 3 only.

## Predictions

| | prediction | outcome |
|---|---|---|
| N1 | DeltaE3(3s) in [-2.2, -1.1] | **holds** (-1.3229) |
| N2 | DeltaE3(3p) in [-2.7, -1.3] | **holds** (-1.7169) |
| N3 | every 3s, 3p row Na I to Ca X improves | **holds** (20 of 20) |
| N4 | 3s, 3p below 2 % for Z >= 16; below 1 % at Ca X | **holds** (S VI 1.61 %, 1.88 %; Ca X 0.74 %, 0.53 %) |
| N5 | abs(DeltaE3/DeltaE2)(3s) > 0.3 | **holds** (0.486) |

By the decision rule, the sodium-like 3s and 3p ionisation energies are recorded
as third-order exact for Z >= 16.

## Comparison with NIST (relative error of the ionisation energy, %)

| spectrum | 3s 2nd | 3s 3rd | 3p 2nd | 3p 3rd | 3d 2nd | 3d 3rd |
|---|---|---|---|---|---|---|
| Na I | -139.0 | -75.3 | -289.8 | -149.9 | -1008.7 | -497.0 |
| Mg II | -38.6 | -18.7 | -67.5 | -30.8 | -218.9 | -103.2 |
| Al III | -17.5 | -7.73 | -28.0 | -11.5 | -84.5 | -37.7 |
| Si IV | -9.71 | -4.02 | -14.7 | -5.53 | -41.7 | -17.5 |
| P V | -6.10 | -2.41 | -8.84 | -3.07 | -23.7 | -9.33 |
| S VI | -4.17 | -1.61 | -5.78 | -1.88 | -14.8 | -5.47 |
| Cl VII | -3.04 | -1.19 | -4.03 | -1.25 | -9.88 | -3.43 |
| Ar VIII | -2.34 | -0.945 | -2.94 | -0.880 | -6.93 | -2.27 |
| K IX | -1.89 | -0.812 | -2.24 | -0.663 | -5.05 | -1.56 |
| Ca X | -1.59 | -0.739 | -1.76 | -0.528 | -3.80 | -1.11 |

## What is left

After third order, Z^2 x residual should approach the fourth-order coefficient
if the series is all that is missing. For 3p it sits at 13.0 to 14.7 from Si IV
to Ca X, close to constant. For 3s it falls to 13.0 at P V and then rises to
23.0 at Ca X, and for 3d it drifts down from 33.7 to 26.1. The rise of the 3s
column at high Z is in the direction of the relativistic correction, which
scales as Z^4 alpha^2 and is largest for s states; it is not computed here.
The fourth-order term and relativity are the next two pieces, and this probe
does not separate them.

The ratio DeltaE3/DeltaE2 is 0.49 (3s) against 0.10 for lithium 2s: over a
ten-electron core the 1/Z series converges slowly, as N5 predicted, and the
neutral and near-neutral rows (Na I, Mg II) stay far off at third order.

## Why Na I and Mg II stay off (diagnostic, added after scoring)

This section uses the observed residual, so it is a diagnostic, not a
prediction. Compare the residual left after third order, IP_obs - IP_third,
with the size of the last term computed, -DeltaE3/Z:

| Z | 3s residual | 3s last term | ratio | 3p residual | 3p last term | ratio |
|---|---|---|---|---|---|---|
| 11 (Na I) | 0.142 | 0.120 | 1.18 | 0.167 | 0.156 | 1.07 |
| 12 (Mg II) | 0.103 | 0.110 | 0.94 | 0.120 | 0.143 | 0.84 |
| 13 (Al III) | 0.081 | 0.102 | 0.79 | 0.092 | 0.132 | 0.70 |
| 16 (S VI) | 0.052 | 0.083 | 0.63 | 0.052 | 0.107 | 0.48 |
| 20 (Ca X) | 0.057 | 0.066 | 0.87 | 0.037 | 0.086 | 0.43 |

At Na I the part still missing is larger than the last term computed, so at
Z = 11 the terms of the 1/Z series have not started to shrink by third order,
and no truncation at this order can be trusted there. The series coefficients
grow: DeltaE3/DeltaE2 is about 0.5, while the 3p column of Z^2 x residual is
flat at 13.1 to 13.7 for Z = 15 to 19. That flat value estimates the
fourth-order coefficient (with any relativistic part mixed in) at about 13,
roughly 8 times DeltaE3.

Adding a fourth-order term of 13/Z^2 (the estimate above, not a derived value)
would give:

| | 3s now | 3s with 13/Z^2 | 3p now | 3p with 13/Z^2 |
|---|---|---|---|---|
| Na I | -75 % | -18 % | -150 % | -53 % |
| Mg II | -19 % | -2.3 % | -31 % | -7.7 % |

So computing the fourth-order coefficient would bring Mg II to a few per cent,
and Na I would still miss by 18 % (3s) and 53 % (3p). The neutral atom needs
the series summed, or a start that already screens the valence electron, rather
than more fixed orders. The 3s column rises again from Z = 17, the direction of
relativity, which this estimate does not separate.
