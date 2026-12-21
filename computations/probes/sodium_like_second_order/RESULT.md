# Result: the second-order 1/Z term for one valence electron over 1s^2 2s^2 2p^6

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), committed (fcb94cd78)
before the run. Producer [`sodium_like_second_order.py`](sodium_like_second_order.py)
(the lithium solver of [`../one_valence_second_order`](../one_valence_second_order/RESULT.md)
with a general closed core); witness
[`sodium-like-second-order.witness.json`](sodium-like-second-order.witness.json).
Comparison data: NIST ASD ver. 5.12, [`library/nist-asd-2026-12`](../../../library/nist-asd-2026-12/).
No measured value enters the model.

## Checks

- With a 1s^2 core the generalised class reproduces the lithium 2s term to all
  20 printed digits (`--regress`).
- The Ne-like core E2 at N3 L2 (rates 1, 1/2, 2) is -15.81815238170789042016
  here and in the independent third-order engine
  [`../third_order_1overz/li_third_order.py`](../third_order_1overz/li_third_order.py)
  (`--core ne`), and the 3s total agrees to the same digits.
- Two settings, (N, LMAX) = (10, 5) and (12, 6); the spread is at most 7.2e-4
  hartree (3d), and 1e-4 or less for s and p.

## The second-order valence terms (hartree, exact model, new)

| 3s | 3p | 3d | 4s | 4p | 4d | 4f |
|---|---|---|---|---|---|---|
| -2.71988 | -3.40101 | -4.19939 | -1.88370 | -2.22754 | -2.60703 | -3.02384 |

## Sodium sequence: relative error of the ionisation energy, first -> second order (%)

| Ion | Z | 3s | 3p | 3d | 4s | 4f |
|---|---|---|---|---|---|---|
| Na I | 11 | -1579 -> -139 | -3339 -> -290 | -8516 -> -1009 | -2876 -> -245 | -9863 -> -193 |
| Mg II | 12 | -531 -> -38.6 | -940 -> -67.5 | -2070 -> -219 | -865 -> -61.2 | -2461 -> -45.2 |
| Al III | 13 | -278 -> -17.5 | -453 -> -28.0 | -897 -> -84.5 | -426 -> -26.1 | -1092 -> -18.9 |
| Si IV | 14 | -174 -> -9.71 | -270 -> -14.7 | -494 -> -41.7 | -257 -> -13.9 | -614 -> -9.99 |
| P V | 15 | -120 -> -6.10 | -180 -> -8.84 | -312 -> -23.7 | -173 -> -8.47 | -392 -> -6.02 |
| S VI | 16 | -88.2 -> -4.17 | -129 -> -5.78 | -214 -> -14.8 | -125 -> -5.61 | -272 -> -3.94 |
| Cl VII | 17 | -67.8 -> -3.04 | -97.7 -> -4.03 | -156 -> -9.88 | -94.4 -> -3.96 | -200 -> -2.74 |
| Ar VIII | 18 | -53.9 -> -2.34 | -76.5 -> -2.94 | -119 -> -6.93 | -74.1 -> -2.95 | -153 -> -1.98 |
| K IX | 19 | -44.0 -> -1.89 | -61.6 -> -2.24 | -93.4 -> -5.05 | -59.8 -> -2.30 | -121 -> -1.49 |
| Ca X | 20 | -36.6 -> -1.59 | -50.7 -> -1.76 | -75.4 -> -3.80 | -49.3 -> -1.87 | -97.6 -> -1.15 |

The 4p and 4d rows are in the witness.

## Predictions

- **S1: holds.** Each DeltaE2 lies within 0.15 of the preregistered value (3s
  -2.720 vs -2.84, 3p -3.401 vs -3.52, 4s -1.884 vs -1.96, 4p -2.228 vs -2.29,
  4d -2.607 vs -2.68, 4f -3.024 vs -3.06), and 3d within 0.3 (-4.199 vs -4.42).
- **S2: fails, narrowly.** DeltaE2(4f) = -3.0238 is 0.1012 above -3.125, just
  outside the 0.1 window (the other setting gives 0.1005). For lithium the same
  test missed the screening value by 1e-4; here the n = 2 core is not small
  compared with a Z = 1 4f orbital (mean radii about 5 and 18 bohr), so the 4f
  electron is not fully outside it.
- **S3: fails.** Below 5 % for 3s only from S VI (Z = 16, 4.17 %) and for 3p
  from Cl VII (Z = 17, 4.03 %), not from Si IV (9.7 %, 14.7 %). At Ca X both
  are below 2 % (1.59 %, 1.76 %), as predicted.
- **S4: holds.** Na I 3s is off by 139 % and Mg II 3s by 38.6 %.

## What the remainder is

Z x residual after second order is about +2.2 (3s), +2.5 (3p), +4.5 to +6.2
(3d), +1.4 (4s, 4p) and +0.7 (4f), nearly constant along the sequence: the
third-order term. Its size relative to the second-order term (about 0.8 for
3s) is ten times larger than for lithium (about 0.16 for 2s), so the 1/Z series
over a ten-electron core converges much more slowly. From Cl VII on, Z x
residual for 3s rises again: the relativistic correction.

## Decision (per the preregistered rule)

S3 failed, so the size of the failure is recorded. Second order is the main
correction along the sodium sequence (S1), but two terms reach 5 % only from
Z = 16 to 17 and 2 % at Z = 20. This is a negative in scope (a): the neutral
and near-neutral end is out of reach of a two-term 1/Z series. The next step
is the third-order term, using the closed-core third-order engine.
