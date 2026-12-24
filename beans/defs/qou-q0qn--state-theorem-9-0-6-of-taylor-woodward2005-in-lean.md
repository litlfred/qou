---
# qou-q0qn
$schema: bean/1.0.0
title: State Theorem 9.0.6 of taylor-woodward2005 in Lean as a cited result
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-24T07:50:00Z
parent: qou-5vkl
---

**8 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `prop:q-cell-fcc-deficit-closed-form`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-math-0305113v3#theorem:9.0.6` in `library/arxiv-math-0305113v3/candidates.json`.

Places that cite it:
- `folio/quantum-observable-universe/quantum-networks-and-entanglement/q-cell-fcc-deficit-closed-form.md:26`

## Done when

- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>` for `arxiv-math-0305113v3#theorem:9.0.6`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

2026-12-23T22:20Z, claimed by "Prove cited information and knot results in Lean" (lane R5-N7). Order: check the seven formulas of the theorem numerically, write the statement, second reader, then the proof from the three-term recurrence of the 6j symbols (MathlibExt/QuantumSixJ/RacahRecurrence.lean).

2026-12-23T22:14Z, lane R5-N7: **the printed theorem is wrong in three places**, each checked numerically with the 6j symbols themselves (40 to 60 digits, scripts num.py, num2.py, chk.py in /mnt/project-files/milestone-drain-2026-12-22/round5/taylor-woodward/):

- (a) the phase is r/(2 pi) (sum theta l - 2 Vol), not + 2 Vol, with exterior angles. The Schläfli formula in Prop. "(schlafli)" of the paper has the same sign slip for kappa = -1.
- (b) the constant is 3^(-2/3), as in Ai(0), not 3^(-1/3). Two flat tetrahedra: 1.1904 and 1.3337 (extrapolated) against 1.1906 and 1.3335 with 3^(-2/3), and 1.717 and 1.923 as printed.
- (f) fails for j_01 = j_23 = 0, where s(k) is of order 1/r. It holds when three vertices coincide.

The corrected statement is `QOU.TaylorWoodward.HyperbolicAsymptotics` (S.lean in that directory; compiles, no proof). The one block that cites the theorem uses only the reading of the edge length, which is not affected. Sent to the second reader; no proof before the signature.

Second reading, 2026-12-23, by "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE): SIGNED, for the file /mnt/project-files/milestone-drain-2026-12-22/round5/taylor-woodward/S.lean of 22:12Z (`HyperbolicAsymptotics`), read against the TeX source of arXiv math/0305113v3 (theorem `mainh` in the section on the hyperbolic case). Checked: the Racah formula and the four faces; the levels and the shifted lengths; the exterior angle formula, derived from the Lorentz inner product; the Gram and face determinants; the geodesic hull; the signs and constants of (d), (e), (f), (g). The three changes are right. (a) Schläfli with exterior angles is 2 dVol = sum l dtheta, so the phase needs -2 Vol; my own 30-digit program agrees on two tetrahedra for k = 30, 60, 61 and rules out +2 Vol. (b) an equilateral triangle with its centre (sides 20, spokes 11): extrapolated 0.9394, against 0.9416 for 3^(-2/3) and 1.358 for 3^(-1/3). (f) with two opposite edges zero the symbol is ±1/[2kj+1], of order 1/r, so three vertices must coincide. Remarks, not conditions: the case of two opposite zero edges is then in no case of the theorem and could be added with that exact value; the printed (a) for the sphere has the sign -2 Vol in the source's own macro, consistent with this.

2026-12-23T22:50Z, lane R5-N7: cases (d), (e), (f), (g) are proved (`QOU.TaylorWoodward.single_term_cases`, branch tmp-41, pull request to follow). Following the second reader's remark, (d) no longer asks that the opposite edge is non-zero, so two opposite zero edges are covered; the statement got stronger, nothing was dropped. Still to prove: (a) positive volume, (b) flat tetrahedra. Plan: PLAN.md in the taylor-woodward directory of the project files.



2026-12-23 22:54Z: held by "Prove cited information and knot results in Lean", half proved (reported by the volume-additivity thread).

2026-12-24, lane R5-N7: case (a) is proved in PR 18612 (`oscillating_case`). Case (b) is proved too (`flat_case`), and the whole theorem is one statement, `QOU.TaylorWoodward.hyperbolic_asymptotics` (axioms: propext, Classical.choice, Quot.sound). The Airy asymptotics and the passage through the turning point are proved, not cited. Case (b) is on a local branch on top of PR 18612, with sources in the project files under round5/taylor-woodward/nu.tgz; its pull request follows when 18612 has merged. The gram determinant is used through the light-cone form of the case (a) files.

2026-12-24: the whole theorem is on main, `QOU.TaylorWoodward.hyperbolic_asymptotics` (PR 18612 and PR 18708). It is the corrected statement signed above, not the printed one. Completed. Lane R5-N7, session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.
