# Result: the fourth-order 1/Z term for one valence electron over 1s^2

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), committed (fb47b9fbf3)
before any fourth-order number. Engine [`fourth_order.py`](fourth_order.py),
determinant cross-check [`brute_fourth_order.py`](brute_fourth_order.py) with its
outputs in [`checks/`](checks/), scorer [`score_fourth_order.py`](score_fourth_order.py),
raw runs in [`runs/`](runs/), witness [`fourth-order.witness.json`](fourth-order.witness.json).
Third-order predecessor: [`../third_order_1overz/RESULT.md`](../third_order_1overz/RESULT.md).
Comparison data: NIST ASD ver. 5.12, [`library/nist-asd-2026-12`](../../../library/nist-asd-2026-12/),
read through the third-order witness. No measured value enters the model.

## Method

Rayleigh-Schrodinger perturbation theory in 1/Z with the Z = 1 hydrogenic H0
and V = sum 1/r_ij:

    psi1 = R0 V psi0,   chi = Q (V - E1) psi1,
    E4 = <chi|R0|chi> - E2 <psi1|psi1>,   R0 = Q / (E0 - H0).

The second-order wavefunction R0 chi carries singles, doubles and triples. The
state is an antisymmetric coefficient tensor over spin-orbital slots (the
reference occupied orbitals, or a virtual (l, m, spin) channel with its radial
index free); V is applied as the first-quantised sum over electron pairs, so
the triples and their Pauli exclusions need no diagram algebra. Virtuals per l:
r^(l+1+p) e^(-zeta r), p < N. Radial integrals are exact rationals; everything
after is python-flint arb ball arithmetic at 300 bits (ball radii below 1e-26
on every reported E4). No float64.

DeltaE4(nl) = E4(1s^2 nl) - E4(1s^2) in the same basis; the ionisation energy
picks up -DeltaE4/Z^2.

## Checks

- **Against a determinant code.** `brute_fourth_order.py` builds the same
  quantities in the determinant space (singles to triples, fixed M_L and M_S).
  At N = 2, L = 1 the engine and the brute code agree to every printed digit:
  He E4 0.00053258469981824968544931, Li 2s E4 0.24795287775551900985114389
  (607 determinants, triples included), Li 2p E4 0.04563143964933010000967568.
- **F1: holds.** E1, E2 and E3 equal `li_third_order.py` exactly at N = 3,
  L = 2 for He, 2s and 2p (for example 2s E3 -0.02019171820016267902544639).
- **F2: met within the stated uncertainty, after a radial extrapolation.**
  He-like E4, rates 1,2,4, partial waves to L = 6:

  | N | L <= 6, truncated | L-extrapolated |
  |---|---|---|
  | 6 | -0.00075767 | -0.00084596 |
  | 8 | -0.00076998 | -0.00086660 |

  A fixed-N extrapolation stops 2.2e-5 short of Baker, Freund, Hill and
  Morgan, Phys. Rev. A 41, 1247 (1990), -0.00088870728 (via arXiv:1309.2707,
  Table I). The missing piece is radial. With N = 10 run to L = 5, the radial
  steps N 6 -> 8 -> 10 shrink by a factor 0.42 at L = 5 (0.41 at L = 4), so at
  each L the N series is summed as a geometric series (at L = 6, where N = 10
  was not run, the N 6 -> 8 step is continued with the L = 5 ratio). The
  N-extrapolated partial-wave values are then extrapolated in L two ways: the
  A(L+1/2)^-4 + B(L+1/2)^-5 fit gives -0.00088128, and a pure power fitted to
  the last two increments (exponent 3.37) gives -0.00089555. The two bracket
  Baker's value; their midpoint, **-0.000888416 +/- 0.0000071**, is 2.9e-7 from
  it. The bracket width (7e-6) is slightly above the preregistered 5e-6; the
  agreement of the midpoint is well inside it. Code: `radial_he` in the scorer,
  output under `F2_radial` in the witness.

## The fourth-order valence terms (hartree)

| level | N = 6, L <= 5 | N = 8 | value |
|---|---|---|---|
| 2s | -0.039619 | -0.039668 (L <= 5) | **-0.0397 +/- 0.0001** |
| 2p | -0.091583 | -0.091783 (L <= 4) | **-0.0916 +/- 0.0003** |

Rates 1, 1/2, 2 (the valence needs the diffuse 1/2). The core-core part of E4
is common to both terms of the difference; its basis error (2e-5 in the He
total at fixed N, above) cancels to about the spread quoted.

