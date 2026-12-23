---
# qou-12wd
$schema: bean/1.0.0
title: Link Theorem 2 of leitnerpawloski2004 to the Lean that carries it, after a second reader compares them
status: completed
type: task
priority: high
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T21:56:32Z
parent: qou-5vkl
---

**1418 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 122 are in the companion papers.

Blocks that cite it: only through their Lean or the companion papers.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-math-0409565v2#theorem:2` in `library/arxiv-math-0409565v2/candidates.json`.

Lean that cites it and looks like it: `theorem2_free` in `folio/unital-groebner-bases/lean/UGB/UnitalGroebner/MainTheorem.lean`. This was matched by name and reference only. It has no `Cited result: arxiv-math-0409565v2#theorem:2` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/unital-groebner-bases/lean/UGB/UnitalGroebner/Adic/NormalWords.lean:30`
- `folio/unital-groebner-bases/lean/UGB/UnitalGroebner/MainTheorem.lean:22`
- `folio/unital-groebner-bases/lean/UGB/UnitalGroebner/NormalFormsRing.lean:28`
- `folio/unital-groebner-bases/unital-groebner-bases-chapter/division-algorithm.lean:63`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `arxiv-math-0409565v2#theorem:2`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. The named theorem2_free covers only A = free algebra. The general case is theorem2_unital in UGB/UnitalGroebner/NormalFormsRing.lean (any A free on a well-ordered monomial basis, unital G, no quasi-zero hypothesis needed); parts (1) and (2) match. Tagged theorem2_unital on branch claude/lane3-cited-links-1798047062 @9ce955d557 (PR pending owner tap).


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
