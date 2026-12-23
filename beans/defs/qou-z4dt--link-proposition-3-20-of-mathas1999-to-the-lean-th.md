---
# qou-z4dt
$schema: bean/1.0.0
title: Link Proposition 3.20 of mathas1999 to the Lean that carries it, after a second reader compares them
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T21:56:35Z
parent: qou-5vkl
---

**19 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 2 are in the companion papers.

Blocks that cite it: `prop:murphy-basis`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `hecke-alg#proposition:3.20` in `library/hecke-alg/candidates.json`.

Lean that cites it and looks like it: `murphyBasis` in `folio/quantum-observable-universe/lean/BraidKnotOctonion/MurphyBasis.lean`. This was matched by name and reference only. It has no `Cited result: hecke-alg#proposition:3.20` line, so the audit counts the result as not stated.

Places that cite it:
- `folio/quantum-observable-universe/braids-and-knots/murphy-basis.md:28`
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/MurphyBasis.lean:26`
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/MurphyCellular.lean:54`
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/MurphyCellularCanonical.lean:27`
- `folio/quantum-observable-universe/lean/BraidKnotOctonion/MurphySpanning.lean:52`

## Done when

- The Lean declaration is compared with the source, and carries the line `Cited result: <claim id>` for `hecke-alg#proposition:3.20`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:45Z.

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23. The named murphyBasis is the basis of H_n (a different result). Prop 3.20 matches cellBasis / cellBasis_apply in MurphyCellular.lean: the cell module is free over any commutative ring with q invertible, basis indexed by standard tableaux. Convention: left module, basis m_{s t^λ}; Mathas's right module, basis m_{t^λ t}, is its image under *. Tagged cellBasis_apply on branch claude/lane3-cited-links-1798047062 @9ce955d557 (PR pending owner tap).


2026-12-23 lane 3: PR 18488 (branch claude/lane3-cited-links-1798047062) merged.
