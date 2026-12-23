---
# qou-4bko
$schema: bean/1.0.0
title: Link Theorem 8 of leitnerpawloski2004 to the Lean that carries it, after a second reader compares them
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T21:56:33Z
parent: qou-5vkl
---

**18 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 55 are in the companion papers.

Blocks that cite it: only through their Lean or the companion papers.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-math-0409565v2#theorem:8` in `library/arxiv-math-0409565v2/candidates.json`.

Lean that cites it and looks like it: `buchberger_criterion_unital` in `folio/leitner2005-formal-groups/lean/Leitner2005/RingTheory/GroebnerShirshov/BuchbergerCriterion.lean`. This was matched by name and reference only. It has no `Cited result: arxiv-math-0409565v2#theorem:8` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/leitner2005-formal-groups/lean/Leitner2005/RingTheory/GroebnerShirshov/BuchbergerCounterexample.lean:26`
- `folio/leitner2005-formal-groups/lean/Leitner2005/RingTheory/GroebnerShirshov/BuchbergerCriterion.lean:33`
- `folio/unital-groebner-bases/lean/UGB/UnitalGroebner/BuchbergerConverse.lean:33`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `arxiv-math-0409565v2#theorem:8`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. Matches in corrected form: isGroebnerBasis_iff_sPolysReduce (UGB BuchbergerConverse.lean), any commutative ring, unital G. The printed S-polynomials (from u·LT(g)·v) make the theorem false (counterexample {x+y} in k[x,y]/(x²) in the module doc); Lean uses LT(u·g·v). buchberger_criterion_unital in the Leitner folio adds a no-zero-product hypothesis. Tagged the UGB theorem on branch claude/lane3-cited-links-1798047062 @9ce955d557 (PR pending owner tap).


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
