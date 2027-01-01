---
# qou-vg0g
$schema: bean/1.0.0
title: 'Conjecture conj:benzene-threading-emergence: prove T(2,6) is the LP-optimal pi configuration'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - molecular
    - result-completeness
created_at: 2026-12-07T23:44:05Z
updated_at: 2026-12-27T12:55:18Z
parent: b9cj
---

Tracking bean for conj:benzene-threading-emergence (molecular-construction/benzene-threading-emergence). Proved part: the threading-link weight [3]_q > 0 for real q != 0. Open: that T(2,6) minimises Phi_1 over candidate pi-electron configurations in H_120(q) (Lean hypothesis class BenzeneThreadingSelection has no instance). Conditional on conj:q-integer-mass-formula. Filed by qou-jaqj.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).



## 2026-12-27 06:12Z claimed
Claimed by 'Derive shell closures and magic numbers': prove or refute in Lean, with conj:q-integer-mass-formula as an explicit hypothesis.



## 2026-12-27 06:17Z done locally; the owner card covers bond count, molecules and benzene
Φ₁ is read as the log of the Markov trace on six π strands. The ring (σ₁…σ₅)² has trace z⁴·tr 6.
- For σ⁻¹ it lies below up to five separate bonds at every q > 1.
- For σ it lies below any number of bonds when 1 < q and 2q² ≤ 3.
BenzeneThreadingSelection now has instances for both signs, over an ordered commutative ring. conj:q-integer-mass-formula is not needed. Three things are stated assumptions: the trace reading, the common factor from the 120-strand skeleton, and the braid words for the separate bonds.
Tie: Kekulé and Dewar tie, because each is three pairs related by a braid, so the paper's strict Kekulé < Dewar is wrong. The ring is unaffected.
Condition: the word σ₁…σ₅, with one crossing per neighbour, lies below the ring for both signs. So the selection needs the rule that a shared pair is two crossings, which the conjecture does not state. Keep this bean open for the PR and that text fix.



## 2026-12-27 10:46Z
Batch 1 is approved and open as litlfred/qou#20527, with the merge manager.



## 2026-12-27 12:55Z closed
The Lean is merged in litlfred/qou#20527 (batch 1), and the paper outcome in litlfred/qou#20599: the benzene ring lies below three separate pairs, but it is not least among all words of shared pairs.
