---
# qou-w9sc
$schema: bean/1.0.0
title: 'Prove the semisimplicity criterion for H_n(q) in Lean instead of citing it (#17887)'
status: completed
type: task
priority: normal
created_at: 2026-12-23T01:38:13Z
updated_at: 2026-12-23T08:55:00Z
parent: qou-59vq
---

Issue #17887. Branch `claude/hecke-semisimple-criterion`, thread "Drain the exposition backlog lane".

Lean: `BraidKnotOctonion/HeckeSemisimpleCriterion.lean`, `isSemisimpleRing_hecke_iff` (any commutative ring with q^2 - 1 zero or a unit), `isSemisimpleRing_hecke_iff_of_isField`, `heckeSplitting`, `wenzlCriterion_hecke`. Block `prop:hecke-semisimple-criterion`.

## Done when

- the pull request is merged and the two citing blocks link to the new proposition.

Related: qou-otbb (completed) and PR 17274 cover generic q only. New here: the converse, roots of unity of large order, positive characteristic, and commutative base rings.

## Left over, for whoever is next

- `SchurElementCriterion` (`X` arbitrary) carries no content as stated; see `WenzlSchurElementInstances.lean`.
- `knot-eigenbasis-complete-proof` still cites the criterion: it stands before the new block in the chapter, so a link would point forward.

Merged in PR #18064 (8c1b1f821e), 2026-12-23.
