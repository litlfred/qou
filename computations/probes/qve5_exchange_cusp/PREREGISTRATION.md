# Preregistration: is the isobar cusp the isospin-exchange T(T+1) shape? (work item qou-qve5)

Committed before the probe in this folder first ran. Diagnostic only (scope a); nothing is wired into any pipeline.

## Derived prediction (no parameter)

`QOU/Nuclear/IsospinExchangePairCount.lean` proves, over any commutative ring, that the T = 0 pair count
`Q0 = sum_{i<j} (1 - P_ij)/2` takes the value `ZN/2 + min(Z,N)/2 = A^2/8 + A/4 - T(T+1)/2` on a highest-weight
(T = |T_z|) state, while its colour-diagonal part (the corpus bond count) is `ZN/2`.
A strong energy linear in `Q0`, with any strength `g_A` that depends on `A` only, is therefore a multiple of
`T(T+1) = T_z^2 + |T_z|` along an isobar chain: in the basis `[1, T_z, T_z^2, |T_z|]` the cusp coefficient
equals the curvature coefficient, `x = cusp / c2 = 1`.

Competing shapes, fixed now:
* H1 isospin exchange (this Lean): `x = 1`.
* H4 Wigner SU(4) supermultiplet energy `T(T+4)`: `x = 4`.
* H0 colour-diagonal bond count (BondCutSymmetry, every escape class A-D): no cusp, `x = 0`.

## Data and selection (identical to the o16c straddling-chain extension)

AME2020 (`computations/data/ame2020.json`), measured entries only. Strong part `B + C`, with `C` the corpus
Coulomb energy `coulomb_energy_mev(Z, A)` (the same subtraction the o16c probe uses). Odd-A isobar chains with
A <= 80, at least 6 members, and members on both sides of N = Z (`min T_z < 0`). Odd A removes the pairing term.
Exact least squares in rationals on `[1, T_z, T_z^2, |T_z|]` per chain; no float64, no mpmath in this probe.

## Trials (3, fixed now; no others scored)

* T1 per-chain ratio `x = cusp / c2`; median over all chains, and over the bands 17-40 and 41-80.
* T2 for each chain, which of H0, H1, H4 is nearest, by `|x - x_H|`; report the counts.
* T3 band stability: the band medians of T1.

## Success criterion

H1 holds if the T1 median lies in [2/3, 3/2] in both bands **and** at least 60 % of chains are nearest H1 in T2.
H4 holds by the same rule with [8/3, 6]. Otherwise neither, reported as scope (a).
The strength `g_A` is not tested and nothing is fitted.

## Known before writing

* The o16c witness (`computations/probes/asymmetry_on_contact_base/`) reports, over the same 30 chains, median
  AME `c2 = -1.516` and median AME cusp `-1.781`. The ratio of medians is not the median of the ratios, and
  per-band values were not computed.
* Literature: Jänecke and others; Satuła and Wyss, Phys. Lett. B 393, 1 (1997) report a `T(T+x)` symmetry energy
  with `x` near 1.
