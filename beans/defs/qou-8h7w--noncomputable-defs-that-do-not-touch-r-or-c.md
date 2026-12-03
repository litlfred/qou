---
# qou-8h7w
$schema: bean/1.0.0
title: 'Noncomputable defs that do not touch ℝ or ℂ (1,794)'
status: in-progress
type: epic
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-12-03T13:56:00Z
parent: qou-ifwe
---

There are 4,074 noncomputable definitions. 2,280 touch ℝ or ℂ, and those belong to qou-dk7p and qou-b86f. The other 1,794 are noncomputable for algebraic reasons, such as Classical.choose, Polynomial and Finsupp operations, or a choice-based instance. Triage them by cause, using decls.csv.gz in /mnt/project-files/constructive-strata-2026-11-29/. Make a def computable where the cause is local (a missing Decidable instance or a chosen witness); where the cause is in Mathlib, record it. Medium. Each edit waits on the owner's go.


## 2026-12-03T13:56Z (session_0151ZZJy1AVkFZ7kVUxgipSw)

Census: 1,567 noncomputable defs avoid R and C; 855 inherit it from a noncomputable constant in their value, 712 have none (the keyword is the only cause). Slice in PR #10961: sl2E/F/H (QOU/Confinement/AtomicityLieRank.lean) made computable, #eval works, lean-direct exit 0. Plan in docs/audits/2026-12-03-constructive-strata-axioms-classical-noncomputable.md section 4: drop the keyword on the 712 file by file and let the compiler decide; rank the 855 by callee on a reseeded census.
