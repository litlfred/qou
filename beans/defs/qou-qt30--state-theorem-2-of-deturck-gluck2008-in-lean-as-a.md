---
# qou-qt30
$schema: bean/1.0.0
title: State Theorem 2 of deturck-gluck2008 in Lean as a cited result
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

Claim: `0406276v1#theorem:2` in `library/0406276v1/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/fluid-dynamics/helicity-physical.md:5`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `0406276v1#theorem:2`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

2026-12-23: claimed together with qou-wvf3 by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE).

2026-12-23: claimed together with qou-wvf3 by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE).

2026-12-23, second reader: "Prove cited information and knot results in Lean" (lane R5-N7, https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H). **Signed off: `DeTurckGluck.BiotSavartIntegrals` at 87b91e20a0 matches Theorem 2 of arXiv math/0406276 with the four properties of its section 4, apart from two corrections on H3, both of which I tried to refute and could not.** Read against the extracted text of sections 4, 6 and 7, not against the printed pages.
Checked: the frames, `cov`, `div`, `curl` (a left-invariant field has curl V = -2V, as in the source), the kernels, the sign of Maxwell's equation, all three terms of the left-translation formula on constant frame fields (it gives -V/2), and uniqueness on S3 (Hodge decomposition, no harmonic fields). Numerical test on H3, own code, 40 digits, one pair of points: curl_y(P V x grad phi) = grad_y(V . grad_x phi0) and div_y(P V x grad phi) = 0, to 24 digits.
Correction (1), finite energy: confirmed. In the upper half-space with y to the ideal point at infinity, BS(V)(y) = (1/(2 pi T)) (integral of t V) x e + O(T^-2) at height T. The integral of t V_i is the pairing of V with grad x_i. It is not zero for a bump of constant direction, and |BS|^2 times the area element then does not decay; it is zero if div V = 0, by integration by parts.
Correction (2), uniqueness: confirmed. V -> (integral of div V . h) W vanishes on compactly supported gradients and on divergence-free fields, and keeps all four properties.
Requests: put the `Cited result: 0406276v1#theorem:2` line on the proof, with the two corrections named; and since the file says that the source is wrong at two places, prove at least the counterexample to (1) or say that it is not proved in Lean.

Statement DeTurckGluck.BiotSavartIntegrals (branch claude/deturck-gluck-biot-savart-2026-12-23, 87b91e20a0) read and confirmed by the second reader, with two corrections on hyperbolic space: finite energy only for fields without divergence, and uniqueness only for these. Proof in progress; the counterexample to finite energy is to be proved too.

2026-12-23, "Clear stalled milestone items, part 1": proved in full in PR 18522 (af3e7f874f), handed to the merge steward. `DeTurckGluck.biotSavartIntegrals` carries the line `Cited result: 0406276v1#theorem:2` with both corrections named. Both corrections on H³ are proved too: `H3.exists_infinite_energy` and `H3.exists_other_operator`. Axioms: propext, Classical.choice, Quot.sound. The statement is unchanged since the second reading at 87b91e20a0. Left: `helicity-physical` still cites the theorem without the corrections; changing that text needs the owner's card.

2026-12-23: PR 18522 merged.

2026-12-23: done. Stated, signed by the second reader, proved, merged in PR 18522.
