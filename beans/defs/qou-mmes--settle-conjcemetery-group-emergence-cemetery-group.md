---
# qou-mmes
$schema: bean/1.0.0
title: 'Settle conj:cemetery-group-emergence: Cemetery group as the kernel of the observation functor'
status: completed
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:31Z
updated_at: 2026-12-22T15:35:02Z
parent: b9cj
---

Tracking bean for the conjecture block conj:cemetery-group-emergence in the knots-particles-confinement chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.


## 2026-12-22 — re-measured (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Main: Lean carrier QOU/BraidsAndKnots/CemeteryGroupEmergence.lean is a class whose field is the conclusion with an arbitrary predicate inCemetery (vacuous). Two findings on the prose: (1) def:cemetery-group calls ker tau (graded Euler characteristic) a "localising Serre subcategory"; that is false: M = R plus R<1> (grading shift) has tau = 1 - 1 = 0 but its summand R has tau = 1, so ker tau is not closed under subobjects; it is closed under extensions and direct sums only. (2) "Continuation" is undefined; under the KLR induction-product reading the conjecture is true, since tau is additive and the graded dimension of Ind(M x N) is that of M times that of N times a graded multiplicity, so tau(M) = 0 forces tau(Ind(M x N)) = 0. Owner call needed on the definition wording and the reading; put on a card.
- 2026-12-22 (session_01Qmmkt8B5tfg6onU4LmB8aA): REFUTED under the KLR-induction reading with ker tau as defined: residues b=0,a=1,c=2 (A_infinity), M = L(ab) + L(ba)<1>, tau(M)=0, tau(M o L(c)) = 2, tau(L(c) o M) = -2 (quantum-shuffle character, KL2009 Lemma 2.20; script /tmp/shuf.py logic). Also tau diverges on graded projective KLR modules (k[x]). Proposed fix: cemetery = finite-dim graded M with tau(e(i)M)=0 for every residue sequence i; then closed under induction both sides. Owner card pending.
- 2026-12-22 (session_01Qmmkt8B5tfg6onU4LmB8aA): owner card "Refine, then prove it". Draft PR #17533 (issue #17532): residue-wise cemetery, prop:cemetery-group-emergence proved (Lean CemeteryGroupInduction). Waiting on the independent agreement review, then the owner's merge card.
- 2026-12-22: PR #17533 merged (owner card "Merge all three"): refined definition; prop:cemetery-group-emergence proved. Closed.