## Lithium sequence: relative error of the ionisation energy, third -> fourth order

| Ion | Z | 2s | 2p | Z^2 x residual (2s, 2p) |
|---|---|---|---|---|
| Li I | 3 | -3.84 -> -1.62 % | -10.5 -> -2.70 % | 0.029, 0.032 |
| Be II | 4 | -0.544 -> -0.173 % | -1.39 -> -0.298 % | 0.019, 0.025 |
| B III | 5 | -0.171 -> -0.057 % | -0.381 -> -0.069 % | 0.020, 0.020 |
| C IV | 6 | -0.093 -> -0.047 % | -0.149 -> -0.027 % | 0.040, 0.020 |
| N V | 7 | -0.081 -> -0.059 % | -0.078 -> -0.020 % | 0.103, 0.032 |
| O VI | 8 | -0.090 -> -0.078 % | -0.054 -> -0.023 % | 0.252, 0.069 |
| F VII | 9 | -0.109 -> -0.102 % | -0.049 -> -0.031 % | 0.562, 0.160 |
| Ne VIII | 10 | -0.133 -> -0.128 % | -0.052 -> -0.041 % | 1.13, 0.33 |

## Predictions

- **Q1: holds.** DeltaE4(2s) = -0.0397, inside [-0.09, -0.03].
- **Q2: holds.** DeltaE4(2p) = -0.0916, inside [-0.17, -0.07].
- **Q3: fails for 2s, holds for 2p.** Every row, 2s and 2p, Z = 3 to 10,
  improves. For Z = 4 to 6 the 2p error falls by 4.7, 5.5 and 5.6 times; the 2s
  error by 3.1 (Be II), 2.98 (B III) and 2.0 (C IV), so the factor 3 is missed
  at B III (narrowly: passing would need DeltaE4(2s) lower by about 2.5e-4,
  more than twice its stated uncertainty) and clearly at C IV.
- **Q4: fails for 2s, holds for 2p.** Li I 2p goes from -10.5 % to -2.70 %
  (inside 5 %); Li I 2s from -3.84 % to -1.62 %, not inside 1.5 %.
- **Q5: holds.** At O VI, F VII and Ne VIII the 2s error stays above 0.05 %
  (0.078, 0.102, 0.128 %) and Z^2 x residual grows with Z (0.25, 0.56, 1.13).

By the decision rule: the lithium-like 2p level is recorded as fourth-order
exact (every preregistered statement about it holds). For 2s the fourth-order
term is computed and checked, and the preregistered forecast of the remainder
fails: a scope-(a) negative. It says the 2s remainder after fourth order is
larger than the forecast assumed; it does not exclude anything.

## What the remainder is

After fourth order, Z^2 x residual for Z = 4 to 6 is about 0.02 for both
levels, down from 0.06 (2s) and 0.115 (2p) after third order. The third-order
result had read the whole 0.06 and 0.115 as the fourth-order term; the
computed terms are 0.040 and 0.092, so about 0.02 (in units of 1/Z^2) is left
to fifth and higher orders and to relativity at these Z. For 2s the
relativistic growth (Z^2 x residual rising from C IV on) arrives one ion earlier
than the forecast allowed. The next terms that would move the 2s numbers are the
fifth-order 1/Z term and the leading relativistic (alpha^2 Z^4) correction; the
latter is preregistered separately on this branch (commit 2617766807).

## Mg II (sodium-like)

As preregistered, no Mg II fourth-order number is computed. Its fourth-order
term needs triples over 11 electrons; this engine keeps one tensor block per
slot pattern over the full antisymmetric space, and with a 10-electron core the
triples blocks do not fit in memory here. What the lithium result says about
Mg II is limited to scope: in the lithium sequence the fourth-order term is
about 1.5 times (2s) and 1.2 times (2p) the size of the third-order term, so
the 1/Z series for one valence electron is not yet in its small-correction
regime at fourth order. Third order left Mg II 3s at -18.7 % and 3p at -30.8 %;
nothing here predicts how much of that a fourth-order term would remove.

## Literature

- Baker, Freund, Hill and Morgan, Phys. Rev. A 41, 1247 (1990): He e4, via
  arXiv:1309.2707 Table I.
- Yan, Tambasco and Drake, Phys. Rev. A 57, 1652 (1998), via arXiv:1707.07547:
  lithium 1/Z coefficients to second order.
- Onello, Ford and Dalgarno, Phys. Rev. A 10, 9 (1974); Yung, Sanders and
  Knight, Phys. Rev. A 15, 444 (1977): paywalled here, not compared.
