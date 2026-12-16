---
# qou-nk52
$schema: bean/1.0.0
title: 'Remove the reference mass number A_ref = 150 of the LN table (named choice N52)'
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

The Strutinsky-smoothed Lipkin–Nogami table is built once at A_ref = 150 and reused for every A. Brack et al. RMP 44 (1972) 320 smooth at each nucleus with a plateau condition.

**Task.** Build the table per A (or show A-independence exactly in units of ħω₀(A)), so no reference A is needed. Sensitivity today: compared medians move < 0.3 % for A_ref 100–200.

**Rules.** No fitting; preregister; production change needs the owner's card.

- **Completed (2026-12-16T17:44:53Z)**: Merged in `litlfred/qou#15237` (`origin/main @ 9f251112c28`, owner Option 1 approval).
