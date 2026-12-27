---
# qou-imr5
$schema: bean/1.0.0
title: 'Bond between nucleons: derive its strength c, its sign and its fall-off with distance'
status: todo
type: task
priority: high
tags:
    - implicit-rules
created_at: 2026-12-27T04:35:00Z
updated_at: 2026-12-27T04:35:00Z
parent: qou-imr0
---

Register row F37 for the fall-off. litlfred adopted the bond as its own energy with c > 0 for the first-principles derivation only (2026-12-27 02:53Z).

Tried: with one spinor strand per nucleon the postulates give zero force; the crossing clock fixes neither the sign nor the size, which would be first order in ln q and too large near q = 1 (`/mnt/project-files/first-principles-2026-12-24/chain.md`, 5u and 5w). What is settled: given c > 0, isospin 0 is lowest.

Since a distance-dependent weight makes the pair sum depend on the word (qou-imr1), a derivation has to say how the two fit together.

2026-12-27, first-principles thread: weights that differ between pairs conflict with word independence for every q other than 1, since the squares of the crossings already force the energy to be central (`RangeAndWord.lean`, chain.md 5y and 5z). litlfred has a card on it in that thread. Also not derived: all nine strand pairs at the distance of the nucleons, counted strand by strand; the same strength inside a nucleon.

2026-12-27, first-principles thread (chain.md 5aa, 5ab): the range there now comes from the pressure field. Not derived: the shunt in space, one plain source per nucleon, own energy = pressure energy, the Gaussian form, the generator of the isospin field. The averaging over words is not adopted.

## Done when

c and the fall-off follow from the postulates, or are ruled named choices.

Index of all rules: `docs/audits/2026-12-27-implicit-rules-ledger.md` on branch claude/project-thread-bivb08.
