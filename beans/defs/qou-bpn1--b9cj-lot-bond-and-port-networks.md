---
# qou-bpn1
$schema: bean/1.0.0
title: 'b9cj lot: bond and port networks - triage and P/R work'
status: in-progress
type: task
priority: normal
created_at: 2027-01-01T04:10:00Z
updated_at: 2027-01-01T18:29:11Z
parent: qou-cj90
targets:
    - 'conj:bond-share-is-projector-trace'
    - 'conj:closed-edge-carries-turnback'
    - 'conj:closes-only-on-zero-weight'
    - 'conj:quartet-bonds-close-loop'
    - 'conj:three-strand-port-cap'
    - 'conj:per-nucleon-port-budget'
    - 'conj:kirchhoff-tellegen-port-reduction-hypothesis'
    - 'conj:coulomb-cell-fibre-steps'
    - 'conj:gibbs-vertex-state'
    - 'conj:linear-spectral-measure'
    - 'conj:wigner-su4-from-spin-isospin'
---

CLAIMED by session_01EucfRm6QEdDzqJjxFoTDu5 (bond and port networks worker), assigned by swarm manager #2 (session_01EucfRmMzrEARLFNgZfhwsQ). Branch claude/conj-bond-networks-2027-01-01.

Triage 2027-01-01 (before any new Lean; P = to be proved, not yet proved):
- P: closes-only-on-zero-weight (read "closes" as: the cell's wedge vector is fixed by SL of the four-state space); per-nucleon-port-budget (min rule is the greatest local rule with the budget on every finite graph).
- R: three-strand-port-cap (saturation fails at production's unequal bond energies, 8Be and 12C; the bound holds); kirchhoff-tellegen-port-reduction-hypothesis and wigner-su4-from-spin-isospin (not well posed: the reduced operator, and the projection coefficient, are not defined).
- S: bond-share-is-projector-trace and closed-edge-carries-turnback (values proved; the two assign different shares to the same closed edge); quartet-bonds-close-loop; gibbs-vertex-state; linear-spectral-measure; coulomb-cell-fibre-steps.
No change of wording, kind or label without an owner card. Work items on open conjectures stay open.

_2027-01-01T13:39:19Z_ — 2027-01-01: Lean and audit in draft PR 22459; page wording for three blocks in draft PR 22460, stacked on it, waiting for the owner's approval of the text. Verdicts for all eleven blocks are in docs/audits/2027-01-01-conjecture-lot-bond-port-networks.md. The two bond-share pages are handed to the accuracy-row relabelling session; the Wigner page is left to PR 21418. Before PR 22460 lands: copy the old port-reduction page to the Recycle Bin and regenerate the definition index. The conjectures of this lot stay open.

_2027-01-01T13:52:20Z_ — PR 22468 relabels both bond-share pages, closed-edge-carries-turnback and coulomb-cell-fibre-steps as definitions. After PRs 22459 and 22468 have both landed: add to the projector-share page that it contradicts the cup-cap share on a closed edge, and drop the cup-cap entry from its uses (owner approval of the sentence needed). New text uses the def: labels.

_2027-01-01T16:41:26Z_ — PR 22460 approved by the owner 2027-01-01; old page in the Recycle Bin, index and rulings row done, head b4216d3ecfb46ec25f15964fd59b8f89cafe9331 ready for the steward after 22459.

_2027-01-01T18:25:50Z_ — PRs 22459 and 22460 merged 2027-01-01 18:24Z. Left: clash sentence and uses change on the projector-share page, after PR 22468 lands, with the owner's approval. Conjectures stay open.

_2027-01-01T18:29:11Z_ — Audit section 4.4 wording for three-strand-port-cap is wrong: equal bond energies do not give every nucleon min(3,d) pairs (K5 at cap 3: max 7 bonds, degrees 3,3,3,3,2). Corrected text sent to the swarm manager 2027-01-01; fix the audit in the PR that lands the card. Open check: does any scored row apply both the cup-cap and the projector share to one closed edge?
