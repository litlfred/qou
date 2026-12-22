---
# qou-ese5
$schema: bean/1.0.0
title: 'Result-completeness: main-equivalence (Leitner Thm 1.0.1) needs the two natural isomorphisms written and formalised'
status: completed
type: task
priority: normal
created_at: 2026-12-12T12:13:38Z
updated_at: 2026-12-22T23:35:00Z
parent: qou-rtxm
---

Erratum E1.3: thesis gives no proof. Needs narrative proof of FGL1->SPL1->FGL1 and SPL1->FGL1->SPL1 composites being naturally isomorphic to identities, plus Lean. Owner chose 'add proofs and Lean beans' 2026-12-12.

2026-12-18 (fix f3, branch claude/fix14-f3-2026-12-18): Theorem 1.0.1 restated as conj:main-equivalence (title Conjecture 1.0.1) under the owner's 2026-12-11 standing rule (1) and the 2026-12-18 'Fix all 14' card; this bean is its tracking bean (with qou-y5ov). Closing it means writing the two natural isomorphisms (FGL1 -> SPL1 -> FGL1 and SPL1 -> FGL1 -> SPL1) with Lean, then restoring the theorem kind.

## 2026-12-22
Claimed by thread "Prove cited formal-group results in Lean" (session_01Qmmkt822gyrRKyTarTKy9o). Plan: the functor FGL1 -> SPL1 is full (6.3.2), faithful and essentially surjective (6.2.13), so an equivalence.

2026-12-22: Theorem 1.0.1 proved in `Leitner2005.Thesis.DistEquivalence` (`toSPL1_isEquivalence`, `fgl1_equivalent_spl1`): the functor FGL1 -> SPL1 is full, faithful and essentially surjective. No sorry; axioms propext, Classical.choice, Quot.sound. Written proof prf:main-equivalence done, block changed from conjecture to theorem. Not yet on GitHub: local commits on claude/project-thread-6o5ijh, saved in /mnt/project-files/leitner-lean-2026-12-22/next.bundle; the PR waits for the owner's card.

2026-12-22 17:51Z: owner approved (cards 17:50Z and 17:51Z, DR-1844 and DR-1845). Goes into one PR after 17436 merges. Texts read by two independent reviewers; gaps they found are closed.

2026-12-22 20:50Z: PR https://github.com/litlfred/qou/pull/17623 is open and ready, handed to the merge steward. The approvals are recorded as DR-1902 and DR-1903 (renumbered). Close when it merges.

2026-12-22 23:35Z: completed. PR https://github.com/litlfred/qou/pull/17623 merged (91fbfa542918). Theorem 1.0.1 is a theorem on main, with its written proof and Lean `DistEquivalence.toSPL1_isEquivalence`.
