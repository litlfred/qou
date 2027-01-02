---
# qou-lvlf
$schema: bean/1.0.0
title: Sort the definitions that mention a basis, matrix, order or ground vertex, and restate the faulty ones
status: in-progress
type: task
priority: high
tags:
    - coordinate-free
created_at: 2026-12-28T20:57:59Z
updated_at: 2027-01-02T16:43:43Z
parent: qou-x2v3
---

First count by words: 95 of 375 definitions. This is not a count of faults. Read each and sort into: a declared chart (keep); answer independent of the basis but defined through it (restate, add a chart theorem); answer depends on the basis or path (repair). Known so far: `def:stable-atom`, `def:unstable-atom`, `def:lp-stable` (bean `qou-kvok`), `def:demand-profile`, `def:lepton-number-categorical`, `def:electrical-network`, `def:atomic-mass-gb-nf`.

Restatements go to the owner in small groups, as cards.

Evidence: `docs/audits/2026-12-28-coordinate-free-networks-analysis.md`.


2026-12-28: all 100 definitions with a hit were read (docs/audits/chart-in-definition-verdicts.json, PR #21410): 59 sound, 11 charts, 12 restate, 18 depend on a choice. List: python3 scripts/chart-in-definition-audit.py --list. Next: owner cards in small groups, first the 18 that depend on a choice. A further chart from PR #21403: the finite part at t = 1 of the regular-representation generating function depends on the coordinate.


2026-12-28 grouping of the 18:
- Card posted (qou-kvok): lp-stable, stable-atom, unstable-atom. Word or closed braid?
- Same question, wait for that answer: confined-particle, demand-profile, lepton-number-categorical, q-energy, beta-decay-skein, breit-wheeler-pair-production.
- Nucleon order: atomic-braid, canonical-braid-interface-composition, typed-garside-element, derived-mass-formula-light-isotopes. Already ruled 2026-12-19 (no ordering may be chosen; search for a canonical one), 2026-12-24 (say the order is assumed) and 2026-12-27 (rearrange and minimise again). No new card on the order itself; the pages need wording that follows those rulings.
- Basis or section choice: curvature-rank, quaternionic-spectral-resolvents, frobenius-dual-h3, gs-quotient-ideals-I8-I9, brings-coordinate-ring. To be examined next.

2026-12-28: lp-stable, stable-atom, unstable-atom are sound (f66ec2a6e9); 15 choice-dependent definitions left. Next: confined-particle, demand-profile, lepton-number-categorical, q-energy, beta-decay-skein, breit-wheeler-pair-production; then the four on nucleon order (wording, rulings 12-19/12-24/12-27); then curvature-rank, quaternionic-spectral-resolvents, frobenius-dual-h3, gs-quotient-ideals-I8-I9, brings-coordinate-ring. Then the 12 to restate.

2026-12-28, first reading of the six: (1) lepton-number-categorical: card posted (sum over particles recommended / count for a named route / nothing), msg cmsg_01H9cBvdoT3vcjHkS7QAyTqg13phCJ9nveEVZMGQj89YGz. The page counts one beta decay as 1, the table in rem:lepton-number-categorical-properties adds to 0. (2) demand-profile: signs of coefficients c_w in the standard basis; prop:knot-operator-selection item 3 solves G x = c, i.e. treats demand as a vector of trace pairings, so a basis-free candidate is the negative pairings tr(T_v x); but clause 2 of prop:demand-stability, knot-operator-lp-selection (n_T = max(0,-c)) and the nuclide sweep use coefficients, and the values would change: needs a card. (3) q-energy: exponent sum and strand number are of the word, not of the knot; say so, together with q-momentum (restate list). (4) confined-particle: block characters are conjugation invariant for fixed n_0, not Markov invariant across n_0; n_0 is already data; check the last sentence (equal names iff equal normal forms). (5) breit-wheeler: one coefficient in the standard basis of a product of representatives; not checked under conjugation. (6) beta-decay-skein: choice of the crossing; not examined.

2027-01-02: lepton-number-categorical landed on main (#22720, sum over the particles). Still open on main with unchanged wording: demand-profile, q-energy, q-momentum, confined-particle, breit-wheeler-pair-production, beta-decay-skein. demand-profile: exact check in H_3, z = q^3/(q^2+1): the proton core (s0 s1^-1)^3 is LP-stable, yet has negative coefficients (-0.0095 and -0.0437 at q = 1.11), so its demand is not zero; its six trace pairings are all positive. With demand read from trace pairings, zero demand is the same as stable. Owner card next.

2027-01-02: demand-profile card posted (by traces recommended / keep and name the basis / nothing), cmsg_01H9cBvdoT3vcjHkS7QAyTqg8JXzRzQq3ez5Mz3dRo7EhS. Evidence: analysis doc section 9, ce8c9059c0. If traces: recompute the confinement_operator_selection and demand_stability tables first. PR #21410 handed to the merge steward.
