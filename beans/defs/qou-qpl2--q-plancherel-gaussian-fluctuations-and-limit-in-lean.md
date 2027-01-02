---
# qou-qpl2
$schema: bean/1.0.0
title: 'Prove the Gaussian fluctuations of the q-Plancherel rows, and settle clause 3 of conj:q-plancherel-asymptotic-skeleton'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - observations
created_at: 2026-12-26T22:50:00Z
updated_at: 2027-01-02T12:06:00Z
targets:
    - 'conj:q-plancherel-asymptotic-skeleton'
    - 'thm:q-plancherel-row-law'
    - 'prop:q-plancherel-identities'
parent: b9cj
---

Tracks conj:q-plancherel-asymptotic-skeleton. The law of large numbers with rate 4qn/(1-q^2) and the conjugation and fake-degree identities are proved on branch `claude/qplancherel-identities` (thm:q-plancherel-row-law, prop:q-plancherel-identities).

## Task

1. Formalise the central limit theorem of Feray and Meliot (arXiv 1001.2180v2, Theorem 2), still cited in clause 2. A possible start is the growth chain: the row of the next box has conditional law close to (1-q)q^(i-1) once the rows are well separated, which the law of large numbers gives.
2. Clause 3: define the space K_q and the maps iota_n, and decide whether the limit is a measure on pi_GNS(H_infinity(q)).

## Done when

Clause 2 cites nothing, and clause 3 is stated with K_q and iota_n defined, then proved or refuted.

2026-12-26: item 1 is taken. The project thread "Prove so(N) and sp(N) braid relations" has finished Lean proofs of the law of large numbers and the central limit theorem of Feray and Meliot, waiting for its pull request. Do not start item 1 here; item 2 is open.

The proofs of this thread are PR #20272 (issue #20271).

2026-12-27: PR #20272 is merged. Items 1 and 2 above stay open.

## 2027-01-02 — PR 22809
Owner card tap 09:58Z, "Yes, all nine pages". In https://github.com/litlfred/qou/pull/22809: the limit shape for q not 1 is proved, as thm:q-plancherel-asymptotic-skeleton; q = 1 is cited. Close this bean when the PR merges.

PR 22809 merged 2027-01-02 12:05Z (b668d77fda). Done.
