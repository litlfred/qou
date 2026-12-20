# Result: the second-order 1/Z term for one valence electron over 1s^2

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), committed (a8665471c)
before the producer existed. Producer
[`one_valence_second_order.py`](one_valence_second_order.py), witness
[`one-valence-second-order.witness.json`](one-valence-second-order.witness.json).
Comparison data: NIST ASD ver. 5.12 levels,
[`library/nist-asd-2026-12`](../../../library/nist-asd-2026-12/).
First-order predecessor: [`../one_valence_route_z`](../one_valence_route_z/RESULT.md).

## Method

Rayleigh-Schrodinger second order on the determinant |1s a, 1s b, nl0 a> with
the Z = 1 hydrogenic H0 and V = sum 1/r_ij, singles and doubles. The Z^0
coefficient of the energy is that second-order energy E2; the valence term is
DeltaE2(nl) = E2(1s^2 nl) - E2(1s^2). Virtuals per l: r^(l+1+p) e^(-zeta r),
p < N, zeta in {2, 1/2, 1/n}, with the occupied hydrogenic radials projected
out and kept as explicit virtuals where unoccupied. All integrals are exact
rationals; diagonalisation and sums in mpmath at 80 digits. Partial waves to
LMAX, Schwartz tail (L+1/2)^-4. Two settings, (N, LMAX) = (12, 6) and (16, 8);
the values quoted are the second, and the spread between them is at most
6.8e-6 hartree. No measured value enters the model.

## Validation gate: passed

| Quantity | Computed | Cited (arXiv:1707.07547) | Difference |
|---|---|---|---|
| B2, He-like 1s^2 | -0.1576074 | -0.1576664 | 5.9e-5 |
| DeltaE2(2s) = B2(Li 2s) - B2(He) | -0.2504940 | -0.2504997 | 5.8e-6 |

Both are inside the preregistered 1e-4. The core error mostly cancels in the
difference, which is what the comparison uses.

## The second-order valence terms (hartree, exact model, new except 2s)

| 2s | 2p | 3s | 3p | 3d | 4s | 4p | 4d | 4f |
|---|---|---|---|---|---|---|---|---|
| -0.250494 | -0.370913 | -0.146566 | -0.186491 | -0.220409 | -0.092533 | -0.110171 | -0.123881 | -0.125122 |

## Lithium sequence: relative error of the ionisation energy, first order -> second order

| Ion | Z | 2s | 2p | 3s | 3d | 4f |
|---|---|---|---|---|---|---|
| Li I | 3 | -134.5 -> -8.11 % | -315 -> -30.6 % | -207 -> -9.75 % | -397 -> -1.07 % | -400 -> +0.45 % |
| Be II | 4 | -38.9 -> -1.49 % | -76.0 -> -5.14 % | -56.6 -> -1.72 % | -99.2 -> -0.17 % | -100 -> +0.10 % |
| B III | 5 | -18.5 -> -0.53 % | -33.3 -> -1.72 % | -26.2 -> -0.60 % | -44.1 -> -0.051 % | -44.4 -> +0.043 % |
| C IV | 6 | -10.8 -> -0.27 % | -18.6 -> -0.78 % | -15.1 -> -0.29 % | -24.8 -> -0.021 % | -25.0 -> +0.025 % |
| N V | 7 | -7.15 -> -0.18 % | -11.9 -> -0.43 % | -9.83 -> -0.18 % | -15.9 -> -0.013 % | -16.0 -> +0.012 % |
| O VI | 8 | -5.09 -> -0.15 % | -8.27 -> -0.27 % | -6.93 -> -0.14 % | -11.0 -> -0.012 % | -11.1 -> +0.008 % |
| F VII | 9 | -3.83 -> -0.15 % | -6.08 -> -0.19 % | -5.17 -> -0.13 % | -8.10 -> -0.011 % | -8.17 -> -0.002 % |
| Ne VIII | 10 | -3.01 -> -0.16 % | -4.67 -> -0.15 % | -4.02 -> -0.14 % | -6.21 -> -0.016 % | -6.26 -> -0.002 % |

All 3p, 4s, 4p and 4d rows are in the witness.

## Predictions

- **Q1: holds.** DeltaE2 = -0.2505 (2s), -0.3709 (2p), -0.2204 (3d), -0.1251 (4f),
  each within 0.01 of the preregistered -0.25, -0.38, -0.22, -0.125.
- **Q2: holds.** DeltaE2(4f) = -0.125122 = -1/8 - 0.000122: the closed-core
  screening term -N_core^2/(2n^2) plus a penetration part of 1e-4.
- **Q3: fails, narrowly.** Below 1 % for 2s at every Z >= 5 (0.53 % at B III), and
  for 2p at every Z >= 6 (0.78 % at C IV), but 2p at B III is 1.72 %. The
  remaining error does scale as 1/Z: Z x residual is nearly constant, about
  +0.04 hartree for 2s and +0.10 for 2p for Z = 4 to 8 (the third-order
  coefficient). It rises at F VII and Ne VIII for 2s (0.092, 0.142), the
  expected relativistic onset.
- **Q4: holds.** The s quantum defects for Z >= 5 agree to within 0.011
  (B III: 2s 0.203 observed vs 0.198, 3s 0.197 vs 0.189, 4s 0.195 vs 0.185).
  The p and d defects now have the right sign for Z >= 5; for Li I and Be II
  they still do not, which is third-order size.

## Decision (per the preregistered rule)

Q3 failed at one point, so the lithium-sequence comparison is recorded as
second-order exact with a third-order remainder, not as a Derived-route
candidate. That the 1 % bar is met from Z = 6 on was not the preregistered
statement, and is noted here as an observation, not a passed prediction.
The next term is third order in 1/Z (about +0.04/Z for 2s, +0.10/Z for 2p);
the relativistic correction becomes comparable at Z = 9, 10.

Scope: a negative in scope (a): second order alone does not bring 2p below
1 % at Z = 5. Na, K and Ca II were out of scope (first order unbound there).
