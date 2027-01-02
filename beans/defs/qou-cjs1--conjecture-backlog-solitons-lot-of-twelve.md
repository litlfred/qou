---
# qou-cjs1
$schema: bean/1.0.0
title: 'Conjecture backlog, solitons lot: triage and settle twelve conjectures'
status: in-progress
type: task
priority: high
tags:
    - research
    - conjecture
created_at: 2027-01-01T03:38:06Z
updated_at: 2027-01-01T13:44:13Z
parent: qou-cj90
related:
    - qou-s4ld
    - qou-n2un
    - qou-vqbn
    - qou-1zh7
    - qou-jenr
    - qou-a0bs
    - qou-0fgy
    - qou-qb7u
    - qou-ubpl
    - qou-0xu7
---

Claimed by the solitons worker (session_01EucfRo3QhuXjZp1qkrUXPN) for swarm manager #2, 2027-01-01. Branch: `claude/conjecture-backlog-solitons-lot-2027-01-01`.

Each conjecture keeps its own tracking bean, and that bean stays open while the conjecture is open. No page changes without the owner's card.

## Triage, 2027-01-01 (P provable, R false or not well posed, D done, S mixed, B blocked)

| conjecture | verdict | reason |
|---|---|---|
| categorical-reeb-exists | R, then P | On SU(2) the Reeb form has i_xi dTheta = 0 while d has a part of non-zero weight, so constraint 1 fails on the paper's own example. |
| categorical-reeb-unique | R, then P | Theta plus an allowed horizontal form is a second solution. |
| categorical-instanton-bpst | B, part P | No bundle, star or descent map is fixed on the CR realisation. |
| categorical-fourier-peter-weyl | R | Over F_2 at q = 1 every odd [2k+1] is a unit, but [2] = 0 and there is no normalised Haar integral. |
| fibre-polynomial-growth | D | It is axiom N0; its equivalences are proved. |
| fibre-preserves-fpdim | D | Follows from N0 and the cited Catalan count. |
| germ-commutator-q-curvature | R | Far-apart crossings, and Jucys-Murphy elements, are independent and commute. |
| least-action-principle | P and R | Holds on positive feasible sets; the third rule (least size of trace) disagrees with least degree. |
| adelic-least-action | P and D | False on general positive sets (already in Lean); holds on the stabiliser set. |
| vertex-is-exceptional-divisor | S | Item 3 is a cited theorem; "supported on" is undefined. |
| brane-boundary-exceptional-object | R, part P | The invariant one-forms are not simple unless the Lie algebra is; item 2 applies a map on End(A) to subobjects of A. |
| cosimplicial-crossed-groupoid | D, rest B | Proved for twisted cocycles (prop:twisted-cocycle-lift). |

## 2027-01-01T04:06:28Z: Lean and note pushed

Branch head 64a50c098c, no PR (a math PR needs the owner's tap). Eight modules in `MathlibExt/`: InvariantConnectionForm, HaarForcesQuantumTwo, CommutingBraidPairs, PositiveWordTraceDegree, LeastTraceVersusDegree, CrossingNotPointwise, InvariantFormsSimple, AlgebraicBPST. All compile without sorry; 16 ratchets clean. Exact before/after for each page: `docs/audits/2027-01-01-conjecture-backlog-solitons-lot.md`.

Correction to the triage: the adelic stabiliser result needs no bound on n. All 52 traces were factored, and Phi_4 and Phi_8 are the only cyclotomic factors.

Still open: the q-version of the BPST descent; sufficiency of the corrected Peter-Weyl hypothesis over a general ring; item 2 of the brane-boundary conjecture (not well posed); general gerbes. Waiting for the owner: every page text and every change of kind.

## 2027-01-01T13:44:13Z: two draft PRs

#22466 (Lean and note), #22467 (page text, stacked on #22466, waits for the owner's approval). Owner tap relayed by swarm manager #2, 2027-01-01 ~13:30Z: "B Page text too".

Corrections to the entries above: the adelic statement stays a conjecture (the count over 52 words is not Lean), and Phi_4 is a cancelling place too, so on the stabiliser set only infinity has content. prop:twisted-cocycle-lift covers the transition functions and the twist, not the crossed structure.

Found in review, older than this work, not fixed: in the Lean structure of def:categorical-reeb, normalisation and kernel_horizontal do not say what the page says, and SU(2) does not satisfy them.

## 2027-01-01, after review

- #22466 head 2b26d1362a: the invariant-integral result now holds for every unit q (`CompactQuantumMetrics/OqSU2HaarUnit`); the sl2 claim is limited to fields with 2 not zero. Passed the manager's independent check. Still a draft: marking it ready was refused by the permission system and waits for the owner.
- #22467 head cb62ff8da0: main merged, review corrections applied. New Lean `QOU/StandardModel/ElectromagneticProbesCommute`: in span{s0, s1, s0 s1^-1}, over an integral domain, two directions commute exactly when they are dependent. So the old germ conjecture holds for electromagnetic observation.
- Open: `brane-boundary-structure` has a recorded warning, because its Lean covers only part of the statement; the result-completeness ratchet reports it.

## 2027-01-01, evening

- #22466 (Lean) merged into main at 2b26d1362a.
- #22467 (pages): owner approved ("A Approve (Recommended)", 18:29:53Z; "4=A", 20:13:31Z: codimension of the brane boundary becomes a remark, corrections to five older pages accepted). Head c8bf2705f6, draft. Old texts in the Recycle Bin (f09627ff9b, e92f22d2c4, 575119d51f).
- prop:brane-boundary is now proved in `MathlibExt/TangentAlgebraBoundary.lean`. Waiting for the checker's agreement verdict on that page; it is the only ratchet crossing left.
- Still waiting for the owner: relabelling fibre-polynomial-growth and fibre-preserves-fpdim, splitting vertex-is-exceptional-divisor, and the soliton texts (sections 7 and 11).
- 21:36Z: #22467 merged into main (678d7957e6) after the independent verifier passed prop:brane-boundary. Only the items waiting for the owner, listed above, remain.

## 2027-01-01 — Streamlining drafts
Owner cards 21:43Z: growth proposition, vertex split, soliton corrections. Drafts #22652 (growth, vertex) and #22658 (solitons), both waiting for the owner to see the final texts. After approval: Recycle Bin copies, rulings rows, independent check.

2027-01-02: owner approved the final texts of #22652 and #22658 (card tap 2027-01-01 23:07:38Z, "A Yes, both (Recommended)"). Independent check by qou-sw31 passed, changed sentences reread 2027-01-02: #22652 at 9cb3a6941c, #22658 at 7fbfc71c4c. Old versions are in fsh-guts/retired-blocks/growth-and-vertex-2027-01-01 and soliton-corrections-2027-01-01. Waiting for merge. qou-qb7u stays open: localisation and confinement are still conjectures.

2027-01-02: #22652 merged (4d6f89d23f) and #22658 merged (1d2ddd3397). Nothing of this lot waits for the owner any more. Still open elsewhere: qou-qb7u (localisation, confinement); sphaleron and Z-string were left out, sources unread.
