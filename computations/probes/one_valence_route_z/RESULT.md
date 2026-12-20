# Result: one valence electron over a closed core, route Z at first order

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), committed (b222770f8)
before the producer existed. Producer [`one_valence_route_z.py`](one_valence_route_z.py),
witness [`one-valence-route-z.witness.json`](one-valence-route-z.witness.json).
Comparison data: NIST ASD ver. 5.12 levels, [`library/nist-asd-2026-12`](../../../library/nist-asd-2026-12/).

Model: E_v(nl) = -Z^2/(2n^2) + Z C(nl), with C(nl) an exact rational from
Z = 1 hydrogenic Slater integrals. The kernel check passed (F^0(1s,1s) = 5/8,
F^0(1s,2s) = 17/81, G^0(1s,2s) = 16/729, F^0(2s,2p) = 83/512,
G^1(2s,2p) = F^2(2p,2p) = 45/512). No measured value enters the model.

## Lithium sequence (core 1s^2)

The residual is IP_obs - IP_pred in hartree; the relative error is (IP_pred - IP_obs)/IP_obs.

| Ion | Z | 2s residual | 2p residual | 3d residual | 4f residual | 2s rel. % | 2p rel. % | delta(2s) obs | delta(2s) pred |
|---|---|---|---|---|---|---|---|---|---|
| Li I | 3 | 0.2666 | 0.4108 | 0.2210 | 0.12498 | -134.5 | -315.4 | 0.411 | unbound |
| Be II | 4 | 0.2605 | 0.3979 | 0.2208 | 0.12499 | -38.9 | -76.0 | 0.271 | -0.212 |
| B III | 5 | 0.2579 | 0.3911 | 0.2207 | 0.12500 | -18.5 | -33.3 | 0.203 | 0.010 |
| C IV | 6 | 0.2569 | 0.3871 | 0.2206 | 0.12500 | -10.8 | -18.6 | 0.163 | 0.054 |
| N V | 7 | 0.2570 | 0.3847 | 0.2206 | 0.12502 | -7.14 | -11.9 | 0.136 | 0.066 |
| O VI | 8 | 0.2582 | 0.3833 | 0.2206 | 0.12503 | -5.09 | -8.27 | 0.117 | 0.067 |
| F VII | 9 | 0.2607 | 0.3828 | 0.2207 | 0.12514 | -3.83 | -6.08 | 0.103 | 0.065 |
| Ne VIII | 10 | 0.2647 | 0.3830 | 0.2210 | 0.12517 | -3.01 | -4.67 | 0.092 | 0.062 |

- **P1, first half: holds.** The absolute residual is constant in Z, as a
  Z-independent second-order term predicts: 2s spans 0.257 to 0.267 hartree
  over Z = 3..10 (3.7 %), 2p 0.383 to 0.411, 3d 0.2206 to 0.2210, 4f 0.12498 to
  0.12517. The slow rise of the 2s residual from Z = 6 to Z = 10 (+0.008 hartree)
  has the size and sign expected of the relativistic alpha^2 Z^4 term. That term
  is not modelled.
- **P1, second half: fails as stated.** The preregistration predicted a relative
  error below 5 % for n = 2 levels at Z >= 6. It is -10.8 % (2s) at C IV and
  -5.09 % at O VI. 2s goes below 5 % only from F VII (Z = 9), and 2p only from
  Ne VIII (Z = 10).
- **Quantum defects are not reproduced, even here.** The observed s defect
  falls from 0.41 (Li) to 0.09 (Ne VIII). The first-order prediction is 0.06
  and moves the wrong way at small Z. The p and d first-order defects have the
  wrong sign. In this route the quantum defect is a second-order effect.
- **Observation (not preregistered).** As l grows the residual approaches
  N_core^2/(2n^2), the second-order term for a valence electron that sees a fully
  screened core (N_core = 2): 4f gives 0.1250 against 1/8, and 3d gives 0.2207
  against 2/9 = 0.2222. Where the orbital penetrates the core the residual falls
  short of that value, by 0.24 hartree for 2s and 0.12 for 2p. That
  shortfall is the core penetration (gap M1), measured. Adding N_core^2/(2n^2)
  as a model term would be a choice made after seeing the data, so it is
  reported here only. A next test would preregister it.

## Na I, K I, Ca II

- **P2: holds (scope-(a) negative).** Every listed level of Na I (Z = 11,
  core 10), K I (Z = 19, core 18) and Ca II (Z = 20, core 18) is **unbound** at
  first order: IP_pred < 0, with relative errors of -1 300 % to -28 000 %. The
  first-order core term Z C(nl) overshoots the bare -Z^2/(2n^2) because the core
  is 0.9 of the nuclear charge. This shows that first-order route Z alone fails
  for these systems. It does not exclude the hydrogenic orbital picture.
- **P3.** Before the core is added, 3d lies below 4s. The first-order core term
  reverses this (4s below 3d, as observed in K I and Ca II). But the whole
  spectrum is unbound and comes out in inverted order (high n lowest), so the
  ordering carries no weight.

## What this measures

- Gap M2 (second order in 1/Z): measured, about 0.26 (2s), 0.38 (2p),
  0.22 (3d) and 0.125 (4f) hartree, constant along the lithium sequence.
- Gap M1 (core penetration): the shortfall of that residual from
  N_core^2/(2n^2) for low l.
- Closing either needs the exact second-order 1/Z term (Layzer; Dalgarno and
  Stewart) for 1s^2 nl with Fock orbitals. It is computable without data and is
  the natural next preregistered step.
