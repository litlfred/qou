---
# qou-n7c8
$schema: bean/1.0.0
title: 'Formalise leitner2006 Thm 3.7 in Lean (prop:skew-poisson-integration, provedIn)'
status: completed
type: task
priority: normal
parent: qou-pcit
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T05:06:06Z
updated_at: 2026-12-22T23:35:00Z
---

prop:skew-poisson-integration (folio/quantum-observable-universe/models-of-qous/skew-poisson-integration.ts) is provedIn leitner2006 Thm 3.7 (#13419). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". The Lean today covers the PBW basis and formal group law for one-dimensional H_i (FormalGroups.PBW.formalGroup_of_splay); missing: U = Dist(G) for general H_i and that {H_i, G} is geometric.

## Done when

Lean proves Thm 3.7 as stated, and lean.ref points at it.

## 2026-12-22
Claimed. Finding: the printed hypotheses (a strongly filtered bi-derivation of the free product T) force pi = 0, from [a,c] u pi(b,d) = pi(a,c) u [b,d] (https://github.com/litlfred/qou/blob/55e652866a/folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/BiderivationRigidity.lean) and a comparison of top-weight terms (by hand). The thesis form on letters, Prop. 6.2.13, is proved for one-dimensional H_i. Owner card posted on restating the block. Branch `claude/project-thread-6o5ijh` at 55e652866a, no sorry, axioms propext/Classical.choice/Quot.sound only. The math PR waits for the owner's card. Thread "Prove cited formal-group results in Lean".

2026-12-22 17:51Z: owner approved (cards 17:50Z and 17:51Z, DR-1844 and DR-1845). Goes into one PR after 17436 merges. Texts read by two independent reviewers; gaps they found are closed.

2026-12-22 20:50Z: PR https://github.com/litlfred/qou/pull/17623 is open and ready, handed to the merge steward. The approvals are recorded as DR-1902 and DR-1903 (renumbered). Close when it merges.

2026-12-22 23:35Z: completed. PR https://github.com/litlfred/qou/pull/17623 merged (91fbfa542918). The owner had the block restated on letters for one-dimensional subgroups (DR-1903); that statement is proved in Lean (`DistIntegration.integration`) and linked. The printed theorem's subgroups of dimension above one are outside the restated block and are not proved.

2026-12-23: PR https://github.com/litlfred/qou/pull/18178 merged; the restated proposition is now proved over commutative rings (issue #18144).
