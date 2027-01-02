---
# qou-vqbn
$schema: bean/1.0.0
title: 'Categorical instantons exist: a connection with self-dual curvature'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean
created_at: 2026-12-08T00:29:57Z
updated_at: 2027-01-02T16:54:09Z
parent: qou-u3jb
---

Prove conj:categorical-instanton-exists (block categorical-instanton-exists). The current Lean QOU.CategoricalInstanton.exists stores connection and curvature as independent endomorphisms with no F = nabla^2 law and only shows 0 ≫ star = 0. Repair: make CategoricalInstanton carry a CategoricalConnection (with Leibniz rule) and a curvature_formula field pinning the curvature to the square of that connection, then exhibit a flat connection (curvature zero, hence self-dual). Non-trivial examples by descent of the BPST instanton are a separate step.



## 2026-12-26 23:30Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.



## 2026-12-27 00:15Z so(N) thread
Proved; waits on the owner's card in that thread, and no PR is open yet. An instanton is now a connection with the Leibniz rule whose curvature is its square. Every flat connection is one, and the group algebra of Q8 × S4 carries one with non-zero curvature when 8 ≠ 0 in R. All 468 dependent files compile and the merge gates pass. This turns conj:categorical-instanton-exists into a proposition and adds a separate conjecture for the descent of the classical (BPST) instanton, which keeps this bean open.



## 2026-12-27 00:51Z
PR litlfred/qou#20306.

2027-01-02: Proposal only, no page changed (same branch, audit docs/audits/2027-01-02-thirty-strands-and-instanton.md, section 2): the cylinder over a Hopf algebra, the trivial bundle, and the star that sends 2T theta to d theta on invariant forms. The field s w omega is then self-dual (Lean CompactQuantumMetrics.MaurerCartanInstanton). Caveat: the star is only left-linear for q^2 != 1, so self-duality need not survive gauge transformations. Prior art not yet on the page: Fiore, hep-th/0603138. Thread 'Settle the foundations and Bring conjectures'.

2027-01-02: PR #22957 is merged with the proposal as a note (docs/audits/2027-01-02-thirty-strands-and-instanton.md, section 2). The page is unchanged; adopting the definitions needs the owner's decision. Thread 'Settle the foundations and Bring conjectures'.
