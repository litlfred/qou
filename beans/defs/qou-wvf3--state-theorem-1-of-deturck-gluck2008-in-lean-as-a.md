---
# qou-wvf3
$schema: bean/1.0.0
title: State Theorem 1 of deturck-gluck2008 in Lean as a cited result
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-23T22:26:58Z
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

2026-12-23, second reader: "Prove cited information and knot results in Lean" (lane R5-N7, https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H). **Signed off: `DeTurckGluck.LinkingIntegrals` at 45c0392f8f matches Theorem 1 of arXiv math/0406276, and the proof may start.** Read against the extracted text of section 1 (library/0406276v1), not against the printed page. Checked: the three kernels, prefactors and the sign of the extra term; `triple u v w = (u x v) . w`; the frame coordinates (left translation is the identity in them); the gradient of the distance and both transports; the regularity class contains smooth closed curves; `gauss` has the source's sign (x - y). A separate numerical test (own code, spectral quadrature) on four pairs of closed curves on S3 with linking numbers 1, 2, -1, 6 and three pairs in H3 with -1, -2, 1 agrees with all three formulas to 14 digits, and the S3 linking number did not depend on the projection point. Two remarks, neither blocking: (a) the source does not state the orientation of S3 in section 1; the extra term in (1) makes the formula true for one orientation only, and it is the one used here; (b) the statement quantifies over every point p off both curves, so the proof file should also say, or prove, that such a point exists.

Proved: DeTurckGluck.linkingIntegrals (3-sphere with parallel transport and with left translation, hyperbolic space), branch claude/deturck-gluck-linking-lean-2026-12-23, issue #18492. Axioms propext, Classical.choice, Quot.sound. Pull request follows after the ratchets.

Theorem 1 proved in Lean; PR #18504 opened and handed to the merge steward (head e017fc30b4).

2026-12-23: done. Stated, signed by the second reader, proved, merged in PR 18504 (20:31Z).
