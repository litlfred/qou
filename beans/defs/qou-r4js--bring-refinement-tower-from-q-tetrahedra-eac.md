---
# qou-r4js
$schema: bean/1.0.0
title: "Bring refinement tower from q-tetrahedra: each level a finer triangulation, coarsening = Kron"
status: todo
type: task
created_at: 2026-11-29T18:05:00Z
updated_at: 2026-12-15T12:40:00Z
parent: qou-tpzf
---

Owner 2026-11-29: as the q-power goes up, read each level as a finer triangulation of Bring's surface built and volume-filled with q-tetrahedra, refined iteratively. Kron reduction (`kron`, `kron_effRes`) makes coarse levels exact Kron reductions of fine ones IF the fine vertex set contains the coarse one and conductances come from a fixed rule (e.g. cotangent weights). Open: (1) which q-tetrahedra (no Lean or md definition of 'q-tetrahedron' found in qou; candidates: ideal tetrahedra with q-shapes as in brings-surface/thurston-relaxation.md, or Kashaev quantum-dilogarithm tetrahedra); (2) the conductance rule; (3) whether refinement is Kron-compatible exactly or only in the limit.
## Done when
A definition of the level-k triangulation and its network is chosen with the owner, and Kron compatibility of consecutive levels is proved or refuted on Bring's {5,4} map.

- 2026-11-29: Shared definition now in PR #10419: `QOU.QTetrahedron` (folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/QTetrahedron.lean; combinatorial K4 with spin colours, face gluing `FaceGlue`, Tet evaluation over a CommRing). Use it for this bean; do not redefine. Primary refinement remains series subdivision / Kennelly (qou-1bh0, done).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).
