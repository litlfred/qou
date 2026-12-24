---
# qou-fps7
$schema: bean/1.0.0
title: Irreducibility of categorical instantons via Schur's lemma
status: completed
type: task
tags:
    - result-completeness
    - lean
created_at: 2026-12-08T00:30:10Z
updated_at: 2026-12-22T13:09:53Z
parent: qou-u3jb
---

Prove conj:categorical-irreducible (block categorical-irreducible). The current Lean QOU.categorical_irreducible assumes HasCategoricalIrreducibility (form_indistinguishes and Mono of Ad -> A -> 1), which fails in Rep(SU(2)), so it is vacuous in the intended model. Repair: over a preadditive (abelian) C with [Simple (unit)] [Simple Ad] and h : IsEmpty (Ad ≅ unit), conclude ∀ f : unit ⟶ Ad, f = 0 via Mathlib's Schur lemma (isIso_of_hom_simple); drop HasCategoricalIrreducibility; then restate the block as a lemma with that lean.ref. The hypothesis that Ad(A) is the simple spin-1 object stays an input from the SU(2) emergence theorem.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math/content. Verdict: open; math or content, owned elsewhere or too large for this round; no card. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Claimed. Plan: Lean proof, then restate the conjecture as a proved result; math PR goes to an owner card first.

## 2026-12-22T10:20Z thread "Drain the exposition backlog lane"

Proved in Lean and restated as a result in PR #17149 (issue #17141, owner card 2026-12-22 'Open one PR with all seven', DR-1162). Close when it merges.

## 2026-12-22T13:09Z thread "Drain the exposition backlog lane"

Settled on main: PR #17149 merged 2026-12-22 (b1a81f4928) with the owner's OK. The conjecture is now a proved result with statement, narrative proof, Lean (compiled, no sorry, standard axioms) and an independent agreement review. Issue #17141, decision record DR-1172.
