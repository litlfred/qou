---
# qou-kzrg
$schema: bean/1.0.0
title: State Theorem A of dgkmsv2009 in Lean as a cited result
status: in-progress
type: task
priority: high
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T22:47:38Z
parent: qou-5vkl
---

**121 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `prop:brunnian-property-of-borromean`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A` in `library/deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/knots-particles-confinement/brunnian-property-of-borromean.md:3`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

2026-12-23T22:45Z, claimed by "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE). Plan: (1) the first half, that the degrees of the characteristic map on the coordinate 2-tori are the pairwise linking numbers, from the linking integrals of #18504; (2) a definition of Pontryagin's nu and of Milnor's mu for three-component links, then the statement of the whole theorem for a second reader before any proof of the second half.

2026-12-23: (1) first half of Theorem A proved: `QOU.TripleLinking.degrees_charMap`, PR 18539, handed to the merge steward, issue #18538. (2) second half STATED, not proved: `QOU.TripleLinking.PontryaginEqTwoMilnor` in QOU/Transcendental/FluidDynamics/TripleLinking/TheoremA.lean, branch claude/triple-linking-statement-2026-12-23 at 295c1cf2ab. It covers all links and all linking numbers. The signs were checked numerically on five Borromean links (nu = 2 mu; scripts in /mnt/project-files/milestone-drain-2026-12-22/round5/triple-linking/). Waits for a second reader before the proof starts.
