---
# qou-fvl2
title: 'CONJECTURE: q-deformed Rédei symbol from SU_q(2) invariants of continued-fraction links of three primes'
status: in-progress
type: task
priority: normal
created_at: 2026-12-02T12:11:53Z
updated_at: 2026-12-27T10:14:08Z
parent: b9cj
---

Owner idea (2026-12-02, thread "Critique Lawvere cuts and continued fractions", issue #10849): for primes p1, p2 (or three primes), use continued fractions and SU_q(2) to say something new about relations between them.

STATUS: conjecture, not started. No empirical inputs.

What is known (not new): CF of p2/p1 -> plumbing matrix -> linking form of L(p2,p1) = ±p1^{±1}/p2 -> Legendre (p1/p2); swapping gives quadratic reciprocity. Exact check, all prime pairs < 60 (120 pairs, 0 failures; script was scratch, not committed). WRT(L(p,q)) is a Gauss sum carrying the Legendre symbol (Jeffrey 1992). MGO q-rationals obey only [p2/p1]_q = 1/[p1/p2]_{q^-1}.

Candidate conjecture: a 3-component link built from the CFs of three primes whose SU_q(2) invariant at some root of unity recovers the Rédei triple symbol [p1,p2,p3] (arithmetic analogue of Milnor mu(123), Morishita; arXiv 2403.17957, 2407.02063). Literature: arithmetic CS / Dijkgraaf–Witten use finite gauge groups only; no SU_q(2) version found.

Risks: (1) Jones at q=i already encodes mod-2 linking / Arf (Murasugi), so a q=i version may be classical. (2) Dictionary mismatch: in arithmetic topology a prime is a knot, here a pair of primes is a lens space; choosing the dictionary to make Rédei come out is selection against the target.

Next honest step: fix the dictionary a priori from a structural argument, then test.

2026-12-02: moved into speculative-open-problems as conj:q-redei-triple-symbol (commit 076b05bf7, PR #10851). Still open.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.



## 2026-12-27 10:15Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.
