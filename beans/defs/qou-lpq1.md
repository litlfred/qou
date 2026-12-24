---
# qou-lpq1
$schema: bean/1.0.0
title: 'Prove Chapoton Theorem 2.1, Beck-Kunze Theorem 2 and Kim-Song Proposition 2.2 in general in Lean'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-23T00:35:00Z
updated_at: 2026-12-23T01:22:43Z
parent: qou-fpjy
---

Proved by thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE) on branch claude/lattice-polytope-q-counts-2026-12-22, under folio/quantum-observable-universe/lean/MathlibExt. arxiv-1301.1844v2 theorem:2.1 and arxiv-2505.22900v2 theorem:2: QEhrhartPolynomial.lean (chapoton, beckKunze), through Brion's theorem (BrionVertexCones.lean). arxiv-1704.05621v2 proposition:2.2: OrderPolytopeQEhrhart.lean (kimSong). The printed pole bound of Chapoton 2.1 says "order less than m"; order m occurs (Chapoton's own second example has denominator q + 1 with m = 2), so Lean states "at most m". Not covered: Chapoton 2.5 (q-reciprocity), Beck-Kunze Theorem 3 (primitive edge vectors), Kim-Song Theorem 2.5 (Newton polygon). After PR #17736 merges, relink the library entries.

2026-12-23: PR #17839 merged (41d520384371). `chapoton`, `beckKunze`, `kimSong` are on main with standard axioms. The library links are on branch claude/conway-sloane-lattices-2026-12-23.
