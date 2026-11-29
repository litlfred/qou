---
# qou-wb99
$schema: bean/1.0.0
title: 'Isolate Zorn on the algebraic side (896 declarations without ℝ or ℂ)'
status: in-progress
type: epic
priority: high
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-11-29T18:05:00Z
parent: qou-ifwe
---

896 S3 declarations touch neither ℝ nor ℂ. They reach Zorn only through Mathlib linear algebra: Module.finrank, Nat.card, instIsSimpleModule, Module.Free.of_divisionRing and Module.instFiniteDimensionalOfIsReflexive. Biggest groups: BraidKnotOctonion 261, HeckeTemperleyLieb 165, QOU.Hecke 98, QOU.BraidKnot 76, MathlibExt 56. Options per site: (A) Fintype.card of an explicit basis instead of finrank; (B) Nat.card replaced by Fintype.card; (C) state the result for a free module with a given finite basis, so that existence of a basis is not needed. Cheap where the module is a matrix algebra or a Hecke algebra with its standard basis. Each edit to an existing file waits on the owner's go. Report: /mnt/project-files/constructive-strata-2026-11-29/report.md

## Claimed (2026-11-29)
Owner go (litlfred, 2026-11-29, verbatim): "Then clear the cheap ones. Make sure it's in a milestone as an epic under a strangulation". Branch claude/project-thread-7tjf9f. Next step: list the 896 by entry point and file from decls.csv.gz, and start with the files where a fixed basis makes the change mechanical.
