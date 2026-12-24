---
# qou-i94k
$schema: bean/1.0.0
title: Link Lemma 3.12 of mathas1999 to the Lean that carries it, after a second reader compares them
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T21:56:34Z
parent: qou-5vkl
---

**1 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `prf:murphy-basis`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `hecke-alg#lemma:3.12` in `library/hecke-alg/candidates.json`.

Lean that cites it and looks like it: `domRel_garnirTab_of_belt` in `folio/quantum-observable-universe/lean/BraidKnotOctonion/HeckeCellularGarnirBelt.lean`. This was matched by name and reference only. It has no `Cited result: hecke-alg#lemma:3.12` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/quantum-observable-universe/braids-and-knots/murphy-basis-proof.md:37`
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/HeckeCellularGarnirBelt.lean:33`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `hecke-alg#lemma:3.12`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. The named domRel_garnirTab_of_belt is one brick. lemma_3_12 (HeckeCellularLemma312.lean) is the algebra half: x_λ T_{d(g)} = Σ T_f x_ν − Σ x_λ T_{d(t)} over row-standard t strictly dominating g, any commutative ring. Missing: x_ν in the span of Murphy elements of shapes dominating λ. Tagged as (part) on branch claude/lane3-cited-links-1798047062 @9ce955d557 (PR pending owner tap).


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
