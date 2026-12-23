---
# qou-vdil
$schema: bean/1.0.0
title: Link Definition 4.1.1 of leitner2005 to the Lean that carries it, after a second reader compares them
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T21:56:35Z
parent: qou-5vkl
---

**1 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 65 are in the companion papers.

Blocks that cite it: `def:witt-vector-lift`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `leitner2005-thesis#definition:4.1.1` in `library/leitner2005-thesis/candidates.json`.

Lean that cites it and looks like it: `FormalGroupLaw` in `folio/quantum-observable-universe/lean/QOU/LiftingDescent/FormalGroupLaw.lean`. This was matched by name and reference only. It has no `Cited result: leitner2005-thesis#definition:4.1.1` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/leitner2005-formal-groups/formal-groups/formal-group-law.lean:9`
- `folio/quantum-observable-universe/lean/QOU/LiftingDescent/FormalGroupLaw.lean:32`
- `folio/quantum-observable-universe/lean/QOU/LiftingDescent/FormalGroupPoints.lean:23`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `leitner2005-thesis#definition:4.1.1`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. Partial. FormalGroupLaw (QOU/LiftingDescent) matches 4.1.1.1 (zero constant terms, unit laws, associativity, possibly non-commutative) and IsComm matches 4.1.1.2. Missing: morphisms (4.1.1.3), evaluation (4.1.1.4), inverse (4.1.1.5). Tagged as (part) on branch claude/lane3-cited-links-1798047062 @9ce955d557 (PR pending owner tap).


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
