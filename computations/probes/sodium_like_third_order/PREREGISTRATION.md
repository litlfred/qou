# Preregistration: third-order 1/Z term for one valence electron over 1s^2 2s^2 2p^6

Written 2026-12-19, after the sodium second-order result
([`../sodium_like_second_order/RESULT.md`](../sodium_like_second_order/RESULT.md))
and the lithium third-order result
([`../third_order_1overz/RESULT.md`](../third_order_1overz/RESULT.md)), and
before any sodium valence third-order production run. The only sodium
third-order numbers computed before this file are engine checks at tiny bases
(N3 L2 core and 3s, N4 L3 core), used for timing and for the second-order
cross-check below; their E3 values are not used to set any window.

## Engine and checks

[`../third_order_1overz/li_third_order.py`](../third_order_1overz/li_third_order.py)
with `--core ne`. It matched a Slater-Condon determinant code to 25 digits for
1s^2, 1s^2 2s and 1s^2 2p. With the Ne core its second-order energies equal those
of the independent sodium second-order code to 20 digits (core and 3s, N3 L2).

- **G1.** E2 from the third-order run agrees with
  `sodium_like_second_order.py` at the same basis for every level run
  (checked at one basis per level).
- **G2.** DeltaE3(nl) changes by less than 0.01 hartree between the two
  largest bases run (the second-order spread was 1e-4; third order converges
  more slowly in L).

## Literature first

No published third-order 1/Z coefficient for 1s^2 2s^2 2p^6 nl was found; the
sodium-sequence MBPT literature (Johnson, Blundell and Sapirstein) starts from
Hartree-Fock orbitals. The value is new to this corpus and checked internally.

## Known before the run

After second order, Z x residual (IP_obs - IP_model) is nearly constant:
about +2.2 (3s), +2.5 to +2.9 (3p), +4.5 to +5.7 (3d) for Z = 13 to 18. For
lithium, the third-order term supplied 63 % (2s) and 79 % (2p) of the
corresponding Z x residual.

## Predictions

- **N1.** DeltaE3(3s) lies in [-2.2, -1.1] (50 % to 100 % of +2.2).
- **N2.** DeltaE3(3p) lies in [-2.7, -1.3].
- **N3.** With the third-order term, every 3s and 3p ionisation energy from
  Na I to Ca X has a smaller relative error than at second order.
- **N4.** With the third-order term, 3s and 3p are below 2 % for Z >= 16 (S VI
  onward; now 4.2 % and 5.8 %) and below 1 % at Ca X.
- **N5.** |DeltaE3(3s) / DeltaE2(3s)| is above 0.3 (lithium 2s: 0.10): the
  series over a ten-electron core converges slowly.

3d is computed and reported but carries no prediction (its second-order
residual still drifts with Z).

## Decision rule

If G1, G2 and N1 to N4 hold, the sodium-like 3s and 3p comparison is recorded
as third-order exact for Z >= 16. Any failure is recorded with its size as a
negative in scope (a). If G1 fails, no sodium third-order number is reported.
