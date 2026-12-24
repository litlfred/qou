---
# qou-dl2f
$schema: bean/1.0.0
title: 'Deligne 1990: two fibre functors are locally isomorphic, and isomorphic over an algebraically closed field; statement, proof and Lean'
status: completed
type: task
parent: qou-pddf
priority: normal
created_at: 2026-12-23T09:27:00Z
updated_at: 2026-12-23T15:18:42Z
---

Proved 2026-12-23: `MathlibExt.FibreIsom.two_fibre_functors` and `fibreFunctors_isEquivalence` (standard axioms), new block `prop:two-fibre-functors`. Items 1 and 2 over any commutative ring; item 3 over an algebraically closed field (it is false over a field that is not closed: torsors), no finiteness assumption on the category. The vanishing criterion of qou-tkeq is now the case of two equal functors, 250 lines shorter. Local branch tmp-deligne 4a8073fedd on top of tmp-tannaka, bundle in /mnt/project-files/milestone-drain-2026-12-22/round5/deligne-isom/. Opens as a PR after the owner's card and after the Tannaka–Krein PR merges.

Completed 2026-12-23T15:18:42Z: PR 18279 merged (14d6e9ae3e).
