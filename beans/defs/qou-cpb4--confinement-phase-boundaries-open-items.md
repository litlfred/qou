---
# qou-cpb4
$schema: bean/1.0.0
title: 'Conjecture conj:confinement-phase-boundaries: what is open at the edge of the set of bound values of q'
status: todo
type: task
priority: low
created_at: 2027-01-02T02:10:00Z
updated_at: 2027-01-02T02:10:00Z
parent: qou-tl64
---

The conjecture moves to the speculations volume (bean qou-tl64). Its two named beans are closed (qou-50a7 scrapped, qou-qynz completed), and so are qou-t3cf and qou-cfpb, which proved the finite number of boundaries and the analyticity under non-degeneracy. This bean holds what stays open:

- item 2: strict complementarity at the aether parameters;
- item 3: that the non-degeneracy it needs holds there;
- item 4: level sufficiency, shell-closure stability and the trace hold on each phase and fail on the boundary;
- item 5: at a boundary either the particle is no longer bound, or its active support jumps.

Done when each item is proved, refuted, or restated as its strongest true form.

## 2027-01-02, about 22:25Z, swarm manager #2

Cut 11 (#22936, head 7db5035657, with the second reader) closes the page prop:shell-closure-stability, from which conj:confinement-phase-boundaries took the definition of the stability index; the conjecture now defines it itself. Two of the three parts of its item 4 cannot stand as written: idle strands leave the trace unchanged on the boundary too, and the rise of the index was argued for only under an assumption that excludes it. Rewording of item 4 goes to the owner as a card after the reading. The conjecture stays open, and so does this bean.

## 2027-01-02, about 23:20Z, swarm manager #2

OWNER CARD: remove item 4 of conj:confinement-phase-boundaries: "Yes, remove point 4 (Recommended)". The conjecture stays OPEN with items 1, 2, 3 and 5. Why item 4 went: (1) idle strands preserve the Markov trace wherever it is defined, also on the boundary; (2) the stability index cannot rise when an electron only adds constraints; (3) replacing one strand by the braid of its constituents changes the trace, 1 to 1 - (q^2-1)^4 (q^4+q^2+1)/(q^4 (q^2+1)^2) in the simplest case (0.99856 at q0; second reader and manager recomputed it). The book uses "unfolding" for both (1) and (3). Goes into #22936. rem:confinement-category-markov-functor needs its own correction, draft asked.

## 2027-01-02, about 23:50Z, swarm manager #2

Scope of the reason against part 2 of the removed item 4: the index cannot rise IF an added electron only adds blocks and leaves the old ones unchanged. Without this assumption a rise is not excluded; no argument for one is known. This question stays open here. Three remarks in Volume II that contradict the book (confinement-category-markov-functor, confinement-sdp-spectral-gap, confinement-sdp-multi-operator): draft corrections asked, then an owner card.

_2027-01-02T16:25:00Z_ — Item 4 removed from the conjecture (owner card 2027-01-02, "Yes, remove point 4 (Recommended)", request #22936); old item 5 is now item 4. Why it went: it said that three statements hold inside a phase and fail at its edge. (a) Idle strands never change the Markov trace, also at the edge. (b) The stability index cannot rise if an added electron only adds blocks to the program. Still open: whether it can rise when the electron changes the old part of the cost operator. (c) The trace is not preserved when a strand is replaced by the braid of its constituents: one nucleon strand has trace 1, its braid (s0 s1^-1)^3 has 1 - (q^2-1)^4 (q^4+q^2+1)/(q^4 (q^2+1)^2), 0.998562 at q0. Open now: items 2, 3 and 4 in the new numbering, and the question in (b).

_2027-01-02T16:30:00Z_ — Open question for the owner, nothing changed. The notes pin the data to prop:confinement-sdp. That program is strictly feasible at every q > 1 (take (n_target/N) I), so it has one phase and no boundary: item 1 is trivial and item 4 speaks of nothing. Items 2 and 3 can fail where the least eigenvalue of T(q) moves from one block to another, e.g. T = diag(q, 2) at q = 2. No page fixes T(q). For the program of prop:rational-wedderburn-sdp-semialgebraic-loci feasibility can fail and the conjecture has content, but its operators are not fixed either. Confirmed by the second reader.

## 2027-01-02, about 16:40Z, swarm manager #2

OWNER CARDS: (1) three Volume II remarks: "Yes, correct all (Recommended)"; (2) conj:confinement-phase-boundaries: "Withdraw with reason (Recommended)". Reason: the program of prop:confinement-sdp is strictly feasible at every q at which its data are defined, so one phase and no boundary; items 2 and 3 can fail at a crossing of least eigenvalues. This bean STAYS OPEN: which program was meant? Candidate: the one of prop:rational-wedderburn-sdp-semialgebraic-loci, whose operators no page fixes. Author session_01EucfRoTHPt78uvVaWdj8Qg.

_2027-01-02T16:45:00Z_ — Owner card: "Withdraw with reason (Recommended)". The conjecture and rem:phase-scoped-applicability leave the speculations (branch claude/volume-two-remarks-and-phase-boundaries-2027-01-02; reasons in docs/audits/2027-01-02-volume-two-remarks-and-phase-boundaries.md; old pages in fsh-guts, same name under retired-blocks). THIS ITEM STAYS OPEN. It now asks: (1) which semidefinite program was meant, that is which operators T_r(q) span the unknown, so that feasibility can fail at some q? For that program restate items 1 to 4. (2) Can the stability index rise when an added electron changes the old blocks of the cost operator?

_2027-01-02T17:01:00Z_ — The withdrawal is on main (#22967, feefbc3bb6). This item stays open with the two questions above.
