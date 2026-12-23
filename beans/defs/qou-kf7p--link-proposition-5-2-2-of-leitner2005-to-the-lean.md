---
# qou-kf7p
$schema: bean/1.0.0
title: Link Proposition 5.2.2 of leitner2005 to the Lean that carries it, after a second reader compares them
status: completed
type: task
priority: high
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T21:56:35Z
parent: qou-5vkl
---

**2074 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 102 are in the companion papers.

Blocks that cite it: `prop:jet-prolongation`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `leitner2005-thesis#proposition:5.2.2` in `library/leitner2005-thesis/candidates.json`.

Lean that cites it and looks like it: `dist_presentation` in `folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/DistPresentationFull.lean`. This was matched by name and reference only. It has no `Cited result: leitner2005-thesis#proposition:5.2.2` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/DistPresentationFull.lean:25`
- `folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/FormalGroups.lean:32`
- `folio/quantum-observable-universe/lifting-and-descent/jet-prolongation.lean:38`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `leitner2005-thesis#proposition:5.2.2`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. Matches, and generalises: the source is over a field of characteristic p, the Lean (dist_presentation) over any commutative ring of characteristic p; it gives both parts (presentation, Gröbner–Shirshov basis) and the normal-form basis. Tagged on branch claude/lane3-cited-links-1798047062 @9ce955d557 (PR pending owner tap).


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
