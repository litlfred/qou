# Preregistration: the exact second-order 1/Z term for one valence electron over 1s^2

Written 2026-12-19, before the producer was written or run. This follows
`computations/probes/one_valence_route_z` (PR #15783). That probe measured a
residual after first order which is constant along the lithium sequence:
0.26 (2s), 0.38 (2p), 0.22 (3d) and 0.125 (4f) hartree. The present test
computes that second-order term from the Schrodinger equation, without data.

## Literature first

- Second-order (Z^0) coefficients of the 1/Z expansion are published for the
  two ground states. For He-like 1s^2 the value is B2 = -0.15766642946915.
  For Li-like 1s^2 2s it is B2 = -0.40816616526115 (Yan, Tambasco and Drake,
  as tabulated in Turbiner, Lopez Vieyra and Olivares-Pilon,
  arXiv:1707.07547). Light ingest: citation only.
- These values give the valence term for 2s as
  E2(1s^2 2s) - E2(1s^2) = -0.25049973579200. That is a cited value, used here
  only as the validation target for the solver.
- For 1s^2 2p, 3l and 4l, no tabulated second-order coefficient was found in a
  short search. For these the computation is new to this corpus.

## Model (no measured value enters)

H0 = sum of Z = 1 hydrogenic one-electron operators, V = sum 1/r_ij, and the
zeroth-order state is the single determinant |1s alpha, 1s beta, nl m alpha>.
Second-order Rayleigh-Schrodinger energy:

    E2 = sum over pairs i<j, a<b of |<ab||ij>|^2 / (e_i + e_j - e_a - e_b)
       + sum over i, a of |F_ia|^2 / (e_i - e_a),
    F_ia = sum over occupied j of <aj||ij>.

Here a and b run over spin-orbitals not occupied in the reference. The
valence term is DeltaE2(nl) = E2(1s^2 nl) - E2(1s^2).

Numerics:
- The virtual space for each l is spanned by r^(l+1+p) e^(-r) for
  p < N, with the occupied radial functions projected out exactly and kept as
  explicit virtual states where they are unoccupied.
- One-electron and Slater integrals are exact rationals. The pseudostate
  diagonalisation and the sums are done in mpmath at 60 digits.
- Truncations: N radial functions and Lmax partial waves.
- The L tail is extrapolated with the Schwartz law (increments ~ (L+1/2)^-4
  for the leading term). The extrapolation is reported alongside the
  truncated value.

## Validation gate, before any comparison with data

The solver must reproduce, after extrapolation, both B2(He-like) and the
cited 2s valence term DeltaE2(2s) = -0.250500 to within 1e-4 hartree. If it
does not, nothing is scored and the shortfall is reported.

## Comparison (boundary only)

Data: NIST ASD levels in `library/nist-asd-2026-12`, the same observed
ionisation energies as the first-order probe. The score is

    IP_pred2 = Z^2/(2n^2) - Z C(nl) - DeltaE2(nl),

against IP_obs for Li I to Ne VIII. Quantum defects are recomputed.

## Predictions, stated before running

- Q1. The computed DeltaE2 equals minus the Z-limit of the measured residual:
  about -0.25 (2s), -0.38 (2p), -0.22 (3d) and -0.125 (4f). The agreement
  should be within 0.01 hartree; the remaining difference is third order
  (about 1/Z) plus relativistic.
- Q2. For 4f, DeltaE2 = -1/8 + (small penetration), close to -N_core^2/(2n^2)
  with N_core = 2.
- Q3. With second order included, the ionisation-energy error falls below
  1 % for 2s and 2p at every Z >= 5. The error left scales roughly as 1/Z
  (third order) at low Z, with a relativistic rise at Z = 9, 10.
- Q4. The s quantum defects are reproduced to within 0.02 for Z >= 5.

## Decision rule

If the validation gate passes and Q1 to Q3 hold, the lithium-sequence
comparison is a Derived-route candidate at second order. The Fock-orbital
reading (gap M4) is still the only import. If Q3 or Q4 fails, the size of
the remainder is recorded as third order. Na, K and Ca II are out of scope
here: second order cannot repair a first order that is unbound.
