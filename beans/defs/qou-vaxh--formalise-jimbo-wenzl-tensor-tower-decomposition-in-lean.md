---
# qou-vaxh
$schema: bean/1.0.0
title: Formalise in Lean the cited decomposition of the tensor tower (prop:knot-eigenbasis-complete, provedIn jimbo1986/wenzl1988)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T05:06:06Z
updated_at: 2026-12-23T01:06:08Z
parent: qou-pcit
---

prop:knot-eigenbasis-complete (folio/quantum-observable-universe/braids-and-knots/knot-eigenbasis-complete.ts) is provedIn jimbo1986 (q-Schur–Weyl duality) and wenzl1988 (semisimplicity and seminormal basis of H_n(q) at generic q). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The Lean today proves only n = 2 (QOU.Braiding.two_strand_decomposition, over ℝ).

## Done when

A ring-first Lean theorem: for q not a root of unity, H_n(q) is semisimple and V^{⊗n} ≅ ⊕_{ℓ(λ)≤2} V_λ ⊗ S_λ as SU_q(2) × H_n(q)-modules; lean.ref repointed.

2026-12-11 (owner card "Cite + Lean bean", class-C apply): prop:knot-eigenbasis-complete now carries provedIn jimbo1986 (part (1)) and tracking [qou-vaxh]; the lean.ref QOU.Braiding.knot_eigenbasis_complete is relabelled a wrapper (decomposition, Alexander and detection are fields of KnotEigenbasisData). Same cited theorem as qou-qy9v.


## 2026-12-22, backlog lane 2 (evening)

Backlog lane 2 (evening): the cited theorem is proved in Lean on branch lane2-markov-weights, for q not a root of unity (quantum Schur-Weyl duality for U_q(gl_N) with H_n(q), and its two-row case for U_q(sl2), QuantumSl2NotRootOfUnity.lean). Same theorem as qy9v. To be closed when that branch merges.

- 2026-12-22 claimed by thread "Build knot-theory Lean layer" (round 5, knot-layer cited).
- 2026-12-22: claim released by "Build knot-theory Lean layer": backlog lane 2 holds the proof on branch lane2-markov-weights; close when that merges.


## 2026-12-22, backlog lane 2 (evening)

`QOU.SchurWeyl.QuantumGL.tensor_tower_decomposition` (BraidKnotOctonion/TensorTowerDecomposition.lean) proves the whole proposition for every n over a field of characteristic 0, including TL_n = commutant of U_q(sl2). On local branch lane2-wave3, waiting for a card and PR.


## 2026-12-23, backlog lane 2 (evening)

PR 17711 merged into main at 2026-12-23T00:58:58Z (bd6cbc6cb8). Done-when met: `lean.ref` of prop:knot-eigenbasis-complete is `QOU.SchurWeyl.QuantumGL.tensor_tower_decomposition` (lean/BraidKnotOctonion/TensorTowerDecomposition.lean:111 on main), for every n, over any field of characteristic 0 with q not a root of unity; provedIn removed.
