---
# qou-ng5f
$schema: bean/1.0.0
title: 'Gist §1.1: Formalize GNVW / Jones–Lim QCA chiral momentum index dichotomy on Hecke/TL fusion chains'
status: in-progress
type: task
priority: normal
tags:
    - qca
    - subfactors
    - lean
created_at: 2026-12-08T14:04:36Z
updated_at: 2026-12-27T10:55:00Z
parent: qou-o9iw
---

From Gist `35e9fe5c41880fc549b66e553a6bc00b` §1.1. Formalize the Gross–Nesme–Vogts–Werner (Commun. Math. Phys. 310, 419–454, 2012, DOI `10.1007/s00220-012-1423-1`) and Jones–Lim (`arXiv:2309.10961`) index dichotomy for causal reversible evolutions on fusion chains `End_C(X^{otimes n})`: trivial index (`ind = 1`) characterizes finite-depth Margolus block-partitioned gates (zero net chiral flux / static pressure equilibration), whereas `ind != 1` carries conserved chiral flux across cuts; record non-integer subfactor index `[M:N] = [2]_{q_0}^2` obstructing local Cartesian Hilbert tensor factorization prior to `tau` projection. Verify and add `gross-nesme-vogts-werner2012` and `jones-lim2024` to `folio/references/`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-27 claimed (thread "Close Lean backing gaps and formalise gists")
References half done: `gross-nesme-vogts-werner2012` and `jones-lim2023` added, each checked against its arXiv record (0910.3675; 2309.10961, which has no journal reference, so the key is 2023, not 2024). The Lean formalisation of the index dichotomy and the readings (chiral flux, pressure, `[M:N] = [2]_{q_0}^2` before `tau`) are content changes and wait on an owner card.

## 2026-12-27 11:03Z — owner chose "Library only" (card in thread "Close Lean backing gaps and formalise gists")
Scope: formalise the GNVW index on chains of matrix algebras (definition, cut-independence by dimension counting, shift index d, multiplicativity). No physics readings (chiral flux, pressure, [2]_{q0}^2) and no axioms or compute.

## 2026-12-27 slice 1 — PR #20583 (issue #20582)
`QOU/Core/QCAIndexDimension.lean`: from the GNVW dimension equations (26), (27) as hypotheses, cut independence of the index (28), shift index d, identity index 1, tensor multiplicativity. lean-direct exit 0, no sorry; strangler clean. Next: slice 2, derive (26)/(27) from support algebras S(A, B₁) of finite-dimensional matrix algebras.
