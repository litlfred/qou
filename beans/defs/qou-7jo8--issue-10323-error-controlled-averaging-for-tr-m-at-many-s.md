---
# qou-7jo8
$schema: bean/1.0.0
title: 'Issue #10323: Error-controlled averaging for tr_M at many strands: cumulant linearity, cited Berry–Esseen, transfer matrix'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-05T09:00:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/10323 (no bean was named in it).
Merged PRs that reference it: #10324, #10327, #10402, #10406, #10421, #10423, #10428, #10429, #10430, #10433, #10441.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Owner request (project thread, 2026-11-29): turn q-CLT into usable theorems with explicit error bounds, so tr_M can be legitimately averaged/approximated when exact computation does not scale with strand count. Owner pick: **A + B + D**, and "lean all you can".

Plan doc: https://claude.ai/artifact/Y5Z2wCnQQbmiJ8wzQcshro

- **A.** Prove in Lean that the cumulants of the centred generator sum `S_n = Σ(e_i − ε)` under any Markov trace on the Temperley–Lieb tower are affine in `n` (r = 3, 4 first; extends `QCltMarkovSecondMoment`).
- **B.** Ingest Féray–Méliot–Nikeghbali (mod-φ II, arXiv 1705.10485), Brandão–Cramer (1502.03263), Anshu (1508.07873), Kuwahara–Saito (1906.10872); state their theorems as named Lean hypotheses (`Cited result:`), never axioms.
- **D.** Probe whether the nuclear braid words are bounded-depth and translation-invariant, so a transfer matrix gives tr_M in time linear in strand count.

No empirical input enters any proof. Tracked as a bean (mirror of this issue).

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Settled as an issue; duplicate of bean qou-qc3e (in progress), which carries the rest. A (cumulant affinity, sharp threshold n >= floor(r/2)-1) and B (cited FMN Cor 30, then a proved Esseen bound with constant 120e^3, no citation needed) landed in #10324..#10441. Open in qou-qc3e: D (bounded-depth transfer-matrix probe for nuclear words), FMN's constant 76.36, and the discrete bijection for N_k = k T_{2k-1}/2^{k-1} (checked k <= 11). Issue closed.
