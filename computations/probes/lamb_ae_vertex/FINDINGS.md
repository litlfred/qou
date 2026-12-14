# a_e = alpha/(2 pi) from the photon vertex: findings (negative, stronger than predicted)

Preregistration `PREREGISTRATION.md` (commit `819a28b5b`, pushed before the probe). Probe
`ae_vertex_probe.py`, witness `ae-vertex.witness.json`; exact in Q(q). 11/12 checks pass; the
one FAIL is prediction P2, a recorded outcome.

## Result

Tree level (re-checked, PR 10977): F2_V = 0 at every q. The vertex has no Pauli part.

Algebraic one loop, order g of the photon contraction <phi_a phi_b> = g delta_ab,
c(q) = F2(Gamma^(g)) / F1(V):

| form | c(q) | c(1) | F1 renormalisation at q = 1 |
|---|---|---|---|
| A: P V P | (q^2 - 1)(q^4 - q^2 + 1) / (q^4 (q^4 + 1)) | **0** | 3 |
| B: P V P^dag | **0** identically | **0** | 3 |

- P1 (rationality): held. c lies in Q(q); c(1) is rational (it is 0).
- P2 (some Pauli part at q = 1): **failed**. Neither dressing gives a Pauli term in the classical
  limit; the Hermitian dressing B gives none at any q. Form A's term is odd under q -> 1/q in
  its leading factor (q^2 - 1) and is a pure q-artefact: c_A(q0) = 0.0781, of order
  h = q0 - 1/q0 = 0.209, with no alpha and no pi in it.
- P3 (no forcing): held. Reaching 1/(2 pi) from the corpus constants needs a hand-chosen factor:
  2 a_0, 2 H_1, (3/4)(2/(3 pi)). None is selected by the vertex; recorded as numerology.
- P4 (labelled, the only measured values): held. [2]_q0/2 = 1.00545, so the "q-Schwinger"
  reading [2]_q0 alpha/(2 pi) exceeds the measured a_e by 0.70 %, while the true higher-loop
  correction goes the other way (a_e / (alpha/2pi) = 0.99849).

## Reading

The vertex algebra reproduces Dirac's g = 2 exactly, at tree level and at the algebraic one-loop
in the classical limit. Schwinger's alpha/(2 pi) is (alpha/pi) times 1/2: the 1/pi is the
loop-momentum measure and the 1/2 is an integral over the continuum of photon momenta.
Neither is in the vertex algebra, and the earlier probes (`lamb_continuum_plancherel`,
`lamb_q_continuum`) show the corpus has no q-object that carries that continuum at q0. This
is the same missing object as for ln k0's relativistic matching (11/24). So the 3/8 in the Lamb
constant stays a literature input. Scope (a): one word, n = 3, two dressings. Nothing wired.
