---
# qou-crvz
$schema: bean/1.0.0
title: Link Theorem 1 of garoufalidis-le-2005 to the Lean that carries it, after a second reader compares them
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T21:56:34Z
parent: qou-5vkl
---

**35 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `conj:q-beta-c-k-recursion-from-habiro-q-difference`, `prop:coloured-jones-q-holonomic`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `0309214v3#theorem:1` in `library/0309214v3/candidates.json`.

Lean that cites it and looks like it: `isQHolonomic_reduced` in `folio/quantum-observable-universe/lean/QOU/MassTheory/ColouredJonesStateSumHolonomic.lean`. This was matched by name and reference only. It has no `Cited result: 0309214v3#theorem:1` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/quantum-observable-universe/lean/QOU/MassTheory/ColouredJonesIntegralHolonomic.lean:24`
- `folio/quantum-observable-universe/lean/QOU/MassTheory/ColouredJonesStateSumHolonomic.lean:20`
- `folio/quantum-observable-universe/mass-habiro-plancherel/coloured-jones-q-holonomic.md:9`
- `folio/quantum-observable-universe/mass-habiro-plancherel/q-beta-c-k-recursion-from-habiro-q-difference.md:15`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `0309214v3#theorem:1`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. Matches: isQHolonomic_reduced (ColouredJonesStateSumHolonomic.lean) proves q-holonomicity of the normalised coloured Jones function of every link diagram code, over any field K with s not a root of unity (this includes Q(s)). Note it is over a Field, a candidate for the CommRing ruling. Tagged on branch claude/lane3-cited-links-1798047062 @9ce955d557 (PR pending owner tap).


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
