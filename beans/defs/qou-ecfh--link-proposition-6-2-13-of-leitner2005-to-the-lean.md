---
# qou-ecfh
$schema: bean/1.0.0
title: Link Proposition 6.2.13 of leitner2005 to the Lean that carries it, after a second reader compares them
status: completed
type: task
priority: high
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-28T20:10:00Z
parent: qou-5vkl
---

**109 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 56 are in the companion papers.

Blocks that cite it: `prop:skew-poisson-integration`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `leitner2005-thesis#proposition:6.2.13` in `library/leitner2005-thesis/candidates.json`.

Lean that cites it and looks like it: `integration` in `folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/LazardTheorem.lean`. This was matched by name and reference only. It has no `Cited result: leitner2005-thesis#proposition:6.2.13` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/DistDvps.lean:18`
- `folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/DistIntegration.lean:33`
- `folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/LazardTheorem.lean:16`
- `folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/SkewPoissonIntegration.lean:14`
- `folio/quantum-observable-universe/lean/QOU/LiftingDescent/Cartier.lean:39`
- `folio/quantum-observable-universe/models-of-qous/skew-poisson-integration.md:14`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `leitner2005-thesis#proposition:6.2.13`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. Partial. integration (LazardTheorem.lean) holds for one-dimensional H_i over a ring with no nilpotent torsion (fields included), so it is more general in the base. But it gives D ≅ Dist(G) for a formal group law G one-geometric over H, and the weak-integration commutator formula; it does not state D ≅ Dist(H) as k-modules directly. Tagged as (part) on branch claude/lane3-cited-links-1798047062 @9ce955d557 (PR pending owner tap).


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.


## 2026-12-28 17:40Z
The missing module isomorphism D ≅ Dist(H) is proved on branch claude/project-thread-e5cdx0-nk31 (not merged). Owner card for the PR is pending.


## 2026-12-28 18:57Z
Proposition 6.2.13 is proved on the branch of 'Complete the mass theory results, I–P' (session_01Qmmkt4y4ks9fy9jda4aR4p). The PR card follows once the checks pass.


## 2026-12-28 20:10Z
PR #21370 (owner card, DR-3661) merged 19:21Z: Proposition 6.2.13 is proved in Lean, with the module isomorphism.
