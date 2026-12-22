# Preregistration: one valence electron over a closed core, route Z at first order in 1/Z

Written 2026-12-19, before the producer was written or run. Owner choice on the
decision card of 2026-12-19 ("Ingest NIST files, then quantum defects"),
thread "Report atomic spectra accuracy and gaps".

## Question

Does route Z, the first order of the 1/Z expansion with Fock (hydrogenic)
orbitals used for the C/O term ratio (`prop:p-shell-term-ratio`,
`computations/p_shell_term_ratio.py`), reproduce the valence binding energies
and quantum defects of one electron outside a closed core?

## Model (no measured value enters)

Nuclear charge Z, closed core of hydrogenic shells n'l' (occupancy 4l'+2),
valence orbital nl. In hartree, at first order in 1/Z,

    E_v(nl) = -Z^2/(2 n^2) + Z * C(nl),
    C(nl)   = sum over core shells (4l'+2) [ F^0(n'l', nl)
              - 1/2 sum_k (l k l'; 0 0 0)^2 G^k(n'l', nl) ],

with F^k, G^k the Slater integrals of Z = 1 hydrogenic orbitals, computed as
exact rationals (no floating point). Predicted ionisation energy
IP_pred = -E_v; effective quantum number n*_pred = Z_ion / sqrt(2 IP_pred)
(Z_ion = Z - N_core), quantum defect delta = n - n*. If IP_pred <= 0 the
level is reported as unbound at this order.

Kernel check, before any comparison: F^0(1s,1s) = 5/8, F^0(1s,2s) = 17/81,
G^0(1s,2s) = 16/729, F^0(2s,2p) = 83/512, G^1(2s,2p) = 45/512, F^2(2p,2p) = 45/512.

## Systems and levels

- Lithium sequence, core 1s^2: Li I, Be II, B III, C IV, N V, O VI, F VII, Ne VIII
  (Z = 3..10); valence 2s, 2p, 3s, 3p, 3d, 4s, 4p, 4d, 4f where NIST lists them.
- Core 1s^2 2s^2 2p^6: Na I (Z = 11).
- Core 1s^2 2s^2 2p^6 3s^2 3p^6: K I (Z = 19), Ca II (Z = 20).
  Valence ns, np, nd, nf with n <= 7 where listed.

## Comparison (comparison boundary only)

NIST ASD energy levels (ver. 5.12), fetched 2026-12-19 from
physics.nist.gov, stored in `library/nist-asd-2026-12/levels/`. Observed
IP_obs(nl) = Limit - E(nl), E(nl) the (2J+1)-weighted centroid of the
fine-structure levels of the single-valence configuration. cm^-1 to hartree with
the CODATA 2022 hartree, 219474.6313632 cm^-1 (`library/codata-2022`).
Infinite nuclear mass; the reduced-mass error (about 1e-4 relative) and
relativistic terms (about alpha^2 Z^4) are not modelled and are reported as
the expected size of what is left out.

Scored: relative IP error (IP_pred - IP_obs)/IP_obs per level; quantum defect
delta_pred against delta_obs.

## Predictions, stated before running

- P1 (lithium sequence). Route Z is first order with a Z-independent second-order
  term left out, so the absolute residual IP_obs - IP_pred should stay roughly
  constant in Z (within a factor 2 over Z = 5..10), and the relative error should
  fall roughly as 1/Z^2, below 5 % for n = 2 levels at Z >= 6. At Z = 9, 10 a
  relativistic drift of order alpha^2 Z^4 may show.
- P2 (Na I, K I, Ca II). The core is 10/11, 18/19, 18/20 of the nuclear charge, so a
  first-order screening correction is not small. Expected: IP errors above 50 %
  or unbound levels, and quantum defects not reproduced. A scope-(a) negative:
  this construction alone at first order, not an exclusion of the orbital
  picture.
- P3 (ordering). With Fock orbitals 3d lies below 4s before screening. Report
  which of 3d and 4s comes lower for K I and Ca II at first order.

Disclosure: before writing this, the O VI 1s^2 2p level (about 96 400 to
96 900 cm^-1 above 1s^2 2s) was seen in the owner's line file, and the first-order
2s-2p splitting coefficient 464/6561 Z hartree was worked by hand (about
124 000 cm^-1 at Z = 8). No other comparison was made.

## Decision rule

- P1 holds: the lithium sequence becomes a candidate comparison row for
  first-order route Z (Conditional on the Fock-orbital reading, gap M4), and
  the measured second-order residual is recorded as the size of gap M2.
- P2 fails as expected: record the measured miss as the size of gap M1 (core
  penetration and screening beyond first order). Do not tune anything.
- Any other outcome is reported as found.
