# Relativistic correction in the 1/Z expansion: result (stage 2 of 3)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md) (commit 261776680,
before any number). alpha is CODATA 2022 (1/alpha = 137.035999177), a measured
input, by the owner's card choice of 2026-12-19. Scorer:
[`score_relativity.py`](score_relativity.py), witness `score.witness.json`.

## What is computed

IP = IP_third + alpha^2 [ R0 Z^4 - (R1c + C) Z^3 ].

- **R0** ([`r0_dirac.py`](r0_dirac.py)): hydrogenic Dirac term of the valence
  centroid, exact rational. **G1 holds**: equal to the alpha^2 term of the exact
  Dirac energy for n = 2, 3, 4 and every l. Li-like 2s 5/128, 2p 7/384;
  Na-like 3s 1/72, 3p 5/648, 3d 1/360.
- **R1c** ([`r1_dirac_coulomb.py`](r1_dirac_coulomb.py)): the alpha^2 Z^3 part of
  the core-valence Coulomb interaction, from hydrogenic Dirac orbitals, in exact
  arithmetic (owner card 2026-12-19, "Make it exact first"). Each orbital is
  solved from the Dirac recursion as a closed-form function of x = alpha Z and
  expanded to second order; the shift of the exponent gamma = sqrt(kappa^2 - x^2)
  is handled by differentiating the closed-form Slater integrals in their
  exponents. Euler's constant and a dilogarithm cancel (asserted), and each
  coefficient is a rational combination of 1, ln 2, ln 3, ln 5. At x = 0 it
  reproduces the first-order coefficient DeltaE1 exactly (Li 2s 290/729, Na 3s
  276822787043/320000000000). Exact values:
  - Li 2s: 2050/2187 + (1168/729) ln 2 - (2485/1458) ln 3 = 0.175450578...
  - Li 2p: 4492/6561 + (32704/19683) ln 2 - (30557/19683) ln 3 = 0.130792546...
  - Na 3s, 3p, 3d: closed forms in [`r1_coulomb.witness.json`](r1_coulomb.witness.json)
    (they also carry ln 5, from the 2s/2p core exponent sums), equal to
    0.272664894..., 0.209951784..., 0.121838284...
  These agree with the earlier fixed-precision Richardson values to 17 or more
  digits, so no score below changed.
- **C** ([`r1_contact.py`](r1_contact.py)): the Breit-Pauli contact terms
  (two-body Darwin plus Fermi spin-spin contact), exact rationals: Li 2s 1/81,
  2p 1/243.
- **Not included**: orbit-orbit (the exchange part of the magnetic Breit
  interaction), QED, and the finite nuclear mass.

## Predictions

| | prediction | outcome |
|---|---|---|
| G1 | R0 equals the Dirac alpha^2 term | **holds** (exact, n = 2-4) |
| G2 | R1 for 1s^2 against a published alpha^2 Z^3 coefficient | **not checked** (no value found offline) |
| P1 | R0 alone flips the sign of the Ca X 3s error | **holds** (-0.74 % -> +0.78 %) |
| P2 | the IP coefficient of R1 is negative for 2s, 2p, 3s, 3p | **holds** (Coulomb and contact parts both lower the IP) |
| P3 | Na-like 3p Z^2 x residual flat within +/- 0.5 from Z = 14 to 20 | **fails**: it rises from 17.5 to 24.7 |
| P4 | Li-like 2s and 2p below 0.1 % for Z = 6 to 10 | **fails for 2p at C IV** (-0.163 %); holds for 2s and for 2p from N V |

## Lithium-like: relativity closes the 2s drift

| | 2s third order | 2s + relativity | 2p third order | 2p + relativity |
|---|---|---|---|---|
| C IV | -0.093 % | -0.070 % | -0.149 % | -0.163 % |
| N V | -0.081 % | -0.038 % | -0.078 % | -0.082 % |
| O VI | -0.090 % | -0.023 % | -0.054 % | -0.048 % |
| F VII | -0.109 % | -0.016 % | -0.049 % | -0.031 % |
| Ne VIII | -0.133 % | -0.010 % | -0.052 % | -0.021 % |

After the correction, Z^2 x residual for 2s is 0.058 to 0.087 from B III to
Ne VIII, against 0.06 to 1.17 before: the growth with Z is gone and what is left
is roughly constant, the size of a fourth-order 1/Z term. For 2p it is 0.12 to
0.17 and still rises slowly, the direction of the missing orbit-orbit term.
P4's 2p miss at C IV is the fourth-order nonrelativistic term (0.12/Z^2), not
relativity.

## Sodium-like: the alpha^2 Z^3 truncation makes it worse

R1/R0 is about 20 for 3s (0.278 against 1/72) and 27 for 3p. Written as
R0 (Z^4 - 2 s Z^3 + ...), that is a screening of s near 10, the size of the
core, so the next term alpha^2 Z^2 (of order R0 s^2 Z^2, positive and of the
same size as the two kept) cannot be dropped for Z <= 20. Keeping only two terms
of a series whose terms do not yet shrink overshoots: from Na I to K IX every
3s and 3p row is worse with R0 + R1 than at third order alone, and Ca X 3s is
unchanged (-0.739 %). This is a scope-(a) negative for
the truncation, not for relativity: the relativistic 1/Z series converges as
slowly over a ten-electron core as the non-relativistic one does (RESULT of the
sodium third-order probe).

## Next

1. Orbit-orbit exchange (completes R1; expected to move Li-like 2p).
2. The alpha^2 Z^2 term for the sodium-like sequence, or a screened start for
   the relativistic part (the same remedy as for Na I).
3. QED and the finite nuclear mass enter at the 0.01 % level for Li-like 2s,
   where the remaining residual now sits.
