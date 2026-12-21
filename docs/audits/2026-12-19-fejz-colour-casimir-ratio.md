# Colour singlet/octet ratio from the rank-3 W (bean qou-fejz, test T2)

**Result (scope (a), derivation check; nothing wired as Derived).** The ratio of the q q-bar singlet to octet interaction exponents follows exactly from the sl_3 Cartan data of the rank-3 W, with no input and no fit: singlet -16/3, octet +2/3, ratio **-8**. This recovers the classical colour-factor result (Casimir scaling: -C_F = -4/3 against C_A/2 - C_F = +1/6, ratio -8); the catalogue's "imported" label for this ratio is therefore weakened to "follows from W's sl_3 type", conditional on N34.

## Literature (first)
Standard QCD colour factors (Peskin-Schroeder, App. A; PDG QCD review). The twist exponent c(lambda) = <lambda, lambda + 2 rho> is the quantum-group ribbon twist (Reshetikhin-Turaev), whose pair-channel difference gives the colour factor. Nothing here is new mathematics; the point is that it is derived from W's own data.

## Computation
Exact Fraction arithmetic, `computations/probes/fejz_colour_casimir/` (preregistered P1-P3, all hold).

| n | c(V) | c(adjoint) | singlet | adjoint channel | ratio |
|---|---|---|---|---|---|
| 3 | 8/3 | 6 | -16/3 | 2/3 | **-8** |
| 2 (control) | 3/2 | 4 | -3 | 1 | -3 |

## What this does not show
- It does not derive alpha_s, nor the gluon vertices ggg, gggg (the other cells of qou-fejz).
- It uses that W is of type sl_3 (V x V-bar = 1 + 8). Whether W is sl_3 and not merely a rank-3 Hecke algebra is the N34 premise.
- The coupling normalisation (the factor tying the exponent to a strength) is not fixed here.

Next for qou-fejz: the gluon pair vertex sigma_0 sigma_0 and Borromean core V^3 against these channel exponents, and alpha_s.
