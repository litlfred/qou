# Result: the third-order 1/Z term for one valence electron over 1s^2

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), committed (3d9c75631)
before any lithium run. Engine [`li_third_order.py`](li_third_order.py), He
engine [`he_third_order.py`](he_third_order.py), determinant cross-check
[`brute_third_order.py`](brute_third_order.py), scorer
[`score_lithium_third_order.py`](score_lithium_third_order.py), raw runs in
[`runs/`](runs/), witness [`lithium-third-order.witness.json`](lithium-third-order.witness.json).
Second-order predecessor: [`../one_valence_second_order`](../one_valence_second_order/RESULT.md).
Comparison data: NIST ASD ver. 5.12, [`library/nist-asd-2026-12`](../../../library/nist-asd-2026-12/).

## Method

Rayleigh-Schrodinger perturbation theory with the Z = 1 hydrogenic H0 and
V = sum 1/r_ij. The third-order energy is E3 = <psi1|V - E1|psi1> (Wigner
2n+1), evaluated in spin orbitals on the singles-and-doubles first-order
function, with the bare-H0 Fock-like term f_pq = sum_k <pk||qk> (f_ai is not
zero). Ten terms: singles-singles (3), singles-doubles (3), doubles-doubles
(one-body particle and hole, hole-hole ladder, particle-particle ladder, ring).
Virtuals per l: r^(l+1+p) e^(-zeta r), p < N, zeta in {1, 1/2, 2}; exact
rational radial integrals, arb ball arithmetic at 400 bits; no float64.

The engine agrees with a Slater-Condon determinant code
(`brute_third_order.py`) to 25 digits on small bases: He E3 0.0026160995534703856
(N3 L1), Li 2s E2 -0.3952155138845027174 and E3 0.0387895591059875061 (N2 L1),
Li 2p E3 -0.0779135534339740545 (N2 L2).

DeltaE3(nl) = E3(1s^2 nl) - E3(1s^2), both in the same basis, so G2 holds by
construction (val = he is the same code with the valence electron removed).
Partial waves to L = 7 (N = 6) and L = 6 (N = 8); tail from the last two
increments fitted to A(L+1/2)^-4 + B(L+1/2)^-5.

## Gates

- **G1: passes.** He-like E3 extrapolated (rates 1,2,4, N to 12, L to 9):
  0.00869 +/- 0.00001 against 0.008699031528 (Baker, Freund, Hill and Morgan,
  Phys. Rev. A 41, 1247 (1990), as tabulated in arXiv:1309.2707, Table I;
  citation checked).
- **G2: holds by construction**, as above.

## The third-order valence terms (hartree)

| level | N = 6, L <= 7 | N = 8, L <= 6 | value |
|---|---|---|---|
| 2s | -0.025344 | -0.025300 | **-0.0253 +/- 0.0001** |
| 2p | -0.078630 | -0.078576 | **-0.0786 +/- 0.0001** |

The total He-like E3 in these bases is 0.0083 to 0.0085 (the core is not
converged in N), but it cancels in the difference to 5e-5. With the literature
He value, E3(Li 1s^2 2s) is about 0.0087 - 0.0253 = -0.0166. The one paper
that computes it, Yung, Sanders and Knight, Phys. Rev. A 15, 444 (1977), is
paywalled here and its number was not compared.

## Lithium sequence: relative error of the ionisation energy, second -> third order

| Ion | Z | 2s | 2p | Z^2 x residual (2s, 2p) |
|---|---|---|---|---|
| Li I | 3 | -8.11 -> -3.84 % | -30.6 -> -10.5 % | 0.069, 0.123 |
| Be II | 4 | -1.49 -> -0.54 % | -5.14 -> -1.39 % | 0.058, 0.117 |
| B III | 5 | -0.53 -> -0.17 % | -1.72 -> -0.38 % | 0.060, 0.112 |
| C IV | 6 | -0.27 -> -0.093 % | -0.78 -> -0.149 % | 0.079, 0.112 |
| N V | 7 | -0.18 -> -0.081 % | -0.43 -> -0.078 % | 0.143, 0.124 |
| O VI | 8 | -0.15 -> -0.090 % | -0.27 -> -0.054 % | 0.292, 0.161 |
| F VII | 9 | -0.15 -> -0.109 % | -0.19 -> -0.049 % | 0.601, 0.251 |
| Ne VIII | 10 | -0.16 -> -0.133 % | -0.15 -> -0.052 % | 1.17, 0.42 |

## Predictions

- **T1: holds.** DeltaE3(2s) = -0.0253, inside [-0.06, -0.02].
- **T2: holds.** DeltaE3(2p) = -0.0786, inside [-0.14, -0.06].
- **T3: fails.** Third order improves every 2s and 2p row, but only N V 2p,
  O VI 2p (and 2s at no Z) fall below 0.1 %; B III is 0.17 % (2s) and 0.38 % (2p).
- **T4: fails.** Li I 2s improves from -8.1 % to -3.8 %, not to within 3 %.

## What the remainder is

After third order, Z^2 x residual is nearly constant for Z = 3 to 6: about
+0.06 for 2s and +0.115 for 2p. That is the fourth-order term, DeltaE4 about
-0.06 (2s) and -0.115 (2p). The preregistration assumed the third-order term
would be most of the residual (Z x residual about +0.04 and +0.10); in fact it
is about 60 % (2s) and 80 % (2p) of it, and the series converges more slowly
than T3 assumed. From Z = 7 on, Z^2 x residual grows roughly as Z^2 for 2s:
the relativistic correction (order alpha^2 Z^4) takes over, which this model
does not include.

## Decision (per the preregistered rule)

T3 failed, so the lithium-like comparison is recorded as **third-order exact
with a fourth-order and relativistic remainder**, not as third-order closed.
This is a negative in scope (a): the 1/Z series through third order alone does
not bring 2s and 2p below 0.1 % at Z = 5 to 8. It does not exclude the method;
the next term and the relativistic term are both identified and of the
measured size.
