---
# qou-8h7w
$schema: bean/1.0.0
title: 'Noncomputable defs that do not touch ℝ or ℂ (1,794)'
status: todo
type: epic
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-11-29T17:05:00Z
parent: qou-ifwe
---

There are 4,074 noncomputable definitions. 2,280 touch ℝ or ℂ, and those belong to qou-dk7p and qou-b86f. The other 1,794 are noncomputable for algebraic reasons, such as Classical.choose, Polynomial and Finsupp operations, or a choice-based instance. Triage them by cause, using decls.csv.gz in /mnt/project-files/constructive-strata-2026-11-29/. Make a def computable where the cause is local (a missing Decidable instance or a chosen witness); where the cause is in Mathlib, record it. Medium. Each edit waits on the owner's go.
