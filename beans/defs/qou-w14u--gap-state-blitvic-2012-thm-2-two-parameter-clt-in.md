---
# qou-w14u
$schema: bean/1.0.0
title: 'GAP: state Blitvic 2012 Thm 2 (two-parameter CLT) in Lean; fix hecke-satisfies-blitvic-hypothesis misreading'
status: completed
type: task
created_at: 2026-11-29T10:14:01Z
updated_at: 2026-12-23T03:55:00Z
parent: qou-5tog
---

Cited result arxiv-1205.4003v1#theorem:2. STATE-ONLY: the theorem is almost-sure over i.i.d. random coefficients mu(i,j), so a faithful statement needs a probability space over sequences plus Condition 2 (1)-(5) and the pair-partition sum (13). Proof out of reach now.

Corpus defect found (needs owner, not rewritten): hecke-satisfies-blitvic-hypothesis.md:11, its -proof.md:26 and lean/HeckeTemperleyLieb/hecke_satisfies_blitvic_hypothesis.lean:36 say the theorem requires odd centred moments to vanish, and conclude the hypothesis fails from tr(sigma~^3) != 0. Eq. (12) is a CONCLUSION about S_N, not a hypothesis; Condition 2 puts no constraint on phi(b_i^3). The generators still fail the hypotheses, for two other reasons: Condition 2(1) needs phi(b_i b_i)=0 while centred_sq gives hz+1-z^2 != 0, and Condition 5 (commutation by scalars) fails against the braid relation. The Lean facts (centred_cube_ne_zero) are true; only the reason given is wrong.

Full triage: /mnt/project-files/cited-results-lean-2026-11-28/triage-group0.md section 2.

## 2026-12-13 check (thread "Test Hahn-Exton Morita connection")
Owner chose "Fix wording", but on origin/main the wording is already fixed: hecke-satisfies-blitvic-hypothesis.md/-proof.md argue from Condition 2(1) only, the Lean file header and hecke-satisfies-blitvic-commutation-and-odd-moments.md say eq. (12) is a conclusion about S_N and give Condition 5 (commutation) as the second failure. grep for the "odd moments must vanish" reason finds none in the three named files. No PR needed; the state-only Lean statement of Thm 2 remains open.

## 2026-12-22 16:55Z claimed (lattice-stiffness thread, session https://claude.ai/code/session_01Qmmkt98jnw6dur6iqd22BB)
State-only Lean statement of Thm 2.

- 2026-12-22 17:45Z: Theorem 2 stated (not proved) in QOU/Transcendental/Analysis/BlitvicTwoParameterClt.lean, branch claude/blitvic-thm2-statement-2026-12-22 (2ece4a7350); compiles, standard axioms, strangler clean. Owner card posted before the PR. Definition 2 text read from library sec-005 l. 76-92.

- 2026-12-22 21:12Z: closed. PR #17529 merged; the statement is on main (QOU/Transcendental/Analysis/BlitvicTwoParameterClt.lean, `Statement`). The misreading fix was already on main. A proof stays out of reach and is not claimed.

## 2026-12-22 23:55Z reopened: proof of Theorem 2
Owner 2026-12-22 22:52Z: approved results "really need to be fully lien proved and not cited". Claimed by thread "Prove cited information and knot results in Lean".
Plan: (A) reordering a word gives a product of commutation coefficients times the block moments; (B) words that are not pair partitions contribute O(N^(-1/2)); (C) almost-sure law for sums over injections of products of i.i.d. edge weights with a first moment only: truncate, second moments plus Borel-Cantelli for the bounded part, and a maximal inequality for averages over injections (exchangeability) for the tail. The statement on main assumes only E mu^2 finite, which is enough for (C).

2026-12-22 23:59Z: Theorem 2 PROVED, standard axioms: `blitvic_theorem_2` in QOU/Transcendental/Analysis/BlitvicTwoParameterClt/Theorem2.lean. Patch in /mnt/project-files/milestone-drain-2026-12-22/round5/blitvic; owner card pending. The old `Statement` lacked `StarModule C A` (star conjugate-linear).

## 2026-12-23 Done: on main, PR 17912 (merge fae96273e0), after the owner's card.
