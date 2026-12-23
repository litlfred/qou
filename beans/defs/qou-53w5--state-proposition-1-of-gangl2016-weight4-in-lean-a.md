---
# qou-53w5
$schema: bean/1.0.0
title: State Proposition 1 of gangl2016-weight4 in Lean as a cited result
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T21:49:36Z
parent: qou-5vkl
---

**17 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`. Another 1 are in the companion papers.

Blocks that cite it: `conj:gb-depth-period-correspondence`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-1609.05557v1#proposition:1` in `library/arxiv-1609.05557v1/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/mass-archimedean-realisation/gb-depth-period-correspondence.md:49`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `arxiv-1609.05557v1#proposition:1`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

Claimed by lane 3 (session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-23T17:46Z.

Lane 3, 2026-12-23: stated in Lean (MathlibExt/Polylog/GanglWeightFour.lean Prop1, with symbol framework GoncharovSymbol.lean; copies in /mnt/project-files/milestone-drain-2026-12-22/round5/gangl/). Computer check at symbol level: (a) holds as printed; (b) fails as printed, holds for I_{111} = -Li_{111}(z,y,x) and with Li3(y/(y-1)) for Li3(y/(1-y)); Lean states the corrected form. Second reading requested from the volume thread before any proof.

Second reader sign-off: Claude, session_01Qmmkt96R8sZagXRxRgRnJo (volume thread), 2026-12-23 18:20Z: statement faithful, no free quantities. Prop 1(b) correction independently confirmed at three rational points. Applied the reader's form notes (choice-free DecidableEq on ℚ(x..), note on shuffle span, Thm 17 'at most 122').


2026-12-23: proved, not just stated, in https://github.com/litlfred/qou/pull/18519 (prop1_of over any CommRing, prop1 in Q(x,y,z); part (b) corrected). Complete when it merges.
