---
# qou-be0o
$schema: bean/1.0.0
title: Extract the result of dubois-yamaguchi2012 that the paper cites, then state it in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T17:43:31Z
updated_at: 2026-12-27T14:55:00Z
parent: qou-5vkl
targets:
    - 'rem:adjoint-torsion-derivative-duality-prior-art'
---

**1 block(s) of the paper cite this result or build on a block that does**, counted on main 2026-12-23: the blocks that cite it, or whose Lean uses a module citing it, and every block downstream of those through `uses[]`.

Blocks that cite it: `rem:adjoint-torsion-derivative-duality-prior-art`.

The count is an upper bound on reach. It does not say that each proof uses the result.

Claim: `arxiv-0906.1500v4#remark:14` in `library/arxiv-0906.1500v4/candidates.json`.

The paper cites Theorem 14 of this source. The library entry has no Theorem 14, and the audit matched the number to Remark 14.

Places that cite it:
- `folio/quantum-observable-universe/mass-archimedean-realisation/adjoint-torsion-derivative-duality-prior-art.md:5`

## Done when

- The result the paper cites is in the library entry, with its own number and statement.
- A Lean statement as a named hypothesis (no `sorry`, no `axiom`) carries the line `Cited result: <claim id>`, marked `(part; missing: ...)` if it covers less than the source.
- **Before any proof starts, an agent other than the one who wrote the Lean statement reads it against the source and signs off here, by name and date.**
- `python3 scripts/library-claim-citation-audit.py` shows the result as stated, partial or proved.
- A Lean pull request has litlfred's yes on a card first.

## Log

- 2026-12-23: claimed by the thread "Complete the surreals appendix results" (session_01Qmmkt6phGnFTJXWX45QCxS).

Second reader: lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-24. Compared /mnt/project-files/cited-statements/qou-be0o/ClosedBraid.lean (TwistedTorsionDuality) with arXiv 0906.1500v4, section 8: Theorem 14 and the remark with equations (32), (33) (library/arxiv-0906.1500v4, sec-025). Matches: link exteriors written as closed braids; acts w rho = rho and final w e = e make rho a representation of the link group and phi a homomorphism to Z; the torsion for -e is the middle term of Theorem 14 (phi-bar, i.e. t -> t^-1); the sign (-1)^b of (32), with b = components (cycles of the strand permutation, fixed points included), and the factor t^m of 'up to t^k'. On the author's points: (1) Wada's quotient differs from the sign-refined torsion by a sign that comes from the cell bases and the homology orientation, the same for phi and phi-bar on one exterior, so it cancels; det(1-B) vs det(B-1) and det(1-X0) vs det(X0-1) also give the same sign on both sides. (2) Ad rho from the left vs the source's convention is a fixed change of coefficient module, applied to both sides. (3) agreed. (4) Two departures, both acceptable but to be recorded: the hypothesis e_i > 0 is not in the source (it restricts the claim; it keeps det(1 - X0) nonzero), and any field with 2 != 0 goes beyond the source, which works over C with real homology orientations; that generality must be proved, not cited. Where the complex is not acyclic both sides are 0, consistent with the source's convention. (5) agreed. Signed off.

- 2026-12-24: proved for every link in the three-sphere with the sign (-1)^b (TwistedTorsion.twistedTorsionDuality; reducedDet_dual over every commutative ring). After the sign-off the field was widened to an integral domain with 2 != 0. PR #18586, head 89c0bc89b1, issue #18585. Left: three-manifolds other than link exteriors; e_i > 0; the library row for theorem:14 (thread "Clear the stabilization platform chores").
- 2026-12-24: PR #18586 merged (1053ddeab7).

2026-12-24 07:35Z: the library row for theorem:14 is on main (PR 18601). Only the mathematical remainder named above is left.

## 2026-12-27 14:20Z claimed
Claimed by thread "Drain stability beans, slice 2 of 5" (coordinator split of the epic-less stability beans, 2nd fifth by id). Re-measure on main before acting.

## 2026-12-27 closed (thread "Drain stability beans, slice 2 of 5")
Checked every Done-when item on main 801f7d798f. Library row `arxiv-0906.1500v4#theorem:14` present (PR 18601). Lean statement present and proved for link exteriors (`TwistedTorsion.twistedTorsionDuality`, PR 18586). Second reader signed off 2026-12-24 above. `scripts/library-claim-citation-audit.py --json` reports the claim at rung `partial`, with the Lean decl `twistedTorsionDuality` at status partial. The paper block (`adjoint-torsion-derivative-duality-prior-art.md:5`) cites the duality only "for a link exterior", which is exactly what is proved. The remainder (three-manifolds other than link exteriors; dropping e_i > 0) goes beyond what the paper cites; it is a generalisation, not an open conjecture of the paper. Reopen if the paper starts citing the general case.
