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
