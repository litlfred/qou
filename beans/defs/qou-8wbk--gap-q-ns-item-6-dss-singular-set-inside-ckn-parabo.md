---
# qou-8wbk
$schema: bean/1.0.0
title: 'GAP: q-NS item 6, DSS singular set inside CKN parabolic dimension <= 1'
status: completed
type: task
created_at: 2026-11-27T17:26:53Z
updated_at: 2026-12-22T23:31:00Z
parent: qou-a3n3
---

Item (6) of qou-innq (sibling of that bean, same parent). Open conjecture; do not close until proved or refuted.

Claim: a backward DSS solution has a space-time singular set of parabolic Hausdorff dimension <= 1 (CKN). The classical part: under a scale-critical bound |V(y,s)| <= C/(1+|y|), a DSS singularity is the single point (0,T) (a Chae–Wolf-type result), well inside CKN. Without that bound the claim is open. Part B's decay class |V| ~ |y|^-1 is exactly that bound, so item 6 reduces to item 4 (Part B existence) plus that classical point-singularity result.

Next honest step: formalize the implication 'scale-critical DSS => singular set = {(0,T)}' as a §3b-cond conditional. The classical result enters as a class hypothesis with a -- Ref: citation, after checking that the corpus library holds it. Build on the DSSTailMatching setup (PR #9491). Sources rule 2026-11-27: QOU-formalized work plus corpus literature only.

_2026-12-22T21:11:56Z_ — Claimed by pr5-next — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PROVED in Lean, issue #17669, owner card posted 2026-12-22. IsBackwardDSS.singularSet_eq_singleton_iff: a nonzero backward DSS field (factor L > 1, finite-dimensional space) has singular set {(x0,T)} iff (|y|^2+(T-t))|u|^2 is bounded, i.e. |V| <= C/(1+|y|). So in Part B's decay class item 6 holds, no literature hypothesis needed; without the decay the singular set is larger than a point (dss_not_scaleCritical shows symmetry alone does not give the decay). Patch: /mnt/project-files/open-conjectures-lane/dss-singular-set-and-gaussian-saddle.patch. Complete when merged.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Done: on main through PR #17739 (merged 2026-12-22 23:27 UTC, issue #17669, DR-1916).
