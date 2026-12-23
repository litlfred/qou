---
# qou-wvf3
$schema: bean/1.0.0
title: State Theorem 1 of deturck-gluck2008 in Lean as a cited result
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T18:38:34Z
parent: qou-5vkl
---

**1 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `rem:helicity-physical`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `0406276v1#theorem:1` in `library/0406276v1/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/fluid-dynamics/helicity-physical.md:5`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `0406276v1#theorem:1`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

2026-12-23: claimed by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE). First the Lean statement, then the second reader (R5-N7), then the proof.

2026-12-23: claimed by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE). First the Lean statement, then the second reader (R5-N7), then the proof.

2026-12-23 (session_01Qmmkt7PMZNBmBucEeLrTrE, issue #18492): Theorem 1 of arXiv math/0406276 is stated in Lean, not proved. File QOU/Transcendental/FluidDynamics/DeTurckGluckS3H3/LinkingIntegral.lean, `DeTurckGluck.LinkingIntegrals`, branch claude/deturck-gluck-linking-2026-12-23 at 45c0392f8f. It compiles. Waiting for the second reader's comparison with the source before the proof starts.
