---
# qou-r6wy
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.FluidDynamics (52 modules)
status: completed
type: task
created_at: 2026-11-28T20:58:30Z
updated_at: 2026-12-26T15:02:00Z
parent: qou-qm2d
---

Library modules in topic `QOU.FluidDynamics` with no block in the paper: 52 need a block, 15 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.FluidDynamics`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26T12:08Z — claimed
Thread "Write paper blocks for the physics clusters". The topic has grown to 97 uncovered modules. Drafted in six clusters, then one card for the owner:
1. Temperley–Lieb cell modules and Jones's trace (Aether*, 10)
2. Haar state and q-Laplacian on O_q(SU(2)), weight blocks to Peter–Weyl (q_ns_block_*, q_ns_component_*, q_ns_haar_*, spin chain)
3. Little q-Legendre modes and triad couplings (q_ns_qlegendre_*, q_ns_triad_*, positivity, skew advection)
4. Quantum pressure, bond length and the bound-knot gas
5. Discrete geometry: Stokes, Lichnerowicz, Weyl conjugation, stochastic ticks, viscosity choices
6. Self-similar profiles, finite-mode enstrophy and the q-to-classical bridges

## 2026-12-26T13:13Z — PR 19914 open
33 results; every module of the topic is covered or labelled as a helper. Complete when it merges. Follow-up: the Crow remark stretches cores at half the Townsend rate (branch claude/crow-core-stretch-rate-2026-12-26, own card).

## 2026-12-26T15:02Z — completed
PR 19914 merged 15:00Z. The one follow-up, part (d) of prop:pair-approach-riccati-law at the full rate, waits for PR 19962.
