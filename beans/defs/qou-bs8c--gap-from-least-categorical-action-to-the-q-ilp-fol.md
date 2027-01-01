---
# qou-bs8c
$schema: bean/1.0.0
title: 'GAP: from least categorical action to the q-ILP, folding and non-abelian Stokes, for the pairing of two particles'
status: todo
type: task
priority: normal
created_at: 2026-12-28T17:50:44Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-xst1
---

Tracks what the pairing page (`sec:vacuum-pairing`, dynamics-of-the-vacuum) and the observation chapter (`chap:photon-observation`) leave underived. Owner 2026-12-28 16:40Z, verbatim: "to we have folding <--> q-ILP <--> non-abelian Stokes/yekutieli fully derived from minimizing categorical action, cap, cup, transcription and R matrix formulation for a photon/particle interaction? for a particle/particle interfation?"

Open:
1. The pairing gives a value to each motion of the strands and does not select one. Exponent sum zero and zero pairwise linking are put in by hand for the photon vertex and the Borromean core.
2. Action (degree in q of the full Markov trace) is not the crossing count once inverse letters occur: electron 3 and 3, muon 1 and 5, photon vertex -2 and 2, core 4 and 6 (action, crossings). For words in s0 and s1^-1 with at least two inverse letters action = length - 2. The q-ILP objective therefore needs its own argument; on the vertex and core families the two orders have the same winner.
3. More than three strands: no statement relating action and crossings.
4. Folding is available for two families only.
5. Stokes: the filling of the triangle by a two-cell is not derived from the action, and the smooth limit is open. See PR 21357 for the braiding Stokes page.
6. The colour weights of the photon stay free. With free weights a reading has no minimum, and on a simplex the minimum is at a single word (QOU.PhotonReading.least_reading_iff, least_on_simplex), so minimising the reading does not give mixed weights.
7. The relation between the braiding Dirac operator and the categorical Dirac operator of the Lagrangian is not decided.

Next honest step: item 1, a proof that among non-trivial three-strand braids with zero pairwise linking the Borromean core has least action 4 (hand proof exists, Lean in progress).

2026-12-28: item 1 partly closed. linkingFree_action and core_action (LinkingFreeLeastAction.lean, sorry-free, in the project folder, not in the repo) prove action >= 4 for non-trivial pure three-strand braids with zero pairwise linking, with equality at the core. Still open in item 1: longer words also reach 4, so action alone does not select the core, and zero linking is an input. Pairing page and chapter: draft PR 21360, issue 21359.

2026-12-28, later: the last entry was wrong that action alone does not select the core. borromean_core_least_action (draft PR 21374, issue 21373, sorry-free) proves that action 4 happens exactly for the conjugates of the core; the longer words of action 4 are conjugates of it. Still open in item 1: zero linking is an input.

2026-12-28: draft PR 21378 redefines def:photon (four weights on 1, s0, s1^-1, s0 s1^-1, up to a unit and conjugation) and moves the four-term form with colour weights to def:photon-chart. Whichever of PR 21360 and PR 21378 merges second must edit the observation chapter: link def:photon-chart where gamma(phi) or phi is used and def:photon where the photon itself is meant, and state photon-observation-four-terms, electron-photon-reading and photon-seen-by-some-reading with a weight on 1, traces up to a unit.
