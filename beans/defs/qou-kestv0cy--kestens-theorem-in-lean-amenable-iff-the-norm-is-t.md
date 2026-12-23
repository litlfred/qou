---
# qou-kestv0cy
$schema: bean/1.0.0
title: 'Kesten''s theorem in Lean: amenable iff the norm is the dimension (groups, fusion graphs, compact quantum groups)'
status: in-progress
type: task
priority: high
created_at: 2026-12-23T07:10:14Z
updated_at: 2026-12-23T07:10:14Z
---

`prop:kesten-fusion-gap` (mechanics-of-the-aether) cites the equivalence "amenable if and only if the norm equals the dimension" from Kesten 1959, Popa 1994 and Banica 1998, and cites that the norm is the numerical radius.

Proved in Lean, branch lane2-kesten (bundle /mnt/project-files/lane2-bundle-2026-12-22/kesten.bundle), standard axioms only:
- MathlibExt/WeightedGraph/Cheeger.lean: Cheeger's inequality for a locally finite weighted graph, over any ordered field;
- QOU/Transcendental/MathlibExt/Kesten/Norm.lean: the l2 norm is the supremum of the Rayleigh quotients; it equals D exactly when the graph is amenable (Foelner sets);
- Kesten/Mean.lean: amenable iff a reversible mean exists (Hahn-Banach);
- Kesten/Group.lean: Kesten's theorem for groups;
- Kesten/HalfLine.lean: norm 2 for every q > 0, amenable iff q = 1;
- Kesten/CompactQuantumGroup.lean, Banica.lean: orthonormal characters, fusion graph, Banica's Theorem 6.1, and the case n = 2 with half-line graph (SU_q(2)).

## Done when
The text states these in place of the citations, an independent reading passes, and the PR (own card) is on main.
