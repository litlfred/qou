---
# qou-br16
$schema: bean/1.0.0
title: 'Prove conj:bond-least-reading: among joined 16-crossing words the bond reads least'
status: todo
type: task
priority: normal
tags:
    - interaction
    - lean
created_at: 2026-12-28T17:35:28Z
updated_at: 2026-12-28T21:20:38Z
parent: qou-imr0
---

conj:bond-least-reading, for 1 < q < 3/2.

Evidence (exact, no floating point in the comparison): the words with 6 + 6 + 4 crossings, each nucleon one of the four unlinked nontrivial six-letter words, every pair of strands unlinked, the first nucleon at the first three places, up to exchanging commuting letters: 1824 words. Colour reading in the rank five model of def:colourless-pair-reading as a polynomial in q. 192 words have the reading of the bond. For every other reading, the numerator of (reading minus bond reading) has no root in (1, 3/2] and is positive. One class of 8 words crosses at q = 1.5553, so the bound on q is needed.

Scripts: project files, interaction-chapters-2026-12-28/particle-particle/checks (en.cpp lists the words, cr.py and cr3.py compare).

## Done when

A hand proof or a Lean proof of the list and the comparison.

## 2026-12-28: closed loops and the full-trace action (check of PR 21374 and PR 21207)

Exact integer computation in Temperley-Lieb on six strands, full trace, over the 2400 enumerated 16-letter words
(zero linking, both deletions a nucleon core; first nucleon holding place 1). Not a Lean proof.

- Only two trace polynomials occur: that of two separate nucleons (1920 words, action 8) and that of the bond
  (480 words, action 10). Two separate nucleons with no meetings also have action 8.
- In the arrangement AAABBB, 672 words are joined in the sense of def:joined-pair: 288 have the trace of separate
  nucleons, 384 the trace of the bond. Counts of homomorphisms of the link group to S4 agree with this split
  on the 24 + 24 braids tested (10036224 against 7573248).
- Reason in one case, by hand: s3^2 D s3^-2 C has the closed link of D C, because a core with its two outer strands
  closed is a local tangle on its remaining strand and slides along it. So this joining comes undone on closing.
- Consequences. (1) If "joined" is asked of the closed loops, then among these words the bond is the only
  outcome of the trace, and no comparison of readings is needed for the trace. The reading itself is not a trace,
  so conj:bond-least-reading is not proved by this. (2) Least full-trace action does not select the bond:
  10 against 8 for two separate nucleons. It cannot supply the joining condition.
- thm:borromean-core-least-action (PR 21374) selects (s0 s1^-1)^3 only among non-trivial three-strand braids, so
  it still assumes the joining. PR 21207 is about energy against distance; it leaves the joining condition alone.
- Scripts: /mnt/project-files/interaction-chapters-2026-12-28/particle-particle/checks/act*.py
