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
updated_at: 2026-12-30T00:01:49Z
parent: qou-stm0
---

896 S3 declarations touch neither ℝ nor ℂ. They reach Zorn only through Mathlib linear algebra: Module.finrank, Nat.card, instIsSimpleModule, Module.Free.of_divisionRing and Module.instFiniteDimensionalOfIsReflexive. Biggest groups: BraidKnotOctonion 261, HeckeTemperleyLieb 165, QOU.Hecke 98, QOU.BraidKnot 76, MathlibExt 56. Options per site: (A) Fintype.card of an explicit basis instead of finrank; (B) Nat.card replaced by Fintype.card; (C) state the result for a free module with a given finite basis, so that existence of a basis is not needed. Cheap where the module is a matrix algebra or a Hecke algebra with its standard basis. Each edit to an existing file waits on the owner's go. Report: /mnt/project-files/constructive-strata-2026-11-29/report.md

## Claimed (2026-11-29)
Owner go (litlfred, 2026-11-29, verbatim): "Then clear the cheap ones. Make sure it's in a milestone as an epic under a strangulation". Branch claude/project-thread-7tjf9f. Next step: list the 896 by entry point and file from decls.csv.gz, and start with the files where a fixed basis makes the change mechanical.

## Progress (2026-11-29)
- Roots: the 896 come from 340 declarations in 147 modules that cite a Zorn-reaching Mathlib declaration directly. By entry point: Module.finrank 184, instIsSimpleModule 73, Nat.card 68 (+ Nat.card_eq_fintype_card 21, Nat.card_congr 14), Module.instFiniteDimensionalOfIsReflexive 66, Module.free_of_finite_type_torsion_free' 66, Module.Free.of_divisionRing 56. List: /mnt/project-files/constructive-strata-2026-11-29/zorn-algebraic-roots.json
- Slice 1 (cycle counting): PR https://github.com/litlfred/qou/pull/10413 (issue #10412). numCycles is now Fintype.card (computable). 20 declarations go from S3 to S2.
- Slice 1 merged.
- Slice A (Young-tableau counts): PR https://github.com/litlfred/qou/pull/10417 (issue #10415), branch claude/project-thread-7tjf9f. numStandardYoungTableaux and numSYT are now Fintype.card over Fintype.ofFinite, with *_eq_natCard bridges. 82 cone modules build. Zorn without ℝ/ℂ over the rebuilt modules: 388 → 362. Lower the ratchet baseline from the post-merge census.
- Slice A merged 2026-11-29 (PR #10417), including fDimSkew (18 more skew declarations leave Zorn).
- Next: finrank over matrix and Hecke algebras with a standard basis (waits on the owner).

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-ifwe` to nearest legal milestone ancestor `qou-stm0` (`epic` requires a `milestone` parent).
