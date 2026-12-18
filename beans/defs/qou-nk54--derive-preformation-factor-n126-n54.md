---
# qou-nk54
$schema: bean/1.0.0
title: 'Derive the pair-preformation factor 1/20 at N = 126 (named choice N54)'
status: completed
type: task
priority: normal
tags:
    - n-table
    - nuclear
    - named-choice
    - unstaffed
parent: qou-nt00
related: [qou-dn2m]
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-16T17:44:53Z
---

Opened 2026-12-11 on the owner card (verbatim) *"Named choices, no number change"* and the owner's words in thread "Audit the production nuclear constants": *"try derive fitted"*, *"make sure tracked"*. Audit: docs/audits/2026-12-11-production-nuclear-constants.md (PR #13437). Producer: computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py (#13354 arm_4).

For α parents with N = 126 the producer sets s_bcs = 1/20. It enters only the 6-emitter WKB half-life check. No derivation found.

**Task.** Derive the N = 126 preformation suppression from the BCS amplitudes already in the arm (shell-closed neutrons have no pair amplitude), or retire the special case.

**Rules.** No fitting; preregister; owner card for production changes.

## 2026-12-15 — derived in a probe (owner card T1 option A; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
A level set straddling N = 126 (the arm's own 3p1/2 hole) gives 210Po s_bcs = 0.156 under the same BCS rule as every other emitter, against the hand-set 1/20. PR #14600, issue #14591. Production adoption needs an owner card; keep open until then.

- **Completed (2026-12-16T17:44:53Z)**: Merged in `litlfred/qou#15237` (`origin/main @ 9f251112c28`, owner Option 1 approval).
